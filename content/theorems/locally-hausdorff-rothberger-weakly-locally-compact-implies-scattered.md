---
name: Scatteredness of locally Hausdorff Rothberger spaces with compact neighbourhoods
kind: implication
hypotheses:
- locally-hausdorff
- rothberger
- weakly-locally-compact
conclusion: scattered
status: lean
lean: TopologyByExample.CoverGames.scattered_of_locallyHausdorff
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[locally Hausdorff](../properties/locally-hausdorff.md)
[Rothberger](../properties/rothberger.md) space is
[scattered](../properties/scattered.md).

## Proof

For a nonempty subset $A$, take a compact neighbourhood $K$ of one of
its points. The set $A\cap\operatorname{int}K$ has an isolated point by
the [compact subset theorem](locally-hausdorff-rothberger-compact-subspaces.md). This point is isolated in $A$ as well.
$\blacksquare$
