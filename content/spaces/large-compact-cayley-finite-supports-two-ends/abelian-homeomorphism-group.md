---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.abelian_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.abelian_iff _ _
  (TopologyByExample.Cayley.Compact.Ends.large TopologyByExample.Cayley.FiniteSupports
  TopologyByExample.Cayley.Compact.Ends.Pair) inferInstance
  (TopologyByExample.Cayley.Compact.Ends.metrizable TopologyByExample.Cayley.FiniteSupports
  TopologyByExample.Cayley.Compact.Ends.Pair)).mpr
  (TopologyByExample.Cayley.Compact.Ends.abelian TopologyByExample.Cayley.FiniteSupports
  TopologyByExample.Cayley.Compact.Ends.Pair mul_comm mul_comm)
---
By the [classification](finite-homeomorphism-group.md), the action on the core determines the
whole group. Its [corresponding
property](../compact-cayley-finite-supports-two-ends/abelian-homeomorphism-group.md) is thus
unchanged. $\blacksquare$
