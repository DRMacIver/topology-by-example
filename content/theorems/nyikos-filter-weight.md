---
name: Bounding the weight of a space of filters
kind: general
status: lean
lean: TopologyByExample.Nyikos.Point.weight_le
---
## Statement

Let $Y$ be a subspace of the [space of filters $P(X)$](nyikos-filters.md).
Suppose a family $(A_i)_{i\in I}$ of subsets of $X$ satisfies the following
condition. For every $p\in Y$ and $U\in p$ there is $i\in I$ with
$A_i\in p$ and $A_i\subseteq U$. Then the [weight](nyikos-weight.md)
of $Y$ is at most $|I|$.

## Proof

The open sets $O(A_i)\cap Y$ form a base. Indeed, if
$p\in O(U)\cap Y$, take $i$ as in the hypothesis. Any filter
containing $A_i$ contains $U$, so
$p\in O(A_i)\cap Y\subseteq O(U)\cap Y$. $\blacksquare$
