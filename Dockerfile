# Stage 1
FROM nginx:alpine as builder
COPY website/index.html /usr/share/nginx/html/

# Stage 2
FROM nginx:alpine
COPY --from=builder /usr/share/nginx/html/ /usr/share/nginx/html/
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]


