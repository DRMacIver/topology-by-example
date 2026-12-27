---
name: Convergence to every point of a space of countable π-weight
kind: general
concerns: {properties: [countable-pi-weight, hyperconnected, locally-path-connected]}
status: lean
lean: TopologyByExample.CommonLimit.exists_curve_iff_countablePiWeight
---
## Statement

Let $X$ be nonempty and have
[countable $\pi$-weight](../properties/countable-pi-weight.md).
There exists a continuous curve $g:\mathbb R\to X$ converging
to every point of $X$ as its argument tends to $+\infty$ if
and only if $X$ is [hyperconnected](../properties/hyperconnected.md)
and [locally path connected](../properties/locally-path-connected.md).

## Proof

*From the curve.* Every nonempty open set contains a tail of the
curve, so any two such sets meet. Each nonempty open set is
[contractible](common-limit-neighbourhood-contraction.md) and
hence path connected. This gives local path connectedness.

*Constructing the curve.* Enumerate a countable $\pi$-base
$B_0,B_1,\ldots$, repeating members if necessary. Put
$U_n=B_0\cap\cdots\cap B_n$. These are nonempty open sets by
hyperconnectedness. Within each $U_n$ any two nonempty relatively
open sets are open in $X$ and intersect. Thus $U_n$ is connected.
It is also locally path connected since it is open, so its path
components are open and there can be only one.

Choose $p_n\in U_n$ and join $p_n$ to $p_{n+1}$ by a path
in $U_n$. [Concatenate these paths](path-sequence-limit.md)
on successive unit intervals. Every nonempty open set contains
some $B_n$ and hence every $U_m$ for $m\geq n$. It therefore
contains a tail of the curve. $\blacksquare$
