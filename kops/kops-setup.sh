#!/bin/bash

# Set S3 state store (replace with your actual bucket name)
export KOPS_STATE_STORE=s3://<your-kops-state-bucket-name>
export NAME=hyma.k8s.local

# 1. Create the cluster configuration
kops create cluster $NAME \
  --zones us-east-1a,us-east-1b,us-east-1c \
  --master-count=1 \
  --master-size=c7i-flex.large \
  --master-volume-size=30 \
  --node-count=3 \
  --node-size=t3.micro \
  --node-volume-size=20 \
  --image=ami-02fffd5f990bcc920

# 2. Launch the cluster on AWS
kops update cluster --name $NAME --yes --admin

# 3. Validate cluster status
# kops validate cluster --wait 10m

# 4. Delete cluster when finished practicing (to avoid AWS charges)
# kops delete cluster --name $NAME --yes 
