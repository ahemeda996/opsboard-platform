#!/usr/bin/env bash
# Lists anything left running in the project region.
set -uo pipefail
R=us-east-1
bad=0

check() {
  local name=$1 out; shift
  if ! out=$("$@" --region "$R" --output text 2>&1); then
    echo "ERROR  $name: $out"; bad=1
  elif [ -n "$out" ] && [ "$out" != "None" ]; then
    echo "FOUND  $name"; echo "$out"; bad=1
  else
    echo "ok     $name"
  fi
}

check "EKS clusters"   aws eks list-clusters --query 'clusters[]'
check "EC2 instances"  aws ec2 describe-instances --filters Name=instance-state-name,Values=pending,running,stopping,stopped --query 'Reservations[].Instances[].[InstanceId,InstanceType,State.Name]'
check "EBS volumes"    aws ec2 describe-volumes --query 'Volumes[].[VolumeId,Size,State]'
check "Load balancers" aws elbv2 describe-load-balancers --query 'LoadBalancers[].[LoadBalancerName,State.Code]'
check "NAT gateways"   aws ec2 describe-nat-gateways --filter Name=state,Values=pending,available --query 'NatGateways[].[NatGatewayId,State]'
check "Elastic IPs"    aws ec2 describe-addresses --query 'Addresses[].[PublicIp,AllocationId]'
check "Project VPC"    aws ec2 describe-vpcs --filters Name=tag:Project,Values=opsboard-eks --query 'Vpcs[].[VpcId,CidrBlock]'

if [ "$bad" -eq 0 ]; then echo "CLEAN: nothing left"; else echo "CHECK THE LINES ABOVE"; fi
exit "$bad"
