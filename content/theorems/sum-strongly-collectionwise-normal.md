---
name: A disjoint sum is strongly collectionwise normal iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.stronglyCollectionwiseNormal_sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
if and only if both $X$ and $Y$ are strongly collectionwise normal.

## Proof

Suppose both summands are strongly collectionwise normal. Restrict
a neighbourhood $R$ of the diagonal to $X^2$ and $Y^2$. Choose
neighbourhoods $S_X$ and $S_Y$ of the respective diagonals whose
relational squares lie in these restrictions. The union $S_X\cup S_Y$
is a neighbourhood of the diagonal of the sum because the summands
are open. Its relational square lies in $R$ since no point of the
sum belongs to both summands.

Conversely, extend a neighbourhood of the diagonal of $X$ by adding
all of $Y^2$. If the sum is strongly collectionwise normal, choose a
diagonal neighbourhood whose relational square lies in this extension.
Its restriction to $X^2$ works for the original neighbourhood. The
same argument applies to $Y$. $\blacksquare$
