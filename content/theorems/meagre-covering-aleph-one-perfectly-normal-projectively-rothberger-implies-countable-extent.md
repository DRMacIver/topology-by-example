---
name: Countable extent for perfectly normal projectively Rothberger spaces when $\operatorname{cov}(\mathcal M)=\aleph_1$
kind: implication
hypotheses: [perfectly-normal, projectively-rothberger]
conclusion: countable-extent
axioms: [meagre-covering-aleph-one]
lean_proof: >-
  TopologyByExample.Projectively.rothberger_closed.extent_perfect h2 (fun hD ↦ TopologyByExample.ProjectivelyRothberger.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.extent_perfect
---
## Statement

Assume [$\operatorname{cov}(\mathcal M)=\aleph_1$](../axioms/meagre-covering-aleph-one.md).
Every [perfectly normal](../properties/perfectly-normal.md)
[projectively Rothberger](../properties/projectively-rothberger.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-gdelta-normal.md) is projectively Rothberger.
Hence it is [countable](meagre-covering-aleph-one-projectively-rothberger-discrete-implies-countable.md). $\blacksquare$
