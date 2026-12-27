---
name: Countable extent for normal collectionwise Hausdorff projectively γ spaces when $\mathfrak t=\aleph_1$
kind: implication
hypotheses: [normal, collectionwise-hausdorff, projectively-gamma]
conclusion: countable-extent
axioms: [tower-number-aleph-one]
lean_proof: >-
  TopologyByExample.Projectively.gamma_closed.extent_collectionwise h3 (fun hD ↦ TopologyByExample.ProjectivelyGamma.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.extent_collectionwise
---
## Statement

Assume [$\mathfrak t=\aleph_1$](../axioms/tower-number-aleph-one.md).
Every [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[projectively γ](../properties/projectively-gamma.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-discrete-normal-collectionwise-hausdorff.md) is projectively γ.
Hence it is [countable](tower-number-aleph-one-projectively-gamma-discrete-implies-countable.md). $\blacksquare$
