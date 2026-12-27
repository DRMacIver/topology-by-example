---
name: Bounding $L_\delta$ by a closed map
kind: general
concerns: {operators: [gdelta-modification], properties: [compact, lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.Cardinals.gdeltaLindelofDegree_le_of_closedMap
---
## Statement

If $f:X\to Y$ is closed and each fibre is
[compact](../properties/compact.md) with a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md), then
$L_\delta(X)\leq L_\delta(Y)$.

## Proof

After modification the [map is closed](gdelta-modification-closed-map.md)
and the [fibres are Lindelöf](gdelta-modification-subspace.md).
Apply the [closed map bound](lindelof-degree-closed-map.md) with
$\kappa=L(Y_\delta)$. $\blacksquare$
