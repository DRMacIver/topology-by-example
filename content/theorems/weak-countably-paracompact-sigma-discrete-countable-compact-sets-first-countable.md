---
name: 'First countability from $\alpha_4$ and weak first countability in countably paracompact Fréchet–Urysohn $\sigma$-discrete spaces whose compact subsets are countable'
kind: implication
hypotheses: [weakly-first-countable, countably-paracompact, alpha-4, sigma-discrete, compact-sets-countable, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.weak_cluster_sigma
lean_proof: >-
  (@TopologyByExample.Alpha.weak_cluster_sigma X t h1 h2 h3 h4 h5).2 h6
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[countably paracompact](../properties/countably-paracompact.md) and has
[$\alpha_4$](../properties/alpha-4.md). Suppose also that $X$ is
[σ-discrete](../properties/sigma-discrete.md).
Assume [all compact subsets are countable](../properties/compact-sets-countable.md).
If $X$ is also [Fréchet–Urysohn](../properties/frechet-urysohn.md), then
$X$ is [first countable](../properties/first-countable.md).

## Proof

The discrete layers restrict to each subspace. Hence every
countably compact subspace is
[compact](countably-compact-sigma-discrete-imply-compact.md).
Thus every closed countably compact subset is countable.
Apply the [countable compactness test](weak-base-countably-paracompact-alpha-4-test.md). $\blacksquare$
