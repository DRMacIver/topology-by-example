---
name: 'Sequential pseudocompactness of a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: sequentially-pseudocompact
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
if and only if both $X$ and $Y$ are.

## Proof

*From the summands to the sum.* Restrict to a subsequence of
the given open sets meeting a fixed summand and intersect them with that
summand. Take a further subsequence eventually meeting every neighbourhood
of some point there. Each neighbourhood in the sum restricts to such a
neighbourhood, so the same subsequence works in the sum.

*From the sum to the summands.* The empty space satisfies the condition
vacuously. Each nonempty summand is a [continuous image](sequentially-pseudocompact-dense-images.md)
of the sum by collapsing the other summand to one of its points. $\blacksquare$
