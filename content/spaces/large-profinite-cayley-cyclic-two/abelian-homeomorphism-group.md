---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.abelian_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.abelian_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large (Multiplicative (ZMod 2)) 0) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable (Multiplicative (ZMod 2)) 0)).mpr
  (TopologyByExample.Cayley.Compact.Profinite.abelian (Multiplicative (ZMod 2)) 0 mul_comm)
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../profinite-cayley-cyclic-two/abelian-homeomorphism-group.md) is thus unchanged. $\blacksquare$
