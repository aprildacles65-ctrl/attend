FROM nginx:1.27-alpine

# The nginx image's entrypoint runs envsubst on /etc/nginx/templates/*.template
# at startup, so `listen ${PORT}` picks up the port the runtime provides.
ENV PORT=8080

COPY nginx.conf /etc/nginx/templates/default.conf.template
COPY index.html styles.css app.js supabase-config.js favicon.svg /usr/share/nginx/html/

EXPOSE 8080
