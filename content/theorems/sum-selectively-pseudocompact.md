---
name: 'Selective pseudocompactness of a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: selectively-pseudocompact
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [selectively pseudocompact](../properties/selectively-pseudocompact.md)
if and only if both $X$ and $Y$ are.

## Proof

*From the summands to the sum.* Infinitely many of the given
nonempty open sets meet one summand. On that subsequence choose points
in the summand with a cluster point there. Make the omitted choices
arbitrarily. The cluster point still works in the sum.

*From the sum to the summands.* The empty space satisfies the condition
vacuously. Each nonempty summand is a [continuous image](selectively-pseudocompact-dense-images.md)
of the sum by collapsing the other summand to one of its points. $\blacksquare$
