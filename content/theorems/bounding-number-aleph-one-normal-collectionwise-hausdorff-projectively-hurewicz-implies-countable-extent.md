---
name: Countable extent for normal collectionwise Hausdorff projectively Hurewicz spaces when $\mathfrak b=\aleph_1$
kind: implication
hypotheses: [normal, collectionwise-hausdorff, projectively-hurewicz]
conclusion: countable-extent
axioms: [bounding-number-aleph-one]
lean_proof: >-
  TopologyByExample.Projectively.hurewicz_closed.extent_collectionwise h3 (fun hD ↦ TopologyByExample.ProjectivelyHurewicz.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.extent_collectionwise
---
## Statement

Assume [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[projectively Hurewicz](../properties/projectively-hurewicz.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-discrete-normal-collectionwise-hausdorff.md) is projectively Hurewicz.
Hence it is [countable](bounding-number-aleph-one-projectively-hurewicz-discrete-implies-countable.md). $\blacksquare$
