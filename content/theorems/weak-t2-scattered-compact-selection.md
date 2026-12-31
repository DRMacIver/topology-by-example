---
name: 'Countability of scattered compact sets from Fréchet selection'
kind: general
concerns:
  properties: [weakly-first-countable, scattered, t2, frechet-urysohn, compact-sets-countable]
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_of_scattered_selection
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[scattered](../properties/scattered.md) and [Hausdorff](../properties/t2.md).
If every weakly first countable compact subspace is
[Fréchet–Urysohn](../properties/frechet-urysohn.md), then
$X$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Every compact subset $K$ is closed, so it inherits weak bases. To
see this, if a subset $A$ of $K$ contains a restricted weak basic set
at each of its points, then $A\cup(X\setminus K)$ satisfies the
ambient weak base criterion and is open. Thus $A$ is relatively open.

The subspace $K$ is Fréchet–Urysohn by hypothesis and has unique
sequential limits by Hausdorffness. This gives
[first countability](t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable.md).
As $K$ is compact Hausdorff and scattered, it is
[countable](compact-t2-scattered-first-countable-implies-countable.md). $\blacksquare$
