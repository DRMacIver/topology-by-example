---
name: Chains with unbounded functions
kind: general
concerns:
  properties: [pseudocompact]
status: lean
lean: TopologyByExample.JonesChain.not_pseudocompactSpace
---
## Statement

Let $f\colon Z\to\mathbb R$ be a continuous function that is not bounded above and is zero at all points of the thick family. Then the [chain](../glossary/chain-along-thick-family.md) $C_A(Z)$ is not [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $g(\kappa_0(z))=f(z)$ for $z\in Z$, and let $g$ be zero at all other points of $C_A(Z)$. The glued points of $Z_0$ are images of points of the thick family, and $f$ is zero there. So $g\circ\kappa_n$ is zero for all $n\ne0$. Hence $g$ is continuous. It is not bounded. $\blacksquare$
