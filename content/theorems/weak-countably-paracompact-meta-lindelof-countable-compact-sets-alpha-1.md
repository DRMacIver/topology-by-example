---
name: '$\alpha_1$ from $\alpha_4$ and weak first countability in countably paracompact meta-Lindelöf spaces whose compact subsets are countable'
kind: implication
hypotheses: [weakly-first-countable, countably-paracompact, alpha-4, meta-lindelof, compact-sets-countable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.weak_cluster_meta
lean_proof: >-
  (@TopologyByExample.Alpha.weak_cluster_meta X t h1 h2 h3 h4 h5).1
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[countably paracompact](../properties/countably-paracompact.md) and has
[$\alpha_4$](../properties/alpha-4.md). Suppose also that $X$ is
[meta-Lindelöf](../properties/meta-lindelof.md).
Assume [all compact subsets are countable](../properties/compact-sets-countable.md).
Then $X$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The meta-Lindelöf property passes to closed subspaces by extending an
open cover with the open complement and restricting a point-countable
refinement. Each closed countably compact subspace is therefore
[compact](countably-compact-meta-lindelof-implies-compact.md).
Thus every closed countably compact subset is countable.
Apply the [countable compactness test](weak-base-countably-paracompact-alpha-4-test.md). $\blacksquare$
