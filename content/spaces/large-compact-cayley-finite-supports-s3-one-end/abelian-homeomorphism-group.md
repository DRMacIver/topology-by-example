---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.abelian_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.abelian_iff _ _
  (TopologyByExample.Cayley.Compact.Ends.large (TopologyByExample.Cayley.FiniteSupports ×
  TopologyByExample.Cayley.Triangle) Unit) inferInstance
  (TopologyByExample.Cayley.Compact.Ends.metrizable (TopologyByExample.Cayley.FiniteSupports ×
  TopologyByExample.Cayley.Triangle) Unit)).not.mpr
  (TopologyByExample.Cayley.Compact.Ends.nonabelian (TopologyByExample.Cayley.FiniteSupports ×
  TopologyByExample.Cayley.Triangle) Unit (TopologyByExample.Cayley.withTriangle_noncommuting
  TopologyByExample.Cayley.FiniteSupports))
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../compact-cayley-finite-supports-s3-one-end/abelian-homeomorphism-group.md) is
thus unchanged. $\blacksquare$
