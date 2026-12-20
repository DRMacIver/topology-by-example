---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.torsion_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.torsion_iff _ _
  (TopologyByExample.Cayley.Compact.Ends.large TopologyByExample.Cayley.Cyclic Unit)
  inferInstance (TopologyByExample.Cayley.Compact.Ends.metrizable
  TopologyByExample.Cayley.Cyclic Unit)).not.mpr
  (TopologyByExample.Cayley.Compact.Ends.nontorsion TopologyByExample.Cayley.Cyclic Unit
  TopologyByExample.Cayley.cyclic_order)
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../compact-cayley-integers-one-end/torsion-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
