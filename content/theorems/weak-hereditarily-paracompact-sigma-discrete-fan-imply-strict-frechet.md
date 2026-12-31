---
name: 'Strict Fréchet selection from countable fan tightness on weakly first countable σ-discrete hereditarily paracompact spaces'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-paracompact, sigma-discrete, countable-fan-tightness]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.RadialMore.Weak.of_paracompact_layers
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_paracompact_layers X t h1 h2 h3).1 h4
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
and [σ-discrete](../properties/sigma-discrete.md). If
$X$ has [countable fan tightness](../properties/countable-fan-tightness.md),
then $X$ is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Each closed separable subspace $C$ is hereditarily paracompact,
so it is [hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
In particular each discrete subspace of $C$ is Lindelöf and hence countable.
Intersect the countably many discrete layers of $X$ with $C$.
Each intersection is countable, so $C$ is countable.
Thus the [closed separable test for weak bases](weak-base-closed-separable-selection.md)
gives strict Fréchet–Urysohn selection. $\blacksquare$
