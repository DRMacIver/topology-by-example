---
name: 'Fréchet–Urysohn convergence in completely normal core-compact $\sigma$-discrete spaces'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, countable-tightness, core-compact]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.frechet_of_coreCompact_discrete
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[core-compact](../properties/core-compact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space of
[countable tightness](../properties/countable-tightness.md) is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $x\in\overline A$. By core-compactness, $x$ has an open
neighbourhood $V$ such that every open cover of $X$ has a finite
subfamily covering $V$. Now $x\in\overline{A\cap V}$. By countable
tightness take a countable $C\subseteq A\cap V$ with $x\in\overline C$.
Each open cover of $X$ has a finite subfamily covering $C$, so
[a sequence from $C$](sigma-discrete-relative-closure.md) converges to
$x$. $\blacksquare$

Here countable tightness follows from the other hypotheses.
Complete normality and core-compactness give
[weak local compactness](completely-normal-core-compact-implies-weakly-locally-compact.md)
and hence [compact coherence](weakly-locally-compact-implies-k1-space.md).
The Hausdorff space $X$ is [KC](t2-implies-kc.md), so $\sigma$-discreteness
makes it [strongly KC](sigma-discrete-kc-space-imply-strongly-kc.md).
Together these give [countable tightness](k1-space-strongly-kc-implies-countable-tightness.md).
