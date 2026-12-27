---
name: 'Normality at a retract with isolated complement'
kind: general
concerns:
  properties: [normal, completely-normal]
status: lean
lean: TopologyByExample.IsolatedComplement.normality_iff
---
## Statement

Let $X$ be a closed subspace of $Y$ with a continuous retraction
$p:Y\to X$. Suppose every point of $Y\setminus X$ is isolated in $Y$.
Then $X$ and $Y$ agree on [normality](../properties/normal.md) and
[complete normality](../properties/completely-normal.md).

## Proof

Both conditions pass to closed subspaces. For the converse, take disjoint
closed subsets $A,B$ of $Y$ for normality, or subsets satisfying
$\overline A\cap B=A\cap\overline B=\varnothing$ for complete normality.
Their traces on $X$ satisfy the same hypotheses. Take disjoint open
neighbourhoods $U,V$ of the respective traces in $X$.

The sets
$$
(p^{-1}(U)\setminus\overline B)\cup(A\setminus X),\qquad
(p^{-1}(V)\setminus\overline A)\cup(B\setminus X)
$$
are open, since all points outside $X$ are isolated. They contain
$A,B$ respectively. The inverse images are disjoint, and the removal
of opposite closures keeps the sets disjoint after adding the isolated
points. $\blacksquare$
