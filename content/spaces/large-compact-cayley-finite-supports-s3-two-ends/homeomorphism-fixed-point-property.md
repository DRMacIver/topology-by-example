---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.fixed_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.fixed_iff _ _ (TopologyByExample.Cayley.Compact.Ends.large
  (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle)
  TopologyByExample.Cayley.Compact.Ends.Pair) inferInstance
  (TopologyByExample.Cayley.Compact.Ends.metrizable (TopologyByExample.Cayley.FiniteSupports ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair)).not.mpr
  (TopologyByExample.Cayley.Compact.Ends.free (TopologyByExample.Cayley.FiniteSupports ×
  TopologyByExample.Cayley.Triangle))
---
By the [classification](finite-homeomorphism-group.md), every homeomorphism is the extension
of its restriction to the core. The extension of a [fixed-point-free
map](../compact-cayley-finite-supports-s3-two-ends/homeomorphism-fixed-point-property.md)
moves every first coordinate. $\blacksquare$
