---
name: 'Dense saturations in hereditarily connected spaces'
kind: general
concerns:
  properties: [hereditarily-connected]
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.dense_saturation
---
## Statement

In a [hereditarily connected](../properties/hereditarily-connected.md) space,
the intersection $D_x$ of all neighbourhoods of any fixed point $x$ is dense.

## Proof

Let $U$ be nonempty and open. If $x\in U$, then $x\in U\cap D_x$.
Otherwise each open neighbourhood of $x$ contains $U$, since the open
sets form a chain. Then $U\subseteq D_x$. $\blacksquare$
