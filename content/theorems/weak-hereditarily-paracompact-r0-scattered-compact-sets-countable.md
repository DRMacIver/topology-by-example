---
name: 'Countable compact subsets in weakly first countable hereditarily paracompact $R_0$ scattered spaces'
kind: implication
hypotheses: [weakly-first-countable, hereditarily-paracompact, r0, scattered]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_of_para_scattered
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[hereditarily paracompact](../properties/hereditarily-paracompact.md),
[$R_0$](../properties/r0.md) and [scattered](../properties/scattered.md).
Then $X$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

A scattered space is [$T_0$](scattered-implies-t0.md), so the $R_0$
hypothesis makes $X$ [$T_1$](r0-t0-implies-t1.md). Thus the intersection
of all open neighbourhoods of a point is its singleton. Each hereditarily
Lindelöf subspace is scattered and hence
[countable](hereditarily-lindelof-scattered-implies-countable.md).

The [criterion using hereditarily Lindelöf subspaces](weak-base-small-lindelof-compact.md)
now applies to every compact subset. $\blacksquare$
