%dw 2.0
output application/json

var base64File = vars.template default ""
var dv = payload.documentValues default {}

fun mergeObjects(objs: Array<Object>) =
  (objs default []) reduce ((acc, item) -> acc ++ item)

fun tItems(prefix, items) =
  items map (item) ->
    flatten(
      [
        if (!isEmpty(item.value0)) [{ (prefix ++ ".value0"): item.value0 }] else [],
        if (!isEmpty(item.value1)) [{ (prefix ++ ".value1"): item.value1 }] else [],
        if (!isEmpty(item.value2)) [{ (prefix ++ ".value2"): item.value2 }] else [],
        if (!isEmpty(item.value3)) [{ (prefix ++ ".value3"): item.value3 }] else [],
        if (!isEmpty(item.value4)) [{ (prefix ++ ".value4"): item.value4 }] else [],
        if (!isEmpty(item.value5)) [{ (prefix ++ ".value5"): item.value5 }] else [],
        if (!isEmpty(item.value6)) [{ (prefix ++ ".value6"): item.value6 }] else []
      ]
    ) reduce ((acc, next) -> acc ++ next)

---
{
  outputFormat: "pdf",
  currencyCulture: "en-US",
  documentValues: mergeObjects(flatten([

    // Q&A
    if (!isEmpty(dv.reportHeading)) [{ reportHeading: dv.reportHeading }] else [],
    if (!isEmpty(dv.heading0)) [{ h0: dv.heading0 }] else [],
    if (!isEmpty(dv.answer0)) [{ a0: dv.answer0 }] else [],
    if (!isEmpty(dv.heading1)) [{ h1: dv.heading1 }] else [],
    if (!isEmpty(dv.answer1)) [{ a1: dv.answer1 }] else [],
    if (!isEmpty(dv.heading2)) [{ h2: dv.heading2 }] else [],
    if (!isEmpty(dv.answer2)) [{ a2: dv.answer2 }] else [],
    if (!isEmpty(dv.heading3)) [{ h3: dv.heading3 }] else [],
    if (!isEmpty(dv.answer3)) [{ a3: dv.answer3 }] else [],

    // Table 0 labels
    if (!isEmpty(dv.table0Heading)) [{ t0heading: dv.table0Heading }] else [],
    if (!isEmpty(dv.table0Column0)) [{ t0c0: dv.table0Column0 }] else [],
    if (!isEmpty(dv.table0Column1)) [{ t0c1: dv.table0Column1 }] else [],
    if (!isEmpty(dv.table0Column2)) [{ t0c2: dv.table0Column2 }] else [],
    if (!isEmpty(dv.table0Column3)) [{ t0c3: dv.table0Column3 }] else [],
    if (!isEmpty(dv.table0Column4)) [{ t0c4: dv.table0Column4 }] else [],
    if (!isEmpty(dv.table0Column5)) [{ t0c5: dv.table0Column5 }] else [],
    if (!isEmpty(dv.table0Column6)) [{ t0c6: dv.table0Column6 }] else [],

    // Table 0 items
    if (!isEmpty(dv.table0Items default [])) [{ t0items: tItems("t0items", dv.table0Items) }] else [],

    // Table 1 labels
    if (!isEmpty(dv.table1Heading)) [{ t1heading: dv.table1Heading }] else [],
    if (!isEmpty(dv.table1Column0)) [{ t1c0: dv.table1Column0 }] else [],
    if (!isEmpty(dv.table1Column1)) [{ t1c1: dv.table1Column1 }] else [],
    if (!isEmpty(dv.table1Column2)) [{ t1c2: dv.table1Column2 }] else [],
    if (!isEmpty(dv.table1Column3)) [{ t1c3: dv.table1Column3 }] else [],
    if (!isEmpty(dv.table1Column4)) [{ t1c4: dv.table1Column4 }] else [],
    if (!isEmpty(dv.table1Column5)) [{ t1c5: dv.table1Column5 }] else [],
    if (!isEmpty(dv.table1Column6)) [{ t1c6: dv.table1Column6 }] else [],

    // Table 1 items
    if (!isEmpty(dv.table1Items default [])) [{ t1items: tItems("t1items", dv.table1Items) }] else []

  ])),

  base64FileString: base64File
}
