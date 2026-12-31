---
name: 'First countability from $\alpha_4$ and weak first countability in countably paracompact Fréchet–Urysohn spaces with a $G_\delta$ diagonal whose compact subsets are countable'
kind: implication
hypotheses: [weakly-first-countable, countably-paracompact, alpha-4, gdelta-diagonal, compact-sets-countable, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.weak_cluster_diagonal
lean_proof: >-
  (@TopologyByExample.Alpha.weak_cluster_diagonal X t h1 h2 h3 h4 h5).2 h6
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[countably paracompact](../properties/countably-paracompact.md) and has
[$\alpha_4$](../properties/alpha-4.md). Suppose also that $X$ has a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
Assume [all compact subsets are countable](../properties/compact-sets-countable.md).
If $X$ is also [Fréchet–Urysohn](../properties/frechet-urysohn.md), then
$X$ is [first countable](../properties/first-countable.md).

## Proof

Restricting the diagonal to the square of a subspace preserves the
$G_\delta$ property. Each countably compact subspace is consequently
[compact](countably-compact-gdelta-diagonal-implies-compact.md).
Thus every closed countably compact subset is countable.
Apply the [countable compactness test](weak-base-countably-paracompact-alpha-4-test.md). $\blacksquare$
