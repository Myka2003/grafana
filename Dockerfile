# Stateless Grafana on Vercel Container Runtime
# Metadata (users, UI-edited dashboards, sessions) is stored in Neon PostgreSQL (grafana_meta).
# Business data source (neondb) and initial dashboards are provisioned via YAML/JSON.
FROM grafana/grafana:11.6.0-alpine

COPY provisioning/ /etc/grafana/provisioning/
COPY dashboards/ /var/lib/grafana/dashboards/

# Vercel injects PORT (default 80 if unset; we recommend setting PORT=3000 in Vercel project settings)
# Map PORT -> GF_SERVER_HTTP_PORT at runtime via entrypoint wrapper.
USER root
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
USER 472

EXPOSE 3000
ENTRYPOINT ["/entrypoint.sh"]
