---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.fixed_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.fixed_iff _ _ (TopologyByExample.Cayley.Compact.Ends.large
  TopologyByExample.Cayley.FiniteSupports Unit) inferInstance
  (TopologyByExample.Cayley.Compact.Ends.metrizable TopologyByExample.Cayley.FiniteSupports
  Unit)).mpr (TopologyByExample.Cayley.Compact.Ends.fixed
  TopologyByExample.Cayley.FiniteSupports)
---
By the [classification](finite-homeomorphism-group.md), every homeomorphism is the extension
of its restriction to the core. That restriction has a [fixed
point](../compact-cayley-finite-supports-one-end/homeomorphism-fixed-point-property.md). $\blacksquare$
