---
name: Finite T₀ spaces are scattered
kind: implication
hypotheses: [finite, t0]
conclusion: scattered
status: lean
lean: TopologyByExample.ScatteredSpace.of_finite
cross_ids:
  pi-base: [T000266, T000307]
---
## Statement

Every [finite](../properties/finite.md) [T₀](../properties/t0.md) space is
[scattered](../properties/scattered.md).

## Proof

Let $X$ be a finite T₀ space and $S$ a nonempty subset. For points $x, y$ of $X$
write $y \prec x$ if $y \ne x$ and $x \in \overline{\{y\}}$. We show that $\prec$
is transitive and irreflexive, that $S$ therefore has a point $x$ with no $y \in S$
such that $y \prec x$, and that such a point is isolated in $S$.

*$\prec$ is transitive and irreflexive.* Irreflexivity holds by definition.
Suppose $y \prec x$ and $x \prec w$. Then $w \in \overline{\{x\}}$, and
$\overline{\{x\}} \subseteq \overline{\{y\}}$ because $x \in \overline{\{y\}}$, so
$w \in \overline{\{y\}}$. If $w = y$, then $y \in \overline{\{x\}}$ and
$x \in \overline{\{y\}}$, so $\overline{\{x\}} = \overline{\{y\}}$, and $x = y$ by
the [equivalent form of the T₀ property](../properties/t0.md) (distinct points have
distinct closures), contrary to $y \prec x$. So $w \ne y$ and $y \prec w$.

*A minimal point exists.* Suppose every point of $S$ had a $\prec$-predecessor in
$S$. Starting from any point of $S$ and choosing predecessors repeatedly gives
points $\dots \prec s_2 \prec s_1 \prec s_0$ of $S$. Since $S$ is finite,
$s_i = s_j$ for some $i < j$, and by transitivity $s_j \prec s_i = s_j$, contrary to
irreflexivity. So some $x \in S$ has no $y \in S$ with $y \prec x$.

*The minimal point is isolated.* For each $y \in S$ with $y \ne x$ we have
$x \notin \overline{\{y\}}$, so there is an open set $W_y$ containing $x$ but not
$y$. The intersection $W$ of the finitely many sets $W_y$ (with $W = X$ if
$S = \{x\}$) is open, contains $x$, and meets $S$ in $\{x\}$ alone. $\blacksquare$
