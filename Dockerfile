# Site statique déjà construit et chiffré, servi par nginx.
FROM nginx:1.27-alpine
ENV PORT=8080 NGINX_ENVSUBST_FILTER=^PORT$
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY site /usr/share/nginx/html
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD wget -q -O /dev/null "http://127.0.0.1:${PORT}/sante" || exit 1
