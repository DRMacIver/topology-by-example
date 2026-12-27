---
name: Countable extent for perfectly normal projectively γ spaces when $\mathfrak t=\aleph_1$
kind: implication
hypotheses: [perfectly-normal, projectively-gamma]
conclusion: countable-extent
axioms: [tower-number-aleph-one]
lean_proof: >-
  TopologyByExample.Projectively.gamma_closed.extent_perfect h2 (fun hD ↦ TopologyByExample.ProjectivelyGamma.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.extent_perfect
---
## Statement

Assume [$\mathfrak t=\aleph_1$](../axioms/tower-number-aleph-one.md).
Every [perfectly normal](../properties/perfectly-normal.md)
[projectively γ](../properties/projectively-gamma.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-gdelta-normal.md) is projectively γ.
Hence it is [countable](tower-number-aleph-one-projectively-gamma-discrete-implies-countable.md). $\blacksquare$
