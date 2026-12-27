---
name: 'Countable pracompactness of a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: countably-pracompact
status: lean
lean: TopologyByExample.CountablyPracompactSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [countably pracompact](../properties/countably-pracompact.md)
if and only if both $X$ and $Y$ are.

## Proof

*From the summands to the sum.* Take the union of the dense
witnesses in the two summands. It is dense in the sum, and any sequence
in the union has a subsequence in one of the two witnesses. Its cluster
point in that summand is a cluster point of the full sequence in the sum.

*From the sum to the summands.* The empty space satisfies the condition
vacuously. Each nonempty summand is a [continuous image](countably-pracompact-dense-images.md)
of the sum by collapsing the other summand to one of its points. $\blacksquare$
