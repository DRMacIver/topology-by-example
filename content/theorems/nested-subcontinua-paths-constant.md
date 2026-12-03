---
name: Nested subcontinua force paths to be constant
kind: general
status: lean
lean: TopologyByExample.HasNestedSubcontinua.totallyPathDisconnectedSpace
concerns:
  properties: [totally-path-disconnected, t2]
---
## Statement

Let $X$ be a Hausdorff space in which any two intersecting compact connected subsets are nested (one is contained in the other). Then $X$ is [totally path disconnected](../properties/totally-path-disconnected.md): every path in $X$ is constant.

## Proof

Let $\gamma : I \to X$ be a path, and let $R = \gamma(I)$ be its image with the subspace topology. As the continuous image of $I$, the space $R$ is compact and connected. Regarded as a map $I \to R$, $\gamma$ is a continuous surjection from a compact space to a Hausdorff space, hence a closed surjection and therefore a quotient map. Since $I$ is locally connected and quotients of locally connected spaces are locally connected, $R$ is locally connected.

Any two intersecting compact connected subsets of $R$ are compact connected subsets of $X$, so they are nested. By the [degeneracy theorem for locally connected continua with nested subcontinua](locally-connected-nested-subcontinua-degenerate.md), $R$ has at most one point. Thus $\gamma$ is constant. $\blacksquare$
