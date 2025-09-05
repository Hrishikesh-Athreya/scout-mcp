%dw 2.0
output application/java

// fixed list (adjust column names if needed)
var p = vars.paymentRequest
var id = p.id
var userId = p.userId
var paymentProvider = p.paymentProvider 
var amount = p.amount
var status = p.status
var createdBefore = p.createdBefore
var createdAfter = p.createdAfter
var updatedBefore = p.updatedBefore
var updatedAfter = p.updatedAfter
var paymentType = p.paymentType
fun renderIdList(ids) = ((ids as Array) map (($ as String))) joinBy ", "
var whereClause =
  if (
    isEmpty(id) and
    isEmpty(userId) and
    isEmpty(paymentProvider) and
    isEmpty(status) and
    isEmpty(createdAfter) and
    isEmpty(createdBefore) and
    isEmpty(updatedAfter) and
    isEmpty(updatedBefore) and 
    isEmpty(paymentType)
  )
    ""
  else
    " WHERE " ++ (
      [
        ("id IN (" ++ renderIdList(id) ++ ")")                               if (!isEmpty(id)),
        ("user_id IN (" ++ renderIdList(userId) ++ ")")                         if (!isEmpty(userId)),
        ("payment_provider = '$paymentProvider'")                 if (!isEmpty(paymentProvider)),
        ("status = '$status'")                     if (!isEmpty(status)),
        ("created_at >= '$createdAfter'")            if (!isEmpty(createdAfter)),   // inclusive
        ("created_at < '$createdBefore'")            if (!isEmpty(createdBefore)),   // exclusive
        ("updated_at >= '$updatedAfter'")            if (!isEmpty(updatedAfter)),   // inclusive
        ("updated_at < '$updatedBefore'")            if (!isEmpty(updatedBefore)),   // exclusive
        ("paymentType = '$paymentType'")                 if (!isEmpty(paymentType)),
      ] joinBy " AND "
    )

---
"SELECT * FROM payments $whereClause"
