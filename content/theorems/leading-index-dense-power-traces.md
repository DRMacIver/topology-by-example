---
name: 'Matching neighbourhoods of countable sets inside dense subspaces of powers'
kind: general
concerns:
  properties: [countable, t1, has-nontrivial-convergent-sequence, homogeneous]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_traces
---
## Statement

Let $G$ be a [leading-index group](../families/leading-index-groups/index.md)
with [$T_1$](../properties/t1.md) label space $X$ and root $r$.
Suppose a sequence $u_n$ in $X\setminus\{r\}$ converges to $r$.
Let $I$ be nonempty and countable and let $D$ be dense in $G^I$.

For each countable $S\subseteq G^I$ and each $x\in S$, there is an
injection $f:S\to D$ inducing the neighbourhoods at $x$. That is,
the inverse images of neighbourhoods of $f(x)$ form a neighbourhood
base at $x$ in $S$.

## Proof

Fix $a\in D$ and set $f(x)=a$. Choose injections $b:S\to\mathbb N$
and $c:I\to\mathbb N$. Use the
[marked labels](leading-index-power-coordinates.md), which record a
downward step as $e(0)$. Write $m_i(t)$ for the mark of $t_i$
relative to $x_i$.

For $t\ne x$ prescribe an upward step of $f(t)_i$ from $a_i$ in
each of the finitely many coordinates with $c(i)\le b(t)$.
Use label $m_i(t)$ if it is different from $r$, and $u_{b(t)}$ if
it equals $r$. This specifies a nonempty open cylinder by the
[finite prefix argument](../families/leading-index-groups/values/zero-dimensional.md).
It meets $D$ infinitely often. Indeed the nonisolated root makes
$G$ [crowded](../families/leading-index-groups/results/no-isolated.md),
so the cylinder projects to a nonempty infinite open set in any
one coordinate. A finite intersection with $D$ would be closed and
dense in the cylinder. Thus we can choose the images in turn,
avoiding $a$ and all earlier choices.

Fix a coordinate $i$ and a neighbourhood $U$ of $r$. For all but
finitely many $t$ we have both $c(i)\le b(t)$ and $u_{b(t)}\in U$.
For such $t$, membership of $m_i(t)$ in $U$ is equivalent to
membership of the mark of $f(t)_i$ relative to $a_i$ in $U$.
The marks agree at $x$ as well.

The same comparison works simultaneously for any finite set of
coordinates. The resulting cylinders form local bases at $x$ and
$a$ by the marked label construction. The finite exceptions can
be deleted on either side by $T_1$ separation and injectivity,
which proves the assertion.
$\blacksquare$
