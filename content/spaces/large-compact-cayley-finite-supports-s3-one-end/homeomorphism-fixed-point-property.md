---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.fixed_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.fixed_iff _ _ (TopologyByExample.Cayley.Compact.Ends.large
  (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) Unit)
  inferInstance (TopologyByExample.Cayley.Compact.Ends.metrizable
  (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) Unit)).mpr
  (TopologyByExample.Cayley.Compact.Ends.fixed (TopologyByExample.Cayley.FiniteSupports ×
  TopologyByExample.Cayley.Triangle))
---
By the [classification](finite-homeomorphism-group.md), every homeomorphism is the extension
of its restriction to the core. That restriction has a [fixed
point](../compact-cayley-finite-supports-s3-one-end/homeomorphism-fixed-point-property.md). $\blacksquare$
