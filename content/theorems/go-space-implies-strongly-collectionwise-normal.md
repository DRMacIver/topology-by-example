---
name: GO-spaces are strongly collectionwise normal
kind: implication
hypotheses: [go-space]
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.OrderedShrinking.stronglyCollectionwiseNormal
---
## Statement

Every [GO-space](../properties/go-space.md) is
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md).

## Proof

Let $R$ be a neighbourhood of the diagonal. Take a
[locally finite closed cover](go-space-locally-finite-squares.md)
$(F_U)$ with $F_U\subseteq U$, where $U$ ranges over the open sets
with $U\times U\subseteq R$.

Put $(x,y)\in S$ if, for every such $U$,
$$
x\in F_U\ \Longrightarrow\ y\in U,\qquad
y\in F_U\ \Longrightarrow\ x\in U.
$$
At each $p$, intersect the finitely many $U$ with $p\in F_U$ and
remove the union of all $F_U$ missing $p$. This removes a closed set
by local finiteness. The resulting open neighbourhood of $p$ has
its square in $S$.

If $(x,y),(y,z)\in S$, take $F_U$ containing $y$. Then $x,z\in U$,
so $(x,z)\in R$. Thus $S\circ S\subseteq R$. $\blacksquare$
