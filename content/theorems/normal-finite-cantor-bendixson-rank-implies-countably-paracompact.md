---
name: Normal spaces of finite Cantor–Bendixson rank are countably paracompact
kind: implication
hypotheses: [normal, finite-cantor-bendixson-rank]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.countablyParacompact_of_normal_finiteRank
---
## Statement

Every [normal](../properties/normal.md) space $X$ of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $F_n$ be decreasing closed sets with empty intersection.
By [Ishikawa's criterion](countably-paracompact-closed-sequence-criterion.md)
it suffices to find open sets $G_n\supseteq F_n$ whose closures have
empty intersection.

Write $D_k=X^{(k)}$. Each $D_k$ is closed since the isolated points of
a space form an open set. Initially take every $G_n=X$. The intersection
of their closures misses $D_m$ for some $m$, since $D_m$ is empty.
We work downwards to $D_0=X$.

Suppose the intersection misses $D_{k+1}$. Then
$$
B=D_k\cap\bigcap_n\overline{G_n}
$$
is closed and consists of isolated points of $D_k$. Every subset of
$B$ is therefore closed in $X$. By normality choose open $W_n\supseteq F_n$
with closure disjoint from $B\setminus F_n$. Replace $G_n$ by
$G_n\cap W_n$. Any common point of the new closures in $D_k$ would lie
in $B$, hence in every $F_n$, which is impossible. This completes the
induction. $\blacksquare$
