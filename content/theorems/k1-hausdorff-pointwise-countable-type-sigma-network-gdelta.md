---
name: 'A $\sigma$-locally finite network gives $G_\delta$ points in a $k_1$-Hausdorff space of pointwise countable type'
kind: implication
hypotheses: [k1-hausdorff, pointwise-countable-type, sigma-locally-finite-network]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.AlphaNetwork.points
lean_proof: "@TopologyByExample.AlphaNetwork.points X t h1 h2 (.inr (.inl h3))"
---
## Statement

Suppose a [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
It has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Every compact subspace has a
[countable network](countably-compact-sigma-locally-finite-network-implies-countable-network.md)
and is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
It is Hausdorff, hence has
[$G_\delta$ points](t2-hereditarily-lindelof-implies-gdelta-points.md)
and is [first countable](pointwise-countable-type-gdelta-points-first-countable.md),
using itself as the compact witness at every point.
The ambient space is [KC](k1-hausdorff-implies-kc-space.md), hence
$T_1$. Apply the [compact subspace test](pointwise-countable-type-compact-first-countable-points.md).
$\blacksquare$
