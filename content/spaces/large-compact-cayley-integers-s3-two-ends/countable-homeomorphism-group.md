---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.countableGroup_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.countableGroup_iff _ _
  (TopologyByExample.Cayley.Compact.Ends.large (TopologyByExample.Cayley.Cyclic ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair) inferInstance
  (TopologyByExample.Cayley.Compact.Ends.metrizable (TopologyByExample.Cayley.Cyclic ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair)).mpr
  (TopologyByExample.Cayley.Compact.Ends.countable (TopologyByExample.Cayley.Cyclic ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair)
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../compact-cayley-integers-s3-two-ends/countable-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
