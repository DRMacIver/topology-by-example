---
name: Countable extent for perfectly normal projectively Hurewicz spaces when $\mathfrak b=\aleph_1$
kind: implication
hypotheses: [perfectly-normal, projectively-hurewicz]
conclusion: countable-extent
axioms: [bounding-number-aleph-one]
lean_proof: >-
  TopologyByExample.Projectively.hurewicz_closed.extent_perfect h2 (fun hD ↦ TopologyByExample.ProjectivelyHurewicz.countable_of_discrete a1 hD)
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.extent_perfect
---
## Statement

Assume [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [perfectly normal](../properties/perfectly-normal.md)
[projectively Hurewicz](../properties/projectively-hurewicz.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every [closed discrete subspace](projective-closed-gdelta-normal.md) is projectively Hurewicz.
Hence it is [countable](bounding-number-aleph-one-projectively-hurewicz-discrete-implies-countable.md). $\blacksquare$
