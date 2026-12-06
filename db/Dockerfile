FROM quay.io/centos/centos:stream9
COPY mongo.repo /etc/yum.repos.d
RUN yum -y install -y mongodb-org
RUN yum -y install net-tools
EXPOSE 27017
RUN mkdir -p /data/db
VOLUME /data/db
CMD ["mongod", "--bind_ip_all"]