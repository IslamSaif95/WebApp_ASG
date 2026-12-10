#!/bin/bash
apt-get update -y
apt-get install -y nginx

# IMDSv2: get a token, then read instance metadata
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)

cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head><title>My Route Project</title></head>
<body style="font-family:sans-serif;text-align:center;margin-top:80px">
  <h1>Hello from my AWS infrastructure</h1>
  <p>Instance ID: <b>$INSTANCE_ID</b></p>
  <p>Availability Zone: <b>$AZ</b></p>
</body>
</html>
EOF

systemctl enable nginx
systemctl restart nginx