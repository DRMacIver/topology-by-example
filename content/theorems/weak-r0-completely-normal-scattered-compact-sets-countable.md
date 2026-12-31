---
name: 'Countable compact subsets in weakly first countable completely normal $R_0$ scattered spaces'
kind: implication
hypotheses: [weakly-first-countable, scattered, r0, completely-normal]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_of_normal_scattered
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[scattered](../properties/scattered.md),
[$R_0$](../properties/r0.md) and [completely normal](../properties/completely-normal.md).
Then $X$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

The space is [$T_0$](scattered-implies-t0.md), hence
[$T_1$](r0-t0-implies-t1.md) and therefore Hausdorff by normality.
Every weakly first countable compact subspace is
[sequential](weakly-first-countable-implies-sequential.md), hence
[strongly KC](t2-sequential-implies-strongly-kc.md). Since it is
completely normal and countably compact, it is
[Fréchet–Urysohn](completely-normal-strongly-kc-countably-compact-implies-frechet.md).
Apply the [countability test by selection on compact subspaces](weak-t2-scattered-compact-selection.md). $\blacksquare$
