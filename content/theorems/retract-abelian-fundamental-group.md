---
name: Abelian fundamental groups pass to retracts
kind: general
concerns:
  properties: [abelian-fundamental-group]
status: lean
lean: TopologyByExample.abelianFundamentalGroupSpace_of_retract
---
## Statement

Let $i\colon X\to Y$ and $r\colon Y\to X$ be continuous maps with
$r\circ i=\mathrm{id}_X$. If $Y$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md), then so does $X$.

## Proof

Fix $x\in X$. The maps on $\pi_1$ induced by $i$ and $r$ at $x$ and $i(x)$
compose to the identity, so the map induced by $i$ is injective.
The fundamental group of $X$ therefore embeds in an abelian group and is
abelian. $\blacksquare$
