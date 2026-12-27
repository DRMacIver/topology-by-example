---
name: σ-relative compactness gives productive Lindelöfness
kind: implication
hypotheses: [sigma-relatively-compact]
conclusion: productively-lindelof
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.productive
---
## Statement

Every [σ-relatively compact](../properties/sigma-relatively-compact.md) space is [productively Lindelöf](../properties/productively-lindelof.md).

## Proof

Let $X$ be σ-relatively compact and $Y$ Lindelöf. It suffices to
give a cluster point for every proper countably complete filter on
$X\times Y$. Indeed, from any open cover with no countable subcover,
the complements of the countable subunions would generate such a
filter without a cluster point.

[Refine the filter along the projection to $X$](sigma-relatively-compact-refine-map.md).
Its projection on $Y$ is still proper and countably complete, so has
a cluster point $y$ by Lindelöfness. Otherwise each point would have
a neighbourhood whose complement belonged to the projection, and
a countable subcover would contradict properness.
Extend the refinement to an ultrafilter by adjoining the inverse images
of all neighbourhoods of $y$ and then taking an ultrafilter extension.
The projection on $X$ converges by the choice of refinement, while
the projection on $Y$ converges to $y$. Thus the ultrafilter converges,
giving a cluster point of the original filter. $\blacksquare$
