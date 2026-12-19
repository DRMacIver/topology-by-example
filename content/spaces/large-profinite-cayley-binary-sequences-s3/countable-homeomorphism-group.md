---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.countableGroup_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.countableGroup_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large (TopologyByExample.Cayley.Sequences ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable (TopologyByExample.Cayley.Sequences ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0)).not.mpr
  (TopologyByExample.Cayley.Compact.Profinite.uncountable (TopologyByExample.Cayley.Sequences ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0)
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../profinite-cayley-binary-sequences-s3/countable-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
