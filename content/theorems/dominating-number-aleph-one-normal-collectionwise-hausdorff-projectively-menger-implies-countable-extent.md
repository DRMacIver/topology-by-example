---
name: Countable extent for normal collectionwise Hausdorff projectively Menger spaces when $\mathfrak d=\aleph_1$
kind: implication
hypotheses: [normal, collectionwise-hausdorff, projectively-menger]
conclusion: countable-extent
axioms: [dominating-number-aleph-one]
lean_proof: >-
  TopologyByExample.Projectively.menger_closed.extent_collectionwise h3 (fun hD ↦ TopologyByExample.ProjectivelyMenger.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.extent_collectionwise
---
## Statement

Assume [$\mathfrak d=\aleph_1$](../axioms/dominating-number-aleph-one.md).
Every [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[projectively Menger](../properties/projectively-menger.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-discrete-normal-collectionwise-hausdorff.md) is projectively Menger.
Hence it is [countable](dominating-number-aleph-one-projectively-menger-discrete-implies-countable.md). $\blacksquare$
