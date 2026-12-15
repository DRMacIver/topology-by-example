---
name: A space that is anticompact and has $G_\delta$ points is $k_1$-Hausdorff
kind: implication
hypotheses:
- anticompact
- gdelta-points
conclusion: k1-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T604
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T604 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [has $G_\delta$ points](../properties/gdelta-points.md), then $X$ [is $k_1$-Hausdorff](../properties/k1-hausdorff.md).

## Proof

$X$ [is T₁](gdelta-points-implies-t1.md) and [has a KC square](anticompact-t1-implies-kc-square.md). Thus $X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is anticompact and has $G_\delta$ points.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is anticompact and is not $k_1$-Hausdorff.
* [The two-limit row fan](../spaces/multi-fan/index.md) has $G_\delta$ points and is not $k_1$-Hausdorff.
