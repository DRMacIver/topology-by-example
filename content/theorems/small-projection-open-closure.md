---
name: 'Lifting a limit in a product of fewer than $\mathfrak p$ factors'
kind: general
concerns:
  properties: [separable, countably-compact, first-countable, t2]
status: lean
lean: TopologyByExample.Alpha.LargeTower.lift_open
---
## Statement

Let $X$ be [separable](../properties/separable.md) and
[countably compact](../properties/countably-compact.md). Suppose $Y$ is
[first countable](../properties/first-countable.md) and
[Hausdorff](../properties/t2.md), and $|I|$ is smaller than the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$. For every continuous $f:X\to Y^I$ and every open
$U\subseteq X$,
$$
 f(\overline U)=\overline{f(U)}.
$$

## Proof

Continuity gives the forward inclusion. Given
$y\in\overline{f(U)}$, choose countable local bases at each $y_i$.
We seek a sequence in $U$ whose images converge to $y$. For each
$i$ and each basic neighbourhood of $y_i$, require the $i$th
coordinate of the image to lie eventually in that neighbourhood.

Fix a countable dense subset of $X$ and enumerate its points in $U$
with infinite repetitions. Every finite list of requirements holds on
a nonempty open subset of $U$ and thus at infinitely many places in
the enumeration. There are fewer than $\mathfrak p$ requirements.
Take an infinite pseudo-intersection of the corresponding sets of
places. Along its increasing enumeration the images converge to $y$.
A cluster point of the selected sequence lies in $\overline U$ and
maps to $y$ by continuity and the Hausdorff property. $\blacksquare$
