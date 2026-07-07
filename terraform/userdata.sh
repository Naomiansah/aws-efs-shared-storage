#!/bin/bash
dnf update -y
dnf install -y amazon-efs-utils

mkdir -p /mnt/efs

echo "${efs_id}:/ /mnt/efs efs _netdev,tls 0 0" >> /etc/fstab

mount -a

echo "EFS mounted successfully on $(hostname)" > /mnt/efs/efs-test.txt