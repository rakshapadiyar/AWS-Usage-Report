#!/bin/bash

######################
#Author : Raksha
#Date : 23/11/25
#Version : v1
#This script will report the aws resource usage - s3,ec2, lambda,iam users
######################

#executes script in debug mode
set -x

#list s3 buckets
echo "Printing List of s3 buckets"
aws s3 ls

#list ec2 instances
echo "Printing List of ec2 instances"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'

#list lambda function
echo "Printing List of lambda functions"
aws lambda list-functions

#list iam users
echo "Printing List of iam users"
aws iam list-users




