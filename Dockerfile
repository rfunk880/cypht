# Cypht webmail for Render.
# Pin a released version; check https://github.com/cypht-org/cypht/releases before upgrading.
FROM cypht/cypht:2.15.0

# Render terminates TLS and forwards plain HTTP to the container. Tell PHP the request
# was HTTPS so Cypht sets Secure cookies and sends HSTS (Render only serves HTTPS).
RUN sed -i 's|include fastcgi_params;|include fastcgi_params;\n\t\t\tfastcgi_param HTTPS on;|' /etc/nginx/nginx.conf \
 && grep -q 'fastcgi_param HTTPS on;' /etc/nginx/nginx.conf

EXPOSE 80
