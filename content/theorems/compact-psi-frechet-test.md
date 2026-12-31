---
name: 'A test for Fréchet selection in a compactified Ψ-space'
kind: general
concerns:
  properties: [frechet-urysohn, compact, t2]
status: lean
lean: TopologyByExample.Alpha.Psi.frechet_iff
---
## Statement

Let $\mathcal A$ be an almost disjoint family of infinite subsets of
$\mathbb N$. Call $T\subseteq\mathbb N$ bounded if some finite subfamily
of $\mathcal A$ covers all but finitely many points of $T$. The
[one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only if
every unbounded $T$ has an infinite subset meeting each $a\in\mathcal A$
finitely.

## Proof

By the [compact bound criterion](psi-compact-traces.md), $T$ is
unbounded exactly when $\infty\in\overline T$. Since the Ψ-space is
Hausdorff, compact bounds are closed. If the compactification is
Fréchet–Urysohn, take a sequence from $T$ tending to $\infty$.
Its range is infinite and has the required
[finite intersections](compact-psi-convergence.md).

Conversely, only $\infty$ needs attention since the other points are
first countable. Suppose $\infty\in\overline S\setminus S$. Infinitely
many distinct tips in $S$ give a sequence tending to $\infty$. Otherwise
discard the finitely many tips. They form a closed set, so the
natural-number part is unbounded. Enumerate an infinite subset given
by the hypothesis without repetitions. By the same convergence
criterion this sequence tends to $\infty$. $\blacksquare$
