---
name: Stabilisation of decreasing closed sets inside nested open sets at $\aleph_1$
kind: general
concerns:
  properties: [cardinality-aleph-one, coherent, d-space, core-compact]
status: lean
lean: TopologyByExample.SequenceLimits.eventual_stability
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$d$-space](../properties/d-space.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).
Suppose $V_0,V_1,\ldots$ are open with $V_{n+1}\ll V_n$, and
$F_0\supseteq F_1\supseteq\cdots$ are closed. If
$\bigcap_n(V_n\cap F_n)=\varnothing$, then
$V_n\cap F_n\subseteq F_{n+1}$ for all sufficiently large $n$.

## Proof

Otherwise, for each $i$ take $n\ge i$ and
$u_i\in(V_n\cap F_n)\setminus F_{n+1}$. The sequence is eventually
in every $V_j\cap F_j$. No term can be a cluster point, since the
term lies outside a closed set containing a tail.

In the [sequence criterion](aleph-one-way-below-common-point.md)
the common point can be taken to be a cluster point. Indeed, the
directed set constructed there is an intersection of closed cluster
sets. Its supremum lies in its closure by the $d$-space property,
hence belongs to each of these cluster sets. A cluster point of a
subsequence is a cluster point of the original sequence. Thus the
common point of the $V_j$ also lies in every $F_j$, a contradiction. $\blacksquare$
