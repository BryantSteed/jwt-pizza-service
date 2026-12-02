#!/usr/bin/env bash
host=localhost:3000

# Login as admin to get a token
response=$(curl -s -X PUT $host/api/auth -d '{"email":"a@jwt.com", "password":"admin"}' -H 'Content-Type: application/json')
token=$(echo $response | jq -r '.token')

# Enable chaos
curl -X PUT $host/api/order/chaos/true -H "Authorization: Bearer $token"

# Attempt to place an order (repeat to see random 500 errors)
curl -s -o /dev/null -w '%{http_code}\n' \
  -X POST "$host/api/order" \
  -H 'Content-Type: application/json' \
  -d '{"franchiseId": 1, "storeId":1, "items":[{ "menuId": 1, "description": "Veggie", "price": 0.05 }]}' \
  -H "Authorization: Bearer $token"