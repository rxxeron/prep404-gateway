FROM nginx:1.27-alpine

ENV ADMIN_URL=http://localhost:3001

COPY nginx.conf /etc/nginx/nginx.conf.template

EXPOSE 4040

HEALTHCHECK --interval=15s --timeout=5s --start-period=5s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://127.0.0.1:4040/health || exit 1

CMD ["/bin/sh", "-c", "envsubst '${ADMIN_URL}' < /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf && exec nginx -g 'daemon off;'"]
