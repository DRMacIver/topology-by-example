---
name: 'Adding a point below the nonisolated points of a Hausdorff space gives a coherent space'
kind: general
concerns:
  properties: [coherent, t2]
status: lean
lean: TopologyByExample.UnderSet.coherent
---
## Statement

Suppose $D$ contains every nonisolated point of a [Hausdorff](../properties/t2.md)
space $X$. [Add a point](weak-base-adjoining-lower-point.md) $p$ whose open
neighbourhoods have the form $\{p\}\cup U$ for $U$ open in $X$ and
containing $D$. The new space is [coherent](../properties/coherent.md).

## Proof

A saturated set containing $p$ contains $D$. Its complement consists of
isolated points, so the set is closed. Its intersection with a compact
set is therefore compact. Two compact saturated sets both omitting
$p$ are compact in $X$, where their intersection is compact by the
Hausdorff assumption. $\blacksquare$
