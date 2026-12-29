#!/bin/bash

#Author : Sahil Bagde
#Date : 27 December 2026

#This script tracks the usage of the aws resources.

 
#AWS S3
#AWS EC2
#AWS IAM
#AWS Lambda
set -x

#list S3 buckets
echo "Print list of S3 buckets"
aws s3 ls

#list ec2 instances
echo "Print list of ec2 instances"
aws ec2 describe-instances |jq '.Reservations[].Instances[].InstanceId'

#list iam users
echo "print the list of IAM users"
aws iam list-users

#list lambda functions
echo "print list of lambda functions"
aws lambda list-functions
echo "There are no lambda functions"

#script ends
