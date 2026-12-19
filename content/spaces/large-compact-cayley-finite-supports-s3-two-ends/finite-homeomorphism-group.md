---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.finiteGroup_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.finiteGroup_iff _ _
  (TopologyByExample.Cayley.Compact.Ends.large (TopologyByExample.Cayley.FiniteSupports ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair) inferInstance
  (TopologyByExample.Cayley.Compact.Ends.metrizable (TopologyByExample.Cayley.FiniteSupports ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair)).not.mpr
  (TopologyByExample.Cayley.Compact.Ends.infinite (TopologyByExample.Cayley.FiniteSupports ×
  TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair)
---
The [source attachment
argument](../large-profinite-cayley-cyclic-two/finite-homeomorphism-group.md) applies to this
network. Its sources form a closed invariant totally disconnected set with dense complement.
The core is recovered from neighbourhood cardinalities, and rigidity forces the second
coordinate to remain unchanged. Conversely every [symmetry of the
network](../compact-cayley-finite-supports-s3-two-ends/finite-homeomorphism-group.md) extends
by acting on the first coordinate. Hence there are infinitely many homeomorphisms, as for the
[original
network](../compact-cayley-finite-supports-s3-two-ends/finite-homeomorphism-group.md). $\blacksquare$
