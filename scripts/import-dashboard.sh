#!/usr/bin/env bash
set -euo pipefail

grafana_url="${GRAFANA_URL:-http://localhost:3000}"

until curl -fsS "${grafana_url}/api/health" >/dev/null; do
  sleep 1
done

curl -fsS \
  -u admin:admin \
  -H 'Content-Type: application/json' \
  -X PUT \
  --data-binary @dashboard.json \
  "${grafana_url}/apis/dashboard.grafana.app/v2/namespaces/default/dashboards/v2-timeseries-hidden-legend-blank" \
  >/dev/null

echo "Dashboard imported:"
echo "${grafana_url}/d/v2-timeseries-hidden-legend-blank/v2-timeseries-hidden-legend-blank-repro?from=now-1h&to=now"
