<#
======================================================================================
PROJECT: Live Urban Heatwave Stress & Solar Grid-Load Forecasting Pipeline (Bengaluru)
FILE: fetch_live_heatwave_solar.ps1
DESCRIPTION: 100% Automated live telemetry ingestion from Open-Meteo Weather & Solar API.
             Zero manual input, zero simulated data. Models Cooling Degree Hours (CDH),
             Solar Power Output Potential, and Urban Electricity Grid Stress Alerts.
AUTHOR: Aditi Pattanayak (Data & Business Analyst)
======================================================================================
#>

$ErrorActionPreference = "Stop"

$CITY = "Bengaluru"
$LAT = 12.9716
$LON = 77.5946
$API_URL = "https://api.open-meteo.com/v1/forecast?latitude=$LAT&longitude=$LON&hourly=temperature_2m,relative_humidity_2m,apparent_temperature,precipitation,cloud_cover,wind_speed_10m,shortwave_radiation&timezone=Asia%2FKolkata"

Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host " [HEATWAVE & SOLAR PIPELINE] Connecting to Open-Meteo Live API..." -ForegroundColor Yellow
Write-Host "=================================================================" -ForegroundColor Cyan

$resp = Invoke-RestMethod -Uri $API_URL -Method Get -TimeoutSec 15
$h = $resp.hourly
$timestamps = $h.time

Write-Host "Received $($timestamps.Count) live hourly weather & solar telemetry records!" -ForegroundColor Green

$rows = [System.Collections.Generic.List[PSCustomObject]]::new()

for ($i = 0; $i -lt $timestamps.Count; $i++) {
    $ts = $timestamps[$i]
    $tempC = [double]$h.temperature_2m[$i]
    $rhPct = [double]$h.relative_humidity_2m[$i]
    $feelsLikeC = [double]$h.apparent_temperature[$i]
    $rainMm = [double]$h.precipitation[$i]
    $cloudPct = [double]$h.cloud_cover[$i]
    $windKmh = [double]$h.wind_speed_10m[$i]
    $solarWm2 = [double]$h.shortwave_radiation[$i]

    # 1. Cooling Degree Hours (Base 24 C threshold for urban AC load)
    $cdh = [Math]::Round([Math]::Max(0.0, ($feelsLikeC - 24.0)), 2)

    # 2. Estimated Rooftop Solar Panel Output (kW per 10kW system at 18% net efficiency)
    $solarKwOutput = [Math]::Round(($solarWm2 / 1000.0) * 10.0 * 0.82, 2)

    # 3. Grid Demand & Heat Stress Index (0 - 100)
    $heatScore = [Math]::Min(100.0, ($cdh / 12.0) * 100.0)
    $cloudPenalty = ($cloudPct / 100.0) * 15.0
    $gridStressScore = [Math]::Round([Math]::Min(100.0, ($heatScore * 0.85 + $cloudPenalty)), 1)

    # 4. Operational Grid Status
    $gridStatus = "Normal Grid Baseline"
    $utilityAction = "Standard Power Dispatch"
    if ($feelsLikeC -ge 33.0 -or $gridStressScore -ge 70.0) {
        $gridStatus = "Peak Heatwave Grid Stress"
        $utilityAction = "Activate Reserve Peaker Plants & Demand Response"
    } elseif ($feelsLikeC -ge 28.0 -or $gridStressScore -ge 40.0) {
        $gridStatus = "Elevated AC Cooling Load"
        $utilityAction = "Monitor Substation Transformer Load"
    } elseif ($rainMm -gt 0.5) {
        $gridStatus = "Rain Cooling Relief"
        $utilityAction = "Inspect Feeder Lines for Weather Faults"
    }

    $rows.Add([PSCustomObject]@{
        recorded_timestamp          = $ts
        city                        = $CITY
        temperature_c               = $tempC
        feels_like_temp_c           = $feelsLikeC
        relative_humidity_pct       = $rhPct
        precipitation_mm            = $rainMm
        cloud_cover_pct             = $cloudPct
        wind_speed_kmh              = $windKmh
        solar_radiation_wm2         = $solarWm2
        rooftop_solar_kw_output     = $solarKwOutput
        cooling_degree_hours        = $cdh
        grid_stress_index           = $gridStressScore
        grid_load_status            = $gridStatus
        recommended_utility_action  = $utilityAction
    })
}

$dataDir = "d:\JOB\Live_Urban_Heatwave_Solar_Pipeline\data"
if (-not (Test-Path $dataDir)) {
    New-Item -ItemType Directory -Path $dataDir -Force | Out-Null
}
$outputCsv = Join-Path $dataDir "live_bengaluru_heatwave_solar_feed.csv"
$rows | Export-Csv -Path $outputCsv -NoTypeInformation -Encoding UTF8

Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host " [SUCCESS] Saved $($rows.Count) live records to: $outputCsv" -ForegroundColor Green
Write-Host "=================================================================" -ForegroundColor Cyan
