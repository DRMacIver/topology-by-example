---
name: Approximating compact fibres by earlier fibres
kind: general
concerns: {properties: [compact, countable-k-network, countable]}
status: lean
lean: TopologyByExample.CountableKNetwork.earlier_fibres
---
## Statement

Let $Y$ have a [countable k-network](../properties/countable-k-network.md).
Let $p:Y\to X$ be any function with [compact](../properties/compact.md)
fibres $K_x=p^{-1}(\{x\})$, and linearly order $X$.

For all but countably many $x\in p(Y)$ there is a sequence $x_n\in p(Y)$
with $x_n<x$ for every $n$, such that each open set containing $K_x$
contains $K_{x_n}$ for all sufficiently large $n$.

## Proof

Let $\mathcal M$ consist of all finite unions of members of a countable
k-network. For each finite intersection $V$ of members of $\mathcal M$,
set aside the least element of
$$
\{x\in p(Y):K_x\subseteq V\}
$$
if it has one. This sets aside only countably many points.

Take $x\in p(Y)$ outside this countable set. Every open set containing
$K_x$ contains a member of $\mathcal M$ covering $K_x$, by compactness
and the k-network property. In particular such a member exists, by
taking $Y$ as the open set. List all members covering $K_x$ as
$V_0,V_1,\ldots$, with repetitions if necessary.

For each $n$, the intersection $V_0\cap\cdots\cap V_n$ contains $K_x$.
Since $x$ was not set aside, this intersection contains $K_{x_n}$ for
some $x_n\in p(Y)$ strictly below $x$. Every open set containing $K_x$
contains some $V_i$, hence contains $K_{x_n}$ for every $n\ge i$.
$\blacksquare$
