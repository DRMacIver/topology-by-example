---
name: A space that is anticompact and $k_2$-Hausdorff is $k_1$-Hausdorff
kind: implication
hypotheses:
- anticompact
- k2-hausdorff
conclusion: k1-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T595
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T595 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is $k_2$-Hausdorff](../properties/k2-hausdorff.md), then $X$ [is $k_1$-Hausdorff](../properties/k1-hausdorff.md).

## Proof

$X$ [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md), [is T₁](unique-sequential-limits-implies-t1.md), and [has a KC square](anticompact-t1-implies-kc-square.md). Thus $X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is anticompact and is not $k_1$-Hausdorff.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is $k_2$-Hausdorff.
* [The one-point compactification of the Arens–Fort space](../spaces/opc-arens-fort/index.md) is not $k_1$-Hausdorff and is $k_2$-Hausdorff.
