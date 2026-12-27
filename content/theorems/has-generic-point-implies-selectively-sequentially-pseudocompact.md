---
name: 'Spaces with a generic point are selectively sequentially pseudocompact'
kind: implication
hypotheses: [has-generic-point]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.HasGenericPoint.selectivelySequentially
---
## Statement

Every space with a [generic point](../properties/has-generic-point.md) is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Every nonempty open set contains the generic point. Choosing it for every
term gives a constant convergent sequence. $\blacksquare$
