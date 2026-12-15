---
name: A space that is a P-space and totally path disconnected is $k_2$-Hausdorff
kind: implication
hypotheses:
- p-space
- totally-path-disconnected
conclusion: k2-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T133
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T133 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is a P-space](../properties/p-space.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is $k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

$X$ [is T₁](totally-path-disconnected-implies-t1.md), [is anticompact](p-space-t1-implies-anticompact.md), and [is KC](anticompact-t1-implies-kc-space.md). It follows that $X$ [is weak Hausdorff](kc-space-implies-weak-hausdorff.md).

Thus $X$ [is $k_2$-Hausdorff](weak-hausdorff-implies-k2-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not $k_2$-Hausdorff and is a P-space.
* [The two-limit row fan](../spaces/multi-fan/index.md) is not $k_2$-Hausdorff and is totally path disconnected.
* [The empty space](../spaces/empty-space/index.md) is a P-space and is totally path disconnected.
