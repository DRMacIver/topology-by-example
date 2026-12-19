---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.torsion_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.torsion_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large (TopologyByExample.Cayley.Sequences ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable (TopologyByExample.Cayley.Sequences ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0)).mpr
  (TopologyByExample.Cayley.Compact.Profinite.torsion (TopologyByExample.Cayley.Sequences ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0
  (TopologyByExample.Cayley.withTriangle_order TopologyByExample.Cayley.Sequences
  TopologyByExample.Cayley.sequences_order))
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../profinite-cayley-binary-sequences-s3/torsion-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
