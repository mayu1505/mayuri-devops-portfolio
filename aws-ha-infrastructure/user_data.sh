#!/bin/bash
set -euxo pipefail

dnf install -y httpd

TOKEN="$(curl -sS -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")"
INSTANCE_ID="$(curl -sS -H "X-aws-ec2-metadata-token: ${TOKEN}" \
  http://169.254.169.254/latest/meta-data/instance-id)"
AZ="$(curl -sS -H "X-aws-ec2-metadata-token: ${TOKEN}" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)"

cat > /var/www/html/index.html <<EOF
<!doctype html>
<html lang="en">
  <head><meta charset="utf-8"><title>Terraform HA Web Demo</title></head>
  <body>
    <h1>Highly Available AWS Web Tier</h1>
    <p>Served by instance: ${INSTANCE_ID}</p>
    <p>Availability Zone: ${AZ}</p>
    <p>Provisioned with Terraform and managed by an Auto Scaling Group.</p>
  </body>
</html>
EOF

systemctl enable httpd
systemctl start httpd
