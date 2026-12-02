# ☀️ Live Urban Heatwave Stress & Solar Grid-Load Forecasting Pipeline

## 📌 Executive Summary
Instead of reporting basic temperatures, this automated pipeline streams **168-hour live weather and solar irradiance telemetry** across Bengaluru via the **Open-Meteo Weather & Solar REST API** to model urban electricity grid stress and rooftop solar generation capacity.

## 📊 Live Power BI Dashboard
![Live Heatwave & Solar Dashboard](power_bi/dashboard_preview.jpg)

## 🛠️ Architecture & Domain Metrics
* **Cooling Degree Hours (CDH):** Measures thermal cooling demand above 24°C apparent temperature, predicting peak AC electricity load.
* **Rooftop Solar Potential (kW):** Models real-time kW output of a 10 kW solar array from live shortwave radiation (`W/m²`) and cloud cover.
* **Grid Stress Index (0–100):** Flags substations at risk of peak heatwave overload or rain-induced feeder faults.
