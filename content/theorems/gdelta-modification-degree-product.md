---
name: Products with a nonempty factor of countable $L_\delta$
kind: general
concerns: {operators: [gdelta-modification], properties: [lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.Cardinals.gdeltaLindelofDegree_prod_of_lindelof
---
## Statement

If $X$ is nonempty and has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md),
then $L_\delta(X\times Y)=L_\delta(Y)$.

## Proof

We have [$(X\times Y)_\delta\cong X_\delta\times Y_\delta$](gdelta-modification-product.md).
The first factor is Lindelöf and the second is a
[P-space](gdelta-modification-p-space.md), so the
[product bound](p-space-product-lindelof-degree.md) gives
$L_\delta(X\times Y)\leq L_\delta(Y)$. Projection onto $Y_\delta$
is a continuous surjection, giving the reverse inequality by
pulling back open covers. $\blacksquare$
