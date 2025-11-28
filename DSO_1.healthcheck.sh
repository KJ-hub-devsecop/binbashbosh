#!/bin/bash
systemctl is-active --quiet nginx
curl -Is https://example.com | grep 200
