---
value: false
status: lean
lean: TopologyByExample.PowerRows.meagre_row
lean_proof: >-
  not_not.mpr (TopologyByExample.PowerRows.meagre_row
  (Classical.choice (TopologyByExample.WideLindelof.exists_matrix required_pos_ch)))
---
The [category argument for powers of row spaces](../../families/wide-matrix-powers/values/not-second-category.md)
already applies to one factor. The countable family of conditions
prescribing a constant bit on one of the cones $x\cap\omega=\{n\}$
puts all but countably many rows in a countable union of nowhere dense
sets, and the remaining points are nowhere dense too. $\blacksquare$
