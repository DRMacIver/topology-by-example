---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.abelian_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.abelian_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large (TopologyByExample.Cayley.Sequences ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable (TopologyByExample.Cayley.Sequences ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0)).not.mpr
  (TopologyByExample.Cayley.Compact.Profinite.nonabelian (TopologyByExample.Cayley.Sequences ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0
  (TopologyByExample.Cayley.withTriangle_noncommuting TopologyByExample.Cayley.Sequences))
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../profinite-cayley-binary-sequences-s3/abelian-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
