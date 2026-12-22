---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.abelian_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.abelian_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large ((Multiplicative (ZMod 2)) ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable ((Multiplicative (ZMod 2)) ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0)).not.mpr
  (TopologyByExample.Cayley.Compact.Profinite.nonabelian ((Multiplicative (ZMod 2)) ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0
  (TopologyByExample.Cayley.withTriangle_noncommuting (Multiplicative (ZMod 2))))
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../profinite-cayley-cyclic-two-s3/abelian-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
