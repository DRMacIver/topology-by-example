---
name: 'Hereditarily Lindelöf $k_1$-Hausdorff spaces of pointwise countable type have $G_\delta$ points'
kind: implication
hypotheses: [k1-hausdorff, pointwise-countable-type, hereditarily-lindelof]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.AlphaNetwork.points
lean_proof: "@TopologyByExample.AlphaNetwork.points X t h1 h2 (.inl h3)"
---
## Statement

A [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Each compact subspace is Hausdorff and hereditarily Lindelöf, so it has
[$G_\delta$ points](t2-hereditarily-lindelof-implies-gdelta-points.md)
and is [first countable](pointwise-countable-type-gdelta-points-first-countable.md).
The entire compact subspace witnesses its own pointwise countable type.
Since the ambient space is [KC](k1-hausdorff-implies-kc-space.md)
and thus $T_1$, the [compact subspace test](pointwise-countable-type-compact-first-countable-points.md)
applies. $\blacksquare$
