---
name: '$k_1$-Hausdorff spaces of pointwise countable type locally having a countable network have $G_\delta$ points'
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
[countable network
there](locally-countable-network-lindelof-implies-countable-network.md)
and thus [hereditary
Lindelöfness](countable-network-implies-hereditarily-lindelof.md).
The compact subspaces are Hausdorff, so they have
[$G_\delta$ points](t2-hereditarily-lindelof-implies-gdelta-points.md)
and are [first countable](pointwise-countable-type-gdelta-points-first-countable.md),
each being its own compact witness at every point.
The ambient space is [KC](k1-hausdorff-implies-kc-space.md), hence $T_1$.
Apply the [compact subspace
test](pointwise-countable-type-compact-first-countable-points.md).
$\blacksquare$
