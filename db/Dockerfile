FROM quay.io/centos/centos:stream9
MAINTAINER "DEV ops team"
COPY mongo.repo /etc/yum.repos.d
RUN yum -y install -y mongodb-org
EXPOSE 27019
RUN mkdir -P /data/db
VOLUME /data/db
CMD ["mongod"]
