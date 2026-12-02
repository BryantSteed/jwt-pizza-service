host=localhost:3000

# Login as admin to get a token
response=$(curl -s -X PUT $host/api/auth -d '{"email":"a@jwt.com", "password":"admin"}' -H 'Content-Type: application/json')
token=$(echo $response | jq -r '.token')

# Enable chaos
curl -X PUT $host/api/order/chaos/false -H "Authorization: Bearer $token"
