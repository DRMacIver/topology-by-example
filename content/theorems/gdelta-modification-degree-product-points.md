---
name: The product formula for $L_\delta$ with a factor having $G_\delta$ points
kind: general
concerns: {operators: [gdelta-modification], properties: [gdelta-points]}
status: lean
lean: TopologyByExample.Cardinals.gdeltaLindelofDegree_prod_of_gdeltaPoints
---
## Statement

For nonempty $X$ and $Y$, if $X$ has [$G_\delta$ points](../properties/gdelta-points.md), then
$L_\delta(X\times Y)=\max\{L_\delta(X),L_\delta(Y)\}$.

## Proof

The [modified product](gdelta-modification-product.md) is the
product of $X_\delta$ and $Y_\delta$. Since $X_\delta$ is
[discrete](gdelta-modification-discrete.md), this is the disjoint
sum of $|X|$ copies of $Y_\delta$. Thin any open cover separately
on each copy, retaining at most $L_\delta(Y)$ sets per copy.
This gives the upper bound since
[$|X|\leq L_\delta(X)$](gdelta-modification-degree-points.md).
The two projections give the lower bounds by pulling back covers. $\blacksquare$
