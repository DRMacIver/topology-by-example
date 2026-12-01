---
name: Nested subcontinua force paths to be constant
kind: general
status: lean
lean: TopologyByExample.HasNestedSubcontinua.totallyPathDisconnectedSpace
concerns:
  properties: [totally-path-disconnected, t2]
---
## Statement

Let $X$ be Hausdorff. If any two intersecting compact connected subsets of
$X$ are nested, every path in $X$ is constant.

## Proof

The image $R$ of a path is compact and connected. The path, regarded as a
map onto $R$, is a continuous surjection from a compact space to a
Hausdorff space, hence a quotient map. Quotients of locally connected
spaces are locally connected, so $R$ is locally connected. Its subcontinua
inherit the nesting property from $X$. By the
[degeneracy theorem for locally connected continua with nested subcontinua](locally-connected-nested-subcontinua-degenerate.md),
$R$ has at most one point. $\blacksquare$
