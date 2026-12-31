---
name: 'Choosing countable sets at infinity from a point-countable cover'
kind: general
concerns:
  properties: [locally-relatively-compact, meta-lindelof, alpha-1, strictly-frechet-urysohn]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.avoid_meta
---
## Statement

Let $X$ be [locally relatively compact](../properties/locally-relatively-compact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md). Write $X^*$ for its
[one-point compactification](../operators/one-point-compactification.md).

For each $n\in\mathbb N$ let $\mathcal S_n$ be a family of countable
subsets of $X^*$. Suppose every neighbourhood of $\infty$ contains
some member of $\mathcal S_n$ for each $n$. Then one can choose
$S_n\in\mathcal S_n$ so that each neighbourhood of $\infty$ contains
all but finitely many of the $S_n$.

## Proof

Refine a cover of $X$ by open sets with compact closure to a
point-countable open cover $\mathcal V$. Each member of the refinement
still has compact closure.

Having chosen $S_i$, list the members of $\mathcal V$ meeting $S_i$.
There are only countably many since $S_i$ is countable and each point
belongs to countably many members. At stage $n$, choose
$S_n\in\mathcal S_n$ disjoint from the closures in $X$ of the first
$n$ members of each earlier list, using the whole list if shorter.
This is possible since the union of those closures is closed and
compact in $X$, so its complement in $X^*$ is a neighbourhood of
$\infty$.

Now each $V\in\mathcal V$ meets only finitely many $S_n$. As soon
as it meets one it appears on a list, so eventually all choices
avoid it. Each compact subset of $X$ is covered by finitely many
such $V$, and hence is also eventually avoided. $\blacksquare$
