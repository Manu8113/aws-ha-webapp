#!/bin/bash

cat > /etc/systemd/system/aws-ha-app.service <<'EOF'
[Unit]
Description=AWS HA Web Application
After=network.target

[Service]
WorkingDirectory=/opt/aws-ha-webapp
ExecStart=/usr/local/bin/gunicorn --bind 0.0.0.0:8080 app:app
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable aws-ha-app
systemctl restart aws-ha-app
