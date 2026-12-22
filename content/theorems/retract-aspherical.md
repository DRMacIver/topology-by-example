---
name: Asphericity passes to retracts
kind: general
concerns:
  properties: [aspherical]
status: lean
lean: TopologyByExample.asphericalSpace_of_retract
---
## Statement

Let $i\colon X\to Y$ and $r\colon Y\to X$ be continuous maps with
$r\circ i=\mathrm{id}_X$. If $Y$ is [aspherical](../properties/aspherical.md), then so is $X$.

## Proof

Fix $x\in X$ and $n\ge 2$. The maps on $\pi_n$ induced by $i$ and $r$ at $x$ and $i(x)$
compose to the identity, so the map induced by $i$ is injective.
The group $\pi_n(Y,i(x))$ is trivial, so $\pi_n(X,x)$ is trivial
too. $\blacksquare$
