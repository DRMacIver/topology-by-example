---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.fixed_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.fixed_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large ((Multiplicative (ZMod 2)) ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable ((Multiplicative (ZMod 2)) ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0)).not.mpr
  (TopologyByExample.Cayley.Compact.Profinite.free ((Multiplicative (ZMod 2)) ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle))
---
By the [classification](finite-homeomorphism-group.md), every homeomorphism is the extension
of its restriction to the core. The extension of a [fixed-point-free
map](../profinite-cayley-cyclic-two-s3/homeomorphism-fixed-point-property.md) moves every
first coordinate. $\blacksquare$
