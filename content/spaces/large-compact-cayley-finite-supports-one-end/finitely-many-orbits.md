---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.not_finite_orbits
lean_proof: >-
  @TopologyByExample.Thickening.Data.not_finite_orbits _ _
  (TopologyByExample.Cayley.Compact.Ends.large TopologyByExample.Cayley.FiniteSupports Unit)
  inferInstance (TopologyByExample.Cayley.Compact.Ends.metrizable
  TopologyByExample.Cayley.FiniteSupports Unit)
---
By the [classification](finite-homeomorphism-group.md), every homeomorphism
preserves the second coordinate. Its range is the infinite continuum $K$. $\blacksquare$
