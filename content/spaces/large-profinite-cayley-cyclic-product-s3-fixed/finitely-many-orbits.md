---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.not_finite_orbits
lean_proof: >-
  @TopologyByExample.Thickening.Data.not_finite_orbits _ _
  (TopologyByExample.Cayley.Compact.Profinite.large
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1)
---
By the [classification](finite-homeomorphism-group.md), every homeomorphism
preserves the second coordinate. Its range is the infinite continuum $K$. $\blacksquare$
