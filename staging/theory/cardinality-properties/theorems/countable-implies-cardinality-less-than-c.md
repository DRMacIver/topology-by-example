---
name: Every countable space has cardinality less than the continuum
kind: implication
hypotheses:
- countable
conclusion: cardinality-less-than-c
axioms: []
status: lean
lean: TopologyByExample.countable_cardinalityLessThanContinuum
---
## Statement

Every countable space has cardinality less than the continuum.

## Proof

Its cardinality is at most $\aleph_0$, which is strictly smaller than $2^{\aleph_0}$ by Cantor's theorem. $\blacksquare$
