---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.torsion_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.torsion_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1)).not.mpr
  (TopologyByExample.Cayley.Compact.Profinite.nontorsion
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1
  (TopologyByExample.Cayley.withTriangle_infiniteOrder
  TopologyByExample.Cayley.Compact.Profinite.CyclicProduct
  TopologyByExample.Cayley.Compact.Profinite.cyclicProduct_order))
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../profinite-cayley-cyclic-product-s3-fixed/torsion-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
