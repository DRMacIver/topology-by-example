---
name: 'Strict Fréchet selection from countable fan tightness on weakly first countable σ-discrete hereditarily collectionwise normal spaces'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-collectionwise-normal, sigma-discrete, countable-fan-tightness]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.RadialMore.Weak.of_collectionwise_layers
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_collectionwise_layers X t h1 h2 h3).1 h4
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
and [σ-discrete](../properties/sigma-discrete.md). If
$X$ has [countable fan tightness](../properties/countable-fan-tightness.md),
then $X$ is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Each closed separable subspace $C$ is hereditarily collectionwise normal
and satisfies the countable chain condition by separability. It therefore
has [countable spread](ccc-hereditarily-collectionwise-normal-implies-countable-spread.md).
Intersect the countably many discrete layers of $X$ with $C$.
Each intersection is countable, so $C$ is countable.
Thus the [closed separable test for weak bases](weak-base-closed-separable-selection.md)
gives strict Fréchet–Urysohn selection. $\blacksquare$
