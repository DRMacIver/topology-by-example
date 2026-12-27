---
name: 'Finite spaces are $\Delta$-spaces'
kind: implication
hypotheses: [finite]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.DeltaSetSpace.of_finite
---
## Statement

Every [finite](../properties/finite.md) space is a
[$\Delta$-space](../properties/delta-set-space.md).

## Proof

A decreasing sequence of subsets of a finite space stabilises.
If the intersection is empty, expand the nonempty terms to the whole
space and keep the empty terms. $\blacksquare$
