# Grafana v2 timeseries hidden legend blank panel

A `dashboard.grafana.app/v2` dashboard with a v2 `timeseries` panel renders blank when `options.legend.displayMode` is `"hidden"`.

## Reproduction

```bash
./repro.sh
```

Open the URL printed by the import script.

The dashboard has two otherwise identical panels that both query Prometheus with `vector(1)`:

- `Visible legend renders` uses `legend.displayMode: "list"` and renders a chart.
- `Hidden legend renders blank` uses `legend.displayMode: "hidden"` and renders no chart canvas/uPlot.

The same setup can be run manually:

```bash
docker compose up -d
./scripts/import-dashboard.sh
```

## Expected

Both panels should render the timeseries chart. Hiding the legend should only hide the legend.

## Actual

The hidden-legend panel receives valid Prometheus frames, but the panel body is blank and no chart canvas/uPlot is mounted. The panel does not show a `No data` state.

## Versions

- Grafana: `grafana/grafana:13.0.1`
- Prometheus: `prom/prometheus:v2.53.4`
- Dashboard API: `dashboard.grafana.app/v2`
- Panel visualization: v2 `timeseries`

## Related Issue

https://github.com/grafana/grafana/issues/125963
