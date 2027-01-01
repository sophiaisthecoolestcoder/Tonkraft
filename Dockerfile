# Preview build of the site for the Hetzner server (main.dev.tonkraft.net).
# Production is still the Cloudflare Worker (wrangler.jsonc); this image serves
# the same files with the same URL rules, see deploy/nginx.conf.
FROM nginx:1-alpine
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
COPY . /usr/share/nginx/html
# The config is needed above, not on the site.
RUN rm -rf /usr/share/nginx/html/deploy
