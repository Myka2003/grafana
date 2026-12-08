# lifelog-grafana

无状态 Grafana 容器，部署在 Vercel Container Runtime 上，数据与元数据全量托管在 Neon PostgreSQL：

- **Grafana 元数据**（账号、UI 编辑的看板、会话、`remote_cache`）：存入 Neon 的独立数据库 `grafana_meta`（`GF_DATABASE_TYPE=postgres`）。
- **业务数据源**（`Neon-Lifelog`）：通过 `provisioning/datasources/neon.yaml` 挂载 `neondb` 只读角色 `grafanareader`（仅 `SELECT` 权限）。
- **预置看板**：`dashboards/douban-film-2026.json`（78 部豆瓣观影总览、月度频率、评分分布及明细表）。

## Vercel 部署环境变量

在 Vercel 项目 Settings → Environment Variables 配置以下变量（不要提交任何真实密码进仓库）：

| 变量名 | 值说明 |
| --- | --- |
| `PORT` | `3000` |
| `GF_DATABASE_URL` | 指向 `grafana_meta` 的 Neon 连接串（`postgresql://...`) |
| `GF_SECURITY_ADMIN_USER` | 管理员用户名（如 `admin`） |
| `GF_SECURITY_ADMIN_PASSWORD` | 管理员强密码 |
| `GF_SECURITY_SECRET_KEY` | 32 位以上随机字符串（会话/数据源加密密钥，必须固定，否则容器重启后会话失效） |
| `LIFELOG_PG_HOST` | Neon pooler host（如 `ep-xxx-pooler.c-8.us-east-2.aws.neon.tech`） |
| `LIFELOG_PG_DATABASE` | `neondb` |
| `LIFELOG_PG_USER` | `grafanareader` |
| `LIFELOG_PG_PASSWORD` | `grafanareader` 的只读密码 |
| `GF_SERVER_ROOT_URL` | 绑定的完整域名（如 `https://stats.chenmingkai.com`） |
