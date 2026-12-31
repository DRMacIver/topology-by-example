---
name: 'Semimetrizability of symmetrizable $k_1$-Hausdorff spaces of pointwise countable type'
kind: implication
hypotheses: [symmetrizable, k1-hausdorff, pointwise-countable-type]
conclusion: semimetrizable
status: lean
lean: TopologyByExample.Develop.semi_of_type
---
## Statement

Suppose $X$ is [symmetrizable](../properties/symmetrizable.md),
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) and of
[pointwise countable type](../properties/pointwise-countable-type.md).
Then $X$ is [semimetrizable](../properties/semimetrizable.md).

## Proof

Each compact subspace $K$ is Hausdorff and
[closed](k1-hausdorff-implies-kc-space.md), hence
[hereditarily Lindelöf](symmetrizable-closed-compact-lindelof.md).
It follows that $K$ has
[$G_\delta$ points](hereditarily-lindelof-locally-hausdorff-implies-gdelta-points.md)
and is [first countable](countably-compact-regular-gdelta-points-implies-first-countable.md).

Symmetrizability makes $X$
[weakly first countable](symmetrizable-implies-weakly-first-countable.md),
so it is [sequential](weakly-first-countable-implies-sequential.md),
hence a [$k_2$-space](sequential-implies-k2-space.md) and a
[$k_1$-space](k2-space-implies-k1-space.md).
The [compact subspace test](pointwise-countable-type-compact-frechet-test.md)
therefore gives the Fréchet–Urysohn property on $X$.

An infinite set converging to a point is compact together with that
point. If it converged to two distinct points, adjoining both would
give a compact subspace in which these two points could not be
separated, contrary to the $k_1$-Hausdorff hypothesis. The
[symmetric ball test](symmetric-balls-finite-limits.md) finishes the proof. $\blacksquare$
