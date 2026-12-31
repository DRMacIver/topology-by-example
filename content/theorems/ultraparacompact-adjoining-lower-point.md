---
name: 'Adding a point below the nonisolated points gives an ultraparacompact space'
kind: general
concerns:
  properties: [ultraparacompact]
status: lean
lean: TopologyByExample.UnderSet.ultra
---
## Statement

Suppose $D\subseteq X$ contains every nonisolated point of $X$.
[Add a point](weak-base-adjoining-lower-point.md) $p$ whose open
neighbourhoods have the form $\{p\}\cup U$ for $U$ open in $X$ and
containing $D$. The new space is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

From an open cover choose a member containing $p$. Every point outside
this member lies outside $D$, so its singleton is open. Together these
singletons and the chosen member give a disjoint open refinement.
$\blacksquare$
