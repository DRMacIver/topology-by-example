---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces that are countably metacompact T₀ Δ-spaces are paracompact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, almost-lindelof, t0, countably-metacompact, delta-set-space]
conclusion: paracompact
status: lean
lean: TopologyByExample.WSpace.para_of_almost
lean_proof: >-
  @TopologyByExample.WSpace.para_of_almost X t h1 h2
  (@TopologyByExample.WSpace.closed_delta_points X t h4 h5 h6) h3
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md), is
[countably metacompact](../properties/countably-metacompact.md) and is a
[$\Delta$-space](../properties/delta-set-space.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

Every point closure is [countably compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md),
hence [compact](countably-compact-delta-set-space-imply-compact.md) by the hereditary $\Delta$ property.
By compactness and Zorn's lemma it contains a minimal nonempty closed set,
which is a singleton by $T_0$.
Apply the [paracompactness criterion](w-space-collectionwise-hausdorff-paracompact-test.md). $\blacksquare$
