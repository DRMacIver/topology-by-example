---
name: Hereditary Lindelöfness from products and the deleted square
kind: implication
hypotheses: [productively-lindelof, t2, lindelof-deleted-square]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.ProductivelyLindelof.hereditarily_of_deleted
---
## Statement

A [productively Lindelöf](../properties/productively-lindelof.md)
[Hausdorff](../properties/t2.md) space $X$ with
[Lindelöf deleted square](../properties/lindelof-deleted-square.md)
is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Choose a [countable family of open sets separating points](lindelof-deleted-square-separating.md)
$\mathcal U$ so that for each ordered pair $x\ne y$ there is
a $U\in\mathcal U$ containing $x$ and missing $y$.

Given any $A\subseteq X$, give a copy $Y$ of $A$ the topology generated
by the sets $A\setminus U$ for $U\in\mathcal U$. This is a countable
subbase, so $Y$ is second countable and hence Lindelöf. It follows
that $X\times Y$ is Lindelöf.

The set $\{(y,y):y\in A\}$ is closed in this product. Indeed, if
$x\ne y$, choose $U$ as above. The open rectangle
$U\times(A\setminus U)$ contains $(x,y)$ and misses the set.
The first projection now exhibits $A$, with its original subspace
topology, as the continuous image of a Lindelöf space. $\blacksquare$
