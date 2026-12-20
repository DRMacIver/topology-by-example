---
value: false
status: lean
lean: TopologyByExample.Thickening.Data.finiteGroup_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.finiteGroup_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1)).not.mpr
  (TopologyByExample.Cayley.Compact.Profinite.infinite
  (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1)
---
The [source attachment
argument](../large-profinite-cayley-cyclic-two/finite-homeomorphism-group.md) applies to this
network. Its sources form a closed invariant totally disconnected set with dense complement.
The core is recovered from neighbourhood cardinalities, and rigidity forces the second
coordinate to remain unchanged. Conversely every [symmetry of the
network](../profinite-cayley-cyclic-product-s3-fixed/finite-homeomorphism-group.md) extends
by acting on the first coordinate. Hence there are infinitely many homeomorphisms, as for the
[original
network](../profinite-cayley-cyclic-product-s3-fixed/finite-homeomorphism-group.md). $\blacksquare$
