# roboshop-kms-ec2

KMS:
===
Kms key is used to encrypt the ebs storage disk ,rds,eks node group,....
to protect/steal data from unauthorized users

HTTP is a communication protocol that sends data in plaintext over the network and is not secure. HTTPS is HTTP secured with TLS encryption, which ensures data confidentiality and integrity during transmission.
Certificate Manager:
===================
EBS volume is encrypted through KMS key
EC2 -> EBS decrypt internally using data key
when data moves from client to server(Data is in transit) use TLS/HTTPS

Role of ACM

ACM:

provides SSL/TLS certificates
enables HTTPS for applications

So:

ACM → gives certificate
TLS → uses certificate to encrypt traffic
HTTPS → secure HTTP using TLS



* today work : run github action runner ci/cd pipeline
* run kms for both ec2 and eks
* check LB under public subnets and check service type LB is created under public subnets or not
* run roboshop application 
* 