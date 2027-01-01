---
name: 'Analytic convergence and a countable local base with an $F_\sigma$ topology'
kind: general
concerns:
  properties: [countable, frechet-urysohn, alpha-4, first-countable]
status: lean
lean: TopologyByExample.Alpha.Transversal.analytic_iff_first
---
## Statement

Let $X$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md) and
$f\colon\mathbb N\to X$ surjective. Assume that
$\mathcal O_f=\{f^{-1}(U):U\text{ open}\}$ is [$F_\sigma$](../glossary/g-delta-and-f-sigma-sets.md) in Cantor
space. Fix $x\in X$.

The point $x$ has a [countable neighbourhood base](../properties/first-countable.md)
exactly when
$$
 \mathcal C_{x,f}=\{I\subseteq\mathbb N:f[I]\text{ converges to }x\}
$$
is [analytic](../glossary/analytic-and-projective-sets.md).
Here convergence of a set means that each neighbourhood misses only
finitely many of its points.

## Proof

*The weak selection step.* Put $L=\bigcap\mathcal N(x)$, the set of
points common to all neighbourhoods of $x$. For
[$\alpha_4$](../properties/alpha-4.md) take disjoint infinite rows
$S_n$ converging to $x$. If infinitely many meet $L$, select a point
there from each such row. Otherwise drop the finitely many that meet
$L$ and renumber.

The codes for open neighbourhoods are covered by compact families
$K_n$ of such codes. Indeed require membership of one fixed index for
$x$ in each closed piece of $\mathcal O_f$. A finite subset $F_n$
of $S_n$ hits every neighbourhood coded in $K_n$, by compactness
applied to the open cover testing membership of the individual points
of $S_n$. Thus $x\in\overline{\bigcup_n F_n}$. By the Fréchet–Urysohn property a sequence in this
union tends to $x$. It has infinite range, since every member of a
finite range outside $L$ can be excluded by one neighbourhood.
Its range converges and meets infinitely many rows.

*Analytic convergence gives a base.* Assume $\mathcal C_{x,f}$ is
analytic. By [analyticity and $\alpha_4$](alpha-four-analytic-convergence.md)
we now have countably many sets $E_n$ such that convergence is
equivalent to meeting each $E_n$ finitely. Delete $L$ from each
test, which changes it by only finitely many points, and include all
singletons outside $L$ among the tests. Each test misses a
neighbourhood. Otherwise it contains the infinite range of a
sequence tending to $x$.

For any neighbourhood $U$, finitely many tests cover $X\setminus U$.
Otherwise choose distinct points there outside successively longer
initial lists of tests. The singletons allow us to avoid all earlier
choices. This gives a converging set disjoint from $U$, a
contradiction. The complements of finite unions of tests thus form
a countable local base.

*The converse.* For each member of such a base, require all selected
values outside it to lie in some finite list. Each fixed list gives
a closed condition and there are only countably many lists. Taking
the intersection over the base makes $\mathcal C_{x,f}$ an
$F_{\sigma\delta}$ set, hence analytic. $\blacksquare$

## Sequences

Equivalently one can ask for
[analytic codes for sequences converging to $x$](alpha-convergence-definability.md).

In a countable Fréchet–Urysohn space, analyticity
of the topology and of sequence convergence at every point gives
[joint $F_{\sigma\delta}$ bounds](transversal-analytic-convergence-bounds.md)
and a [countable $k$-network](transversal-analytic-convergence-network.md).
