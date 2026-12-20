---
name: Homogeneous strongly locally homogeneous R₀ spaces failing R₁ are extremally disconnected
kind: implication
hypotheses: [homogeneous, strongly-locally-homogeneous, r0, ~r1]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.StrongLocalComponents.extremallyDisconnected
---
## Statement

A [homogeneous](../properties/homogeneous.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[R₀](../properties/r0.md) space failing [R₁](../properties/r1.md) is
[extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Let $U$ be open and $x\in\overline U$. The component $C$ of $x$ is
[open and hyperconnected](slh-homogeneous-hyperconnected-components.md).
Since $C$ is open, $C\cap U$ is nonempty. Since $C$ is hyperconnected,
$C\cap U$ is dense in $C$. Thus $C\subseteq\overline U$, providing an
open neighbourhood of $x$ in $\overline U$. $\blacksquare$
