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

Let $H=\ell^2(\mathbb N,\mathbb R)$ consist of the real sequences $x$ for
which $\sum_i x_i^2$ is finite. Give $H$ the weakest topology making
every norm-continuous linear functional $H\to\mathbb R$ continuous.
By the [Riesz correspondence](results/riesz-correspondence.md), a basic
neighbourhood of $x$ is specified by finitely many vectors
$u_1,\ldots,u_m\in H$ and a number $\varepsilon>0$. It consists of the
vectors $y$ satisfying $|\langle y-x,u_j\rangle|<\varepsilon$ for each $j$,
where $\langle a,b\rangle=\sum_i a_i b_i$.

## Description

The closed norm balls are [weakly compact](results/compact-balls.md),
yet each has [empty weak interior](second-category.md). The space is
[hereditarily Lindelöf](hereditarily-lindelof.md) and
[regular](regular.md). Its [failure of sequentiality](sequential.md)
distinguishes the weak topology on the whole space from
[coordinatewise convergence](results/coordinate-topology.md).
