# Start from the official nginx web server image
FROM nginx

# Replace nginx's default page with our own homepage
COPY index.html /usr/share/nginx/html/index.html
