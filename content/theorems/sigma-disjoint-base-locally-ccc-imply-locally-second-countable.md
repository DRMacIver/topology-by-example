---
name: 'Counting disjoint basic opens locally'
kind: implication
hypotheses: [sigma-disjoint-base, locally-ccc]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.HasSigmaDisjointBase.locallySecondCountable
---
## Statement

A [locally ccc](../properties/locally-ccc.md) space with a
[σ-disjoint base](../properties/sigma-disjoint-base.md) is
[locally second countable](../properties/locally-second-countable.md).

## Proof

Restrict the base to a neighbourhood satisfying the countable
chain condition. The disjoint families remain disjoint. Hence the
neighbourhood is
[second countable](sigma-disjoint-base-ccc-imply-second-countable.md). $\blacksquare$
