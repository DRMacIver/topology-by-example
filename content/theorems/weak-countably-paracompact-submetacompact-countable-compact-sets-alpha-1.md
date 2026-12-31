---
name: '$\alpha_1$ from $\alpha_4$ and weak first countability in countably paracompact submetacompact spaces whose compact subsets are countable'
kind: implication
hypotheses: [weakly-first-countable, countably-paracompact, alpha-4, submetacompact, compact-sets-countable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.weak_cluster_submeta
lean_proof: >-
  (@TopologyByExample.Alpha.weak_cluster_submeta X t h1 h2 h3 h4 h5).1
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[countably paracompact](../properties/countably-paracompact.md) and has
[$\alpha_4$](../properties/alpha-4.md). Suppose also that $X$ is
[submetacompact](../properties/submetacompact.md).
Assume [all compact subsets are countable](../properties/compact-sets-countable.md).
Then $X$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

A closed subspace is submetacompact. Extend its open cover with
the open complement and restrict the sequence of open refinements.
Each closed countably compact subspace is therefore
[compact](countably-compact-submetacompact-implies-compact.md).
Thus every closed countably compact subset is countable.
Apply the [countable compactness test](weak-base-countably-paracompact-alpha-4-test.md). $\blacksquare$
