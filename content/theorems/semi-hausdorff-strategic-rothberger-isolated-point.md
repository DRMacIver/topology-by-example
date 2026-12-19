---
name: An isolated point from the Rothberger game and semi-Hausdorff separation
kind: implication
hypotheses: [semi-hausdorff, strategically-rothberger, second-category]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.SatE.isolated_of_strategicallyRothberger
---
## Statement

Every [semi-Hausdorff](../properties/semi-hausdorff.md)
[strategically Rothberger](../properties/strategically-rothberger.md)
space of [second category](../properties/second-category.md) has
an [isolated point](../properties/has-isolated-point.md).

## Proof

There is a point $p$ whose regular open neighbourhoods all contain
a [common nonempty open set](second-category-strategic-rothberger-region.md)
$W$. Every other point is omitted by some regular open neighbourhood
of $p$, so $W=\{p\}$. $\blacksquare$
