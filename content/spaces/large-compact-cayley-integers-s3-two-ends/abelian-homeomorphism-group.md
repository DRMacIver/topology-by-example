---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.abelian_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.abelian_iff _ _
  (TopologyByExample.Cayley.Compact.Ends.large (TopologyByExample.Cayley.Cyclic ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair) inferInstance
  (TopologyByExample.Cayley.Compact.Ends.metrizable (TopologyByExample.Cayley.Cyclic ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair)).not.mpr
  (TopologyByExample.Cayley.Compact.Ends.nonabelian (TopologyByExample.Cayley.Cyclic ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair
  (TopologyByExample.Cayley.withTriangle_noncommuting TopologyByExample.Cayley.Cyclic))
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../compact-cayley-integers-s3-two-ends/abelian-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
