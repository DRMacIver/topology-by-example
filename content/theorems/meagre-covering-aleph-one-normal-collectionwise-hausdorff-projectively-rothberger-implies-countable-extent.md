---
name: Countable extent for normal collectionwise Hausdorff projectively Rothberger spaces when $\operatorname{cov}(\mathcal M)=\aleph_1$
kind: implication
hypotheses: [normal, collectionwise-hausdorff, projectively-rothberger]
conclusion: countable-extent
axioms: [meagre-covering-aleph-one]
lean_proof: >-
  TopologyByExample.Projectively.rothberger_closed.extent_collectionwise h3 (fun hD ↦ TopologyByExample.ProjectivelyRothberger.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.extent_collectionwise
---
## Statement

Assume [$\operatorname{cov}(\mathcal M)=\aleph_1$](../axioms/meagre-covering-aleph-one.md).
Every [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[projectively Rothberger](../properties/projectively-rothberger.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-discrete-normal-collectionwise-hausdorff.md) is projectively Rothberger.
Hence it is [countable](meagre-covering-aleph-one-projectively-rothberger-discrete-implies-countable.md). $\blacksquare$
