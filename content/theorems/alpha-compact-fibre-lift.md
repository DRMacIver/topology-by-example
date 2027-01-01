---
name: 'Lifting four $\alpha$-properties through compact fibres of small pseudocharacter on the derivative'
kind: general
concerns:
  properties: [alpha-1, alpha-2, alpha-3, alpha-4, t2, compact, gdelta-points]
status: lean
lean: TopologyByExample.Alpha.of_compact_fibres
---
## Statement

Let $f:X\to Y$ be closed and continuous with
[Hausdorff](../properties/t2.md) domain and compact fibres $F_y$.
Suppose
$$
\psi(F_y\cap X')<\mathfrak b\qquad(y\in Y)
$$
where $\psi$ denotes pseudocharacter, $X'$ the
[first derivative](../glossary/cantor-bendixson-derivative.md)
and $\mathfrak b$ the [bounding number](bounding-dominating-splitting-numbers.md).
For $k\in\{1,2,3,4\}$, if $Y$ has $\alpha_k$ then $X$ has $\alpha_k$.

## Proof

Fix $x\in F_y$. By the [compact subspace theorem](alpha-small-derivative.md),
$F_y$ has $\alpha_1$, hence all five properties. The same proof
shows that $(F_y\cap X')\setminus\{x\}$ has Lindelöf degree below
$\mathfrak b$. Apply the [punctured-fibre theorem](alpha-punctured-fibre.md).
$\blacksquare$

It suffices that $F_y\cap X'$ have
[$G_\delta$ points](../properties/gdelta-points.md) for each $y$,
since [$\mathfrak b$ is uncountable](bounding-number-bounds.md).
It also suffices that $|F_y\cap X'|<\mathfrak b$ for each $y$,
since one can remove the other points one at a time by open sets.
For a surjection with finite $F_y\cap X'$ the
[converse holds too](alpha-closed-map-descent.md).

Under [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md),
even for finite fibres,
[$\alpha_{1.5}$ may fail to lift](alpha-first-second-retract.md).
At pseudocharacter exactly $\mathfrak b$ the domain can
[fail $\alpha_2$ even with $\alpha_1$ on the image and every fibre](alpha-open-sequence-threshold.md).
