---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.abelian_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.abelian_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large
  TopologyByExample.Cayley.Compact.Profinite.CyclicProduct 1) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable
  TopologyByExample.Cayley.Compact.Profinite.CyclicProduct 1)).mpr
  (TopologyByExample.Cayley.Compact.Profinite.abelian
  TopologyByExample.Cayley.Compact.Profinite.CyclicProduct 1 mul_comm)
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../profinite-cayley-cyclic-product-fixed/abelian-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
