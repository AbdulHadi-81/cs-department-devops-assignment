FROM nginx:1.27-alpine

COPY *.html /usr/share/nginx/html/
COPY styles.css /usr/share/nginx/html/styles.css

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
