---
name: '$\alpha_1$ from $\alpha_4$ and weak first countability in countably paracompact weakly $\sigma$-discrete $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, countably-paracompact, alpha-4, weakly-sigma-discrete, t-half]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.weak_cluster_layers
lean_proof: >-
  (@TopologyByExample.Alpha.weak_cluster_layers X t h1 h2 h3 h4 h5).1
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[countably paracompact](../properties/countably-paracompact.md) and has
[$\alpha_4$](../properties/alpha-4.md). Suppose also that $X$ is
[weakly σ-discrete](../properties/weakly-sigma-discrete.md)
and [$T_{1/2}$](../properties/t-half.md).
Then $X$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Each closed countably compact subset contains only
[countably many nonisolated points of $X$](weak-base-weakly-sigma-discrete-countably-compact-traces.md).
Apply the [countable compactness test](weak-base-countably-paracompact-alpha-4-test.md). $\blacksquare$
