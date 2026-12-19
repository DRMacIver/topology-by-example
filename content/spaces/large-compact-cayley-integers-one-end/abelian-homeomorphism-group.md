---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.abelian_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.abelian_iff _ _
  (TopologyByExample.Cayley.Compact.Ends.large TopologyByExample.Cayley.Cyclic Unit)
  inferInstance (TopologyByExample.Cayley.Compact.Ends.metrizable
  TopologyByExample.Cayley.Cyclic Unit)).mpr (TopologyByExample.Cayley.Compact.Ends.abelian
  TopologyByExample.Cayley.Cyclic Unit mul_comm mul_comm)
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../compact-cayley-integers-one-end/abelian-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
