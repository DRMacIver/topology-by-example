---
name: Compact unions of finite selections from nested open sets at $\aleph_1$
kind: general
concerns:
  properties: [cardinality-aleph-one, coherent, d-space, core-compact]
status: lean
lean: TopologyByExample.SequenceLimits.compact_finite_blocks
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$d$-space](../properties/d-space.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).
Suppose $V_0,V_1,\ldots$ are open with $V_{n+1}\ll V_n$ and empty
intersection. If $D_n\subseteq V_n$ is finite for each $n$, then
$B=\bigcup_n D_n$ is compact.

## Proof

The set $B$ is countable. If it were noncompact, it would fail to be
countably compact, giving a sequence in $B$ with no cluster point in
$B$. Such a sequence eventually avoids each finite subset of $B$.
In particular, it is eventually in $V_n$ for every $n$, since
$B\setminus V_n$ is contained in the finite union of the $D_j$ with
$j<n$. The [sequence criterion](aleph-one-way-below-common-point.md)
would give a point of $\bigcap_n V_n$. $\blacksquare$
