%dw 2.0
output application/json
---
payload map {
    id: $.id as String,
    userId: $.user_id,
    paymentProvider: $.payment_provider,
    amount: $.amount as String,
    status: $.status,
    paymentType: $.payment_Type,
    createdAt: $.created_at,
    updatedAt: $.updated_at
}