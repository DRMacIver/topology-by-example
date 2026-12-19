---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.finiteGroup_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.finiteGroup_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large ((Multiplicative (ZMod 2)) ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable ((Multiplicative (ZMod 2)) ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0)).mpr
  (TopologyByExample.Cayley.Compact.Profinite.homeo_finite ((Multiplicative (ZMod 2)) ×
  TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 0)
---
The [source attachment
argument](../large-profinite-cayley-cyclic-two/finite-homeomorphism-group.md) applies to this
network. Its sources form a closed invariant totally disconnected set with dense complement.
The core is recovered from neighbourhood cardinalities, and rigidity forces the second
coordinate to remain unchanged. Conversely every [symmetry of the
network](../profinite-cayley-cyclic-two-s3/finite-homeomorphism-group.md) extends by acting
on the first coordinate. Hence there are finitely many homeomorphisms, as for the [original
network](../profinite-cayley-cyclic-two-s3/finite-homeomorphism-group.md). $\blacksquare$
