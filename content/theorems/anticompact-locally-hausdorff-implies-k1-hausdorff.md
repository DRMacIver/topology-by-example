---
name: A space that is anticompact and locally Hausdorff is $k_1$-Hausdorff
kind: implication
hypotheses:
- anticompact
- locally-hausdorff
conclusion: k1-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T425
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T425 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is locally Hausdorff](../properties/locally-hausdorff.md), then $X$ [is $k_1$-Hausdorff](../properties/k1-hausdorff.md).

## Proof

$X$ [is T₁](locally-hausdorff-implies-t1.md) and [has a KC square](anticompact-t1-implies-kc-square.md). Thus $X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is anticompact and is not $k_1$-Hausdorff.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is locally Hausdorff.
* [The telophase space](../spaces/telophase/index.md) is not $k_1$-Hausdorff and is locally Hausdorff.
