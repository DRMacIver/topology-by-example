---
name: The product of rays has no proper map to a normal paracompact Haver $C$-space
kind: general
concerns:
  properties: [normal, paracompact, compact]
status: lean
lean: TopologyByExample.Gate.not_proper_to_propertyC
---
## Statement

Let $P=[0,\infty)^{\mathbb N}$ with the product topology. There is no
proper map $f:P\to Y$ to a normal paracompact space $Y$ with
[Haver's property $C$](haver-compatible-indices.md). A *proper map*
is a continuous closed map with compact fibres.

## Proof

For each $i$ the sets
$$
E_{ij}=\{x\in P:x_i<j\},\qquad j\in\mathbb N,
$$
form an increasing open cover of $P$. Given such an $f$, choose
[compatible indices on its fibres](haver-proper-indices.md).
This gives continuous functions $v_i:Y\to[0,1]$ taking value one
arbitrarily late at each point. Whenever $i<j$ and $v_i,v_j$ are
positive at $y$, the entire fibre over $y$ lies in $E_{ij}$.
The functions $u_i=v_i\circ f$ therefore contradict the
[coordinate obstruction](haver-coordinate-obstruction.md).
$\blacksquare$
