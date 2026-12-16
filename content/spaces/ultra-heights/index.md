---
name: A lower-ray strip over $\beta\mathbb N$ with selected heights removed
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltraHeights.Space
  module: TopologyByExample.Spaces.SetTheoretic.Bundle05
forms:
  subject: the lower-ray strip with selected heights removed
---
## Definition

Put $H=\beta\mathbb N$, the
[Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md).
Give $J=(0,1)$ the lower-ray topology, whose open sets are
$\{t\in J:t<a\}$ for $0\le a\le 1$.

For every family $E=(E_q)_{q\in\mathbb Q}$ of closed subsets of $H$
with $E_0$ infinite, [choose a point](results/representatives.md)
$x_E\in E_0$, distinct for different families. Start with $H\times J$
and remove $(x_E,t)$ if
$$
x_E\in E_q\quad\Longleftrightarrow\quad q\le t
\qquad\text{for every }q\in\mathbb Q.
$$
Use the subspace topology on the remaining points. At most one
height is removed in each fibre, since the rational cuts distinguish
real numbers.

## Description

This variation on the [Hofmann–Lawson space](../hofmann-lawson-space/index.md)
is [core-compact](core-compact.md). Every compact subset has
[finite projection](results/finite-projection.md) to $\beta\mathbb N$,
and the space [fails the $k_1$ property](k1-space.md).
