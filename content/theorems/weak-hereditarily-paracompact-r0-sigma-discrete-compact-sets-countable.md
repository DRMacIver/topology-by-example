---
name: 'Countable compact subsets in weakly first countable hereditarily paracompact $R_0$ σ-discrete spaces'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-paracompact, r0, sigma-discrete]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_of_para_layers
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[hereditarily paracompact](../properties/hereditarily-paracompact.md),
[$R_0$](../properties/r0.md) and [$\sigma$-discrete](../properties/sigma-discrete.md).
Then $X$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

In an $R_0$ space the intersection of all open neighbourhoods of
a point consists of points topologically indistinguishable from it.
Each discrete layer contains at most one such point, so the intersection
is countable. In any hereditarily Lindelöf subspace each discrete layer
is countable, being Lindelöf and discrete. Thus the whole subspace is
countable.

The [criterion using hereditarily Lindelöf subspaces](weak-base-small-lindelof-compact.md)
now applies to every compact subset. $\blacksquare$
