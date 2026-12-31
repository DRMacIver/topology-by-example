---
name: 'Testing every $\alpha$-implication on compactified Ψ-spaces'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, compact, t2, separable, finite-cantor-bendixson-rank]
status: lean
lean: TopologyByExample.Alpha.Psi.test_iff
---
## Statement

For any two of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md),
their implication holds in all spaces if it holds on the
[one-point compactifications](../operators/one-point-compactification.md)
of all [Ψ-spaces](../families/psi-spaces/index.md) of almost disjoint
families on $\mathbb N$.

## Proof

By the [countable test](alpha-countable-frechet-test.md), if an implication
fails, it fails on a countable space $X$, at some point $x$. There must
be an infinite row, so identify $X$ with $\mathbb N$.

Choose a maximal almost disjoint family $\mathcal A$ among the infinite
sets each missing some neighbourhood of $x$. Such a family exists by
Zorn's lemma, since the union of a chain works. A set converging to
$x$ meets every $a\in\mathcal A$ finitely. Conversely, a set failing
to converge has an infinite subset missing a neighbourhood. If the
original set met every $a$ finitely, this subset could be adjoined,
contradicting maximality.

Thus the injection of the integers into the compactified Ψ-space
detects [convergence to infinity](compact-psi-convergence.md). The
[injection test](alpha-injection-test.md) identifies all five local
properties at $x$ with those at $\infty$. The other points of the
compactification are first countable, so this is a counterexample.
$\blacksquare$

These compactifications are separable compact Hausdorff spaces of
Cantor–Bendixson rank at most three. The basic branches are compact open sets and distinct tips separate
by deleting their finite overlap. Hence the Ψ-space is locally compact
Hausdorff. The natural points are countable and dense there, and adding
$\infty$ keeps the space separable. Removing isolated points leaves at most the tips and $\infty$, then at most $\infty$.
