---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.fixed_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.fixed_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1)).mpr
  (TopologyByExample.Cayley.Compact.Profinite.fixed
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle))
---
By the [classification](finite-homeomorphism-group.md), every homeomorphism is the extension
of its restriction to the core. That restriction has a [fixed
point](../profinite-cayley-cyclic-product-s3-fixed/homeomorphism-fixed-point-property.md). $\blacksquare$
