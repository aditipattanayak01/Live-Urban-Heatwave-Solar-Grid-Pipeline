# ☀️ Live Urban Heatwave Stress & Solar Grid-Load Dashboard Guide

**Data Source:** `d:\JOB\Live_Urban_Heatwave_Solar_Pipeline\data\live_bengaluru_heatwave_solar_feed.csv`

1. **Title:** `☀️ LIVE BENGALURU HEATWAVE STRESS & SOLAR GRID-LOAD PIPELINE`
2. **Top 4 KPI Cards:**
   * **Avg Feels-Like Temp (°C):** `feels_like_temp_c` *(Average)*
   * **Avg Solar Output (kW):** `rooftop_solar_kw_output` *(Average)*
   * **Avg Grid Stress Index:** `grid_stress_index` *(Average)*
   * **Peak Grid Status:** `grid_load_status` *(First)*
3. **4 Charts (Click empty space before each chart, switch `recorded_timestamp` to raw timestamp!):**
   * **Middle-Left (Line and Clustered Column Chart — Heat Stress vs Solar Generation):**
     * **X-axis:** `recorded_timestamp` *(raw)*
     * **Column y-axis:** `rooftop_solar_kw_output` *(Average)*
     * **Line y-axis:** `feels_like_temp_c` *(Average)*
   * **Middle-Right (Donut Chart — Grid Load Status Breakdown):**
     * **Legend:** `grid_load_status`
     * **Values:** `recorded_timestamp` *(Count)*
   * **Bottom-Left (Scatter Chart — Cloud Cover vs Solar Output):**
     * **Values:** `recorded_timestamp` *(raw)*
     * **X-axis:** `cloud_cover_pct` *(Average)*
     * **Y-axis:** `rooftop_solar_kw_output` *(Average)*
   * **Bottom-Right (Clustered Bar Chart — Utility Dispatch Actions):**
     * **Y-axis:** `recommended_utility_action`
     * **X-axis:** `recorded_timestamp` *(Count)*
4. **Save As:** `d:\JOB\Live_Urban_Heatwave_Solar_Pipeline\power_bi\Live_Heatwave_Solar_Dashboard.pbix`
