#!/bin/bash
# Get RDS endpoint once instance is available
aws rds describe-db-instances --profile app-studio --db-instance-identifier rails-kamal-db --query "DBInstances[0].[Endpoint.Address,Endpoint.Port,DBInstanceStatus]" --output text
