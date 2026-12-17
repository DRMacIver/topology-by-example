---
name: Weak topology on separable Hilbert space
aliases: ['Weak topology on real $\ell^2$']
cross_ids:
  pi-base: S000021
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WeakHilbert.Space
  module: TopologyByExample.Spaces.WeakHilbert
forms:
  subject: the weak topology on separable Hilbert space
references:
  - {source: pi-base, locator: S000021}
  - {source: kehle-2025, locator: 'Sections 4.1 and 5.2'}
---
## Definition

Let $H = \ell^2(\mathbb{N}, \mathbb{R})$ be the real Hilbert space of real
sequences $x = (x_i)_{i \in \mathbb{N}}$ with $\sum_{i=0}^\infty x_i^2 < \infty$,
equipped with the inner product $\langle a, b \rangle = \sum_{i=0}^\infty a_i b_i$
and norm $\lVert x \rVert = \langle x, x \rangle^{1/2}$. Give $H$ the *weak
topology*, the coarsest topology making every norm-continuous linear
functional $H \to \mathbb{R}$ continuous.

By the [Riesz correspondence](results/riesz-correspondence.md), a basic
weak neighbourhood of $x \in H$ is specified by finitely many vectors
$u_1, \dots, u_m \in H$ and a real number $\varepsilon > 0$; it consists
of the vectors $y \in H$ satisfying $|\langle y - x, u_j \rangle| < \varepsilon$
for every $j = 1, \dots, m$.

## Description

The closed norm balls of $H$ are [weakly compact](results/compact-balls.md)
(making the space [σ-compact](sigma-compact.md)), yet each has empty weak
interior, so the space is [meagre (not of second category)](second-category.md).
It is [regular](regular.md), [separable](separable.md),
[hereditarily Lindelöf](hereditarily-lindelof.md),
[submetrizable](submetrizable.md), [injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md), and has
[cardinality $\mathfrak{c}$](cardinality-c.md). It is
[not sequential](sequential.md) (and therefore
[not linearly orderable](linearly-orderable.md)), which distinguishes the
weak topology on the whole space from
[coordinatewise convergence](results/coordinate-topology.md).
