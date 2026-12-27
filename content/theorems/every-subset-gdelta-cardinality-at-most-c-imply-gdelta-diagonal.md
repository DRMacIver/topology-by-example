---
name: '$G_\delta$-diagonals in Q-spaces of size at most the continuum'
kind: implication
hypotheses: [every-subset-gdelta, cardinality-at-most-c]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.EverySubsetGDelta.gdeltaDiagonal
---
## Statement

Every [Q-space](../properties/every-subset-gdelta.md) of
[cardinality at most the continuum](../properties/cardinality-at-most-c.md)
has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

For any map $f\colon X\to\mathcal P(\mathbb N)$, write
$A_n=\{x\in X:n\in f(x)\}$. Then
$$
\{(x,y):f(x)=f(y)\}
=\bigcap_{n\in\mathbb N}\bigl((A_n\times A_n)\cup
((X\setminus A_n)\times(X\setminus A_n))\bigr).
$$
Both $A_n$ and its complement are $G_\delta$ sets, so their squares
and the union of those squares are $G_\delta$ as well. The intersection
is therefore $G_\delta$. Since $|X|\leq 2^{\aleph_0}$, choose $f$ to be
injective and this intersection is the diagonal. $\blacksquare$
