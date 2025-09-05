%dw 2.0
output application/json
---
payload map {
    id: $.id as String,
    name: $.name,
    email: $.email,
    status: $.status,
    createdAt: $.created_at,
    updatedAt: $.updated_at,
    businessUnit: $.business_unit
}