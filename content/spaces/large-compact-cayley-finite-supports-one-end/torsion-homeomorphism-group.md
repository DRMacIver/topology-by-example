---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.torsion_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.torsion_iff _ _
  (TopologyByExample.Cayley.Compact.Ends.large TopologyByExample.Cayley.FiniteSupports Unit)
  inferInstance (TopologyByExample.Cayley.Compact.Ends.metrizable
  TopologyByExample.Cayley.FiniteSupports Unit)).mpr
  (TopologyByExample.Cayley.Compact.Ends.torsion TopologyByExample.Cayley.FiniteSupports Unit
  TopologyByExample.Cayley.supports_order)
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../compact-cayley-finite-supports-one-end/torsion-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
