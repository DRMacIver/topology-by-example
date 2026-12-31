---
name: '$\alpha_1$ from $\alpha_4$ and weak first countability in countably paracompact $\Delta$-spaces whose compact subsets are countable'
kind: implication
hypotheses: [weakly-first-countable, countably-paracompact, alpha-4, delta-set-space, compact-sets-countable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.weak_cluster_delta
lean_proof: >-
  (@TopologyByExample.Alpha.weak_cluster_delta X t h1 h2 h3 h4 h5).1
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[countably paracompact](../properties/countably-paracompact.md) and has
[$\alpha_4$](../properties/alpha-4.md). Suppose also that $X$ is a
[$\Delta$-space](../properties/delta-set-space.md).
Assume [all compact subsets are countable](../properties/compact-sets-countable.md).
Then $X$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Decreasing sequences of subsets with empty intersection in a subspace
can be expanded in $X$ and the open expansions restricted to the
subspace. Thus every countably compact subspace is a $\Delta$-space
and hence [compact](countably-compact-delta-set-space-imply-compact.md).
Thus every closed countably compact subset is countable.
Apply the [countable compactness test](weak-base-countably-paracompact-alpha-4-test.md). $\blacksquare$
