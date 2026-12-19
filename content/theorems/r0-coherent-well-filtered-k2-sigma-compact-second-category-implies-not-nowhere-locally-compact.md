---
name: A compact set with interior in a coherent well-filtered compactly generated R₀ space
kind: implication
hypotheses: [r0, coherent, well-filtered, k2-space, sigma-compact, second-category]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.not_nowhere_of_r0_coherent_wellFiltered_compactlyGenerated_sigmaCompact
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) [$k_2$-space](../properties/k2-space.md).
If $X$ is [σ-compact](../properties/sigma-compact.md) and of
[second category](../properties/second-category.md), then $X$ cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Take a countable cover by compact sets. Their saturations remain compact
and are [closed by the compact Hausdorff test](r0-coherent-well-filtered-k2-weakly-locally-compact-implies-locally-relatively-compact.md).
If all had empty interior, $X$ would be a countable union of nowhere
dense sets. $\blacksquare$
