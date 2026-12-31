---
name: 'First countability from weak first countability in core-compact weakly σ-discrete $T_{1/2}$ spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, core-compact, t-half]
conclusion: first-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.first_half_core
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md),
[core-compact](../properties/core-compact.md)
[$T_{1/2}$](../properties/t-half.md) space $X$ is
[first countable](../properties/first-countable.md).

## Proof

The [nonisolated points](weak-base-on-closed-nonisolated-subspace.md)
form a closed $T_1$ subspace $Y$ retaining weak first countability
and weak σ-discreteness. Write $V\ll U$ when $V\subseteq U$ and every
open cover of $U$ has a finite subfamily covering $V$. Given
$y\in Y\cap U$ for $U$ open
in $X$, take an open $V$ with $y\in V\ll U$. Then
$Y\cap V\ll Y\cap U$ in $Y$, since an open cover of $Y\cap U$ lifts
to one of $U$ by adjoining $X\setminus Y$ to each lift. Thus $Y$ is
core-compact and hence
[locally countable](weakly-first-countable-t1-sigma-layers-core-compact-locally-countable.md).

Meanwhile $X$ is [sequential](weakly-first-countable-implies-sequential.md),
so it has [countable tightness](sequential-implies-countable-tightness.md).
Core-compactness gives [countable fan tightness](core-compact-countable-tightness-fan.md).
The [fan tightness test](weak-base-near-nonisolated-points.md)
now applies to $X$. $\blacksquare$
