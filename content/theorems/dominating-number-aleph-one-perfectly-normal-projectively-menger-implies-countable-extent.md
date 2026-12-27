---
name: Countable extent for perfectly normal projectively Menger spaces when $\mathfrak d=\aleph_1$
kind: implication
hypotheses: [perfectly-normal, projectively-menger]
conclusion: countable-extent
axioms: [dominating-number-aleph-one]
lean_proof: >-
  TopologyByExample.Projectively.menger_closed.extent_perfect h2 (fun hD ↦ TopologyByExample.ProjectivelyMenger.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.extent_perfect
---
## Statement

Assume [$\mathfrak d=\aleph_1$](../axioms/dominating-number-aleph-one.md).
Every [perfectly normal](../properties/perfectly-normal.md)
[projectively Menger](../properties/projectively-menger.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-gdelta-normal.md) is projectively Menger.
Hence it is [countable](dominating-number-aleph-one-projectively-menger-discrete-implies-countable.md). $\blacksquare$
