---
name: Torsion-free fundamental groups pass to retracts
kind: general
concerns:
  properties: [torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.torsionFreeFundamentalGroupSpace_of_retract
---
## Statement

Let $i\colon X\to Y$ and $r\colon Y\to X$ be continuous maps with
$r\circ i=\mathrm{id}_X$. If $Y$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md), then so does $X$.

## Proof

Fix $x\in X$. The maps on $\pi_1$ induced by $i$ and $r$ at $x$ and $i(x)$
compose to the identity, so the map induced by $i$ is injective.
The fundamental group of $X$ therefore embeds in a torsion-free group and has no
nontrivial elements of finite order. $\blacksquare$
