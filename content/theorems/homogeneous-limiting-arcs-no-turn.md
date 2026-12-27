---
name: Successive limiting arcs meet only at their common endpoint
kind: general
concerns:
  properties: [contractible, t2, second-countable, baire, homogeneous]
  spaces: [circle]
status: lean
lean: TopologyByExample.ContinuumArcs.no_turn
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md)
[contractible](../properties/contractible.md) second-countable
Hausdorff [Baire space](../properties/baire.md) without a
[circle](../spaces/circle/index.md). Write $D(x)$ for the
[limiting set](contractible-limiting-arcs.md) of the arcs $[x,y]$ as
$y$ approaches $x$.
If $z\in D(x)$ and $y\in D(z)$, then $[x,z]\cap[z,y]=\{z\}$.

## Proof

Suppose $t\ne z$ belongs to the intersection. Choose $s$ strictly between
$t$ and $z$. Then $s$ lies on both arcs and is strictly between $z$ and $y$.
By [persistence along an arc](no-circle-detour-direction.md), both $z$ and
$y$ belong to $D(s)$. But $D(s)$ lies on
[a single arc starting at $s$](homogeneous-limiting-arcs.md).
The subarc joining $z$ to $y$ inside that arc cannot contain its initial
point $s$, contradicting [uniqueness](no-circle-unique-arcs.md).
$\blacksquare$
