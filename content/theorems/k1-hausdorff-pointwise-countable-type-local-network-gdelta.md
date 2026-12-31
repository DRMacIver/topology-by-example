---
name: 'Local countable networks give $G_\delta$ points at pointwise countable type under $k_1$-Hausdorffness'
kind: implication
hypotheses: [k1-hausdorff, pointwise-countable-type, locally-countable-network]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.AlphaNetwork.points
lean_proof: "@TopologyByExample.AlphaNetwork.points X t h1 h2 (.inr (.inr h3))"
---
## Statement

A [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
that [locally has a countable network](../properties/locally-countable-network.md)
has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

The network condition passes to each compact subspace, giving a
[countable network there](locally-countable-network-lindelof-implies-countable-network.md)
and thus [hereditary Lindelöfness](countable-network-implies-hereditarily-lindelof.md).
As in the [proof for a $\sigma$-locally finite network](k1-hausdorff-pointwise-countable-type-sigma-network-gdelta.md),
the compact subspaces are therefore first countable and the
[compact subspace test](pointwise-countable-type-compact-first-countable-points.md)
gives the claim. $\blacksquare$
