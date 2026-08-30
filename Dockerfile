FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
# Copy by glob, not by name. Listing files individually silently drops any new
# asset (a .webp added beside its .png), and a <picture> <source> that 404s
# shows a broken image rather than falling back to its <img>.
COPY *.html /usr/share/nginx/html/
COPY robots.txt sitemap.xml /usr/share/nginx/html/
COPY app-icon* /usr/share/nginx/html/
COPY screenshots-v2/ /usr/share/nginx/html/screenshots-v2/

# Docker marks the container unhealthy if nginx stops answering — visible in
# `docker ps` and used by deploy/scripts/health.sh. wget ships with busybox.
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/healthz || exit 1
