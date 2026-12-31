---
name: 'First countability from $\alpha_4$ and weak first countability in countably paracompact Fréchet–Urysohn van Douwen D-spaces whose compact subsets are countable'
kind: implication
hypotheses: [weakly-first-countable, countably-paracompact, alpha-4, van-douwen-d-space, compact-sets-countable, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.weak_cluster_d
lean_proof: >-
  (@TopologyByExample.Alpha.weak_cluster_d X t h1 h2 h3 h4 h5).2 h6
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[countably paracompact](../properties/countably-paracompact.md) and has
[$\alpha_4$](../properties/alpha-4.md). Suppose also that $X$ is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
Assume [all compact subsets are countable](../properties/compact-sets-countable.md).
If $X$ is also [Fréchet–Urysohn](../properties/frechet-urysohn.md), then
$X$ is [first countable](../properties/first-countable.md).

## Proof

A closed subspace is a D-space. Extend a neighbourhood assignment
by ambient open representatives on the subspace and its open
complement elsewhere, and restrict the resulting closed discrete set.
For a countably compact closed subspace each open cover gives an
assignment whose closed discrete set is finite, giving compactness.
Thus every closed countably compact subset is countable.
Apply the [countable compactness test](weak-base-countably-paracompact-alpha-4-test.md). $\blacksquare$
