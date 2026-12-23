---
name: 'Borel-generated ideals as joins of two ideals with dense positive singletons'
kind: general
axioms: [ch]
concerns:
  properties: [second-countable, t1]
status: lean
lean: TopologyByExample.IdealForcing.Representation.atomic_join
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Let $X$ be a second countable $T_1$ space and $I$ a
[Borel-generated $\sigma$-ideal](ch-fibre-ideal-join.md) on $X$
containing every singleton. Then $I$ is the join of two Borel-generated
$\sigma$-ideals $J,K$ such that each $J$-positive Borel set contains
a $J$-positive singleton, and likewise for $K$.

## Proof

Use the [representation on fibres](ch-fibre-ideal-join.md) with
$\pi$ the identity on $X$ and $V_x$ the ideal of sets missing $x$.
Then $H(B)=B$ and $L=I$ by Borel generation. Each resulting factor
has the form $J_S$ consisting of sets with a Borel hull disjoint from
$S$. A Borel set positive for $J_S$ therefore contains some $x\in S$,
and $\{x\}$ is positive for $J_S$. $\blacksquare$
