%dw 2.0
output application/java

// fixed list (adjust column names if needed)
var p = attributes.queryParams
var id = p.id
var name = p.name
var email = p.email 
var status = p.status
var createdAfter = p.createdAfter
var createdBefore = p.createdBefore
var updatedAfter = p.updatedAfter
var updatedBefore = p.updatedBefore
var businessUnit = p.businessUnit
var whereClause =
  if (
    isEmpty(id) and
    isEmpty(name) and
    isEmpty(email) and
    isEmpty(status) and
    isEmpty(createdAfter) and
    isEmpty(createdBefore) and
    isEmpty(updatedAfter) and
    isEmpty(updatedBefore) and 
    isEmpty(businessUnit)
  )
    ""
  else
    " WHERE " ++ (
      [
        ("id = " ++ (id as String))                               if (!isEmpty(id)),
        ("name = '$name'")                           if (!isEmpty(name)),
        ("email = '$email'")                 if (!isEmpty(email)),
        ("status = '$status'")                     if (!isEmpty(status)),
        ("created_at >= '$createdAfter'")            if (!isEmpty(createdAfter)),   // inclusive
        ("created_at < '$createdBefore'")            if (!isEmpty(createdBefore)),   // exclusive
        ("updated_at >= '$updatedAfter'")            if (!isEmpty(updatedAfter)),   // inclusive
        ("updated_at < '$updatedBefore'")            if (!isEmpty(updatedBefore)),   // exclusive
        ("business_unit = '$businessUnit'")                 if (!isEmpty(businessUnit)),
      ] joinBy " AND "
    )

---
"SELECT * FROM users $whereClause"
