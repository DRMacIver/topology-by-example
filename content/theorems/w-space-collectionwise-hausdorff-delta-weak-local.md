---
name: 'Weakly locally compact collectionwise Hausdorff W-spaces that are countably metacompact T₀ Δ-spaces are locally relatively compact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, weakly-locally-compact, t0, countably-metacompact, delta-set-space]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.WSpace.relative_of_weak
lean_proof: >-
  @TopologyByExample.WSpace.relative_of_weak X t h1 h2
  (@TopologyByExample.WSpace.closed_delta_points X t h4 h5 h6) h3
---
## Statement

Let $X$ be a [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md), is
[countably metacompact](../properties/countably-metacompact.md) and is a
[$\Delta$-space](../properties/delta-set-space.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point closure is [countably compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md),
hence [compact](countably-compact-delta-set-space-imply-compact.md) by the hereditary $\Delta$ property.
By compactness and Zorn's lemma it contains a minimal nonempty closed set,
which is a singleton by $T_0$.
Apply the [compact neighbourhood criterion](w-space-collectionwise-hausdorff-weak-local-test.md). $\blacksquare$
