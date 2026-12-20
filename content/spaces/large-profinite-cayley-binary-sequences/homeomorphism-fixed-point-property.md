---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.fixed_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.fixed_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large TopologyByExample.Cayley.Sequences 0)
  inferInstance (TopologyByExample.Cayley.Compact.Profinite.metrizable
  TopologyByExample.Cayley.Sequences 0)).not.mpr
  (TopologyByExample.Cayley.Compact.Profinite.free TopologyByExample.Cayley.Sequences)
---
By the [classification](finite-homeomorphism-group.md), every homeomorphism is the extension
of its restriction to the core. The extension of a [fixed-point-free
map](../profinite-cayley-binary-sequences/homeomorphism-fixed-point-property.md) moves every
first coordinate. $\blacksquare$
