---
name: 'Compact subsets'
order: 6
status: lean
lean: TopologyByExample.LadderSystems.Data.isCompact_iff
---
## Statement

A subset $K$ of $X$ is compact if and only if it is closed and
contained in a finite union of sets $U(i,0)$ and node singletons.

## Proof

*Sufficiency.* Such a finite union is [compact](compact.md),
and so is its closed subspace $K$.

*Necessity.* A compact $K$ is closed since $X$ is
[Hausdorff](../values/t2.md). The indicated sets form an
open cover, so finitely many of them suffice. $\blacksquare$
