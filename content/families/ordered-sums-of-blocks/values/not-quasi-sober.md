---
property: quasi-sober
value: false
when: [not-reverse-well-ordered]
status: lean
lean: TopologyByExample.WordSum.not_quasiSober
---
There is a strictly increasing sequence $x_0<x_1<\cdots$ in $X$: in a block without a greatest
element if there is one, and otherwise by choosing one point in each of an increasing sequence of
blocks given by $N$ or $Z$. Let $C$ be the set of points below some $x_n$. It is downward closed,
hence closed, and it is irreducible because the open sets are linearly ordered by inclusion. It has
no greatest element. The closure of a point $m$ is $\{x:x\le m\}$, which has the greatest element
$m$. So $C$ is not the closure of a point. $\blacksquare$
