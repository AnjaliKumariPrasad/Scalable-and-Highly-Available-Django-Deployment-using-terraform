#!/bin/bash

exec > /var/log/user-data.log 2>&1

yum update -y

dnf install docker -y

systemctl enable docker
systemctl start docker

docker pull anjalia123/django-ha-app:v1

docker run -d \
  -p 8000:8000 \
  --name django-app \
  anjalia123/django-ha-app:v1