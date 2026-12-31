---
name: 'Countably paracompact collectionwise Hausdorff W-spaces that are T₀ Δ-spaces are pseudonormal'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, countably-paracompact, t0, delta-set-space]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.WSpace.pseudo_of_cp
lean_proof: >-
  @TopologyByExample.WSpace.pseudo_of_cp X t h1 h2
  (@TopologyByExample.WSpace.closed_delta_points X t h4 inferInstance h5) h3
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md) and is a
[$\Delta$-space](../properties/delta-set-space.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

Countable paracompactness gives
[countable metacompactness](countably-paracompact-implies-countably-metacompact.md).
Every point closure is [countably compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md),
hence [compact](countably-compact-delta-set-space-imply-compact.md) by the hereditary $\Delta$ property.
By compactness and Zorn's lemma it contains a minimal nonempty closed set,
which is a singleton by $T_0$.
Apply the [pseudonormality criterion](w-space-collectionwise-hausdorff-pseudonormal-test.md). $\blacksquare$
