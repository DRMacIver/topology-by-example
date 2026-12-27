---
name: 'Selective sequential pseudocompactness of a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md)
if and only if both $X$ and $Y$ are.

## Proof

*From the summands to the sum.* Pass to a subsequence of the
given open sets meeting one summand. In their intersections with this
summand choose points having a convergent subsequence. This subsequence
still converges in the sum, and the remaining choices may be arbitrary.

*From the sum to the summands.* The empty space satisfies the condition
vacuously. Each nonempty summand is a [continuous image](selectively-sequentially-pseudocompact-dense-images.md)
of the sum by collapsing the other summand to one of its points. $\blacksquare$
