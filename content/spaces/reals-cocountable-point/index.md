---
name: "Real line with a cocountable point"
aliases: [real line extended by a point with cocountable neighbourhoods]
cross_ids:
  pi-base: S000140
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RealsCocountablePoint"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle09
forms:
  subject: the real line with a cocountable point
---
## Definition

Let $\infty$ be a point not in $\mathbb{R}$, and $X = \mathbb{R} \cup \{\infty\}$. A set
$W \subseteq X$ is open if $W \cap \mathbb{R}$ is open in the Euclidean topology and, in case
$\infty \in W$, also cocountable in $\mathbb{R}$. So $\mathbb{R}$ is an open subspace of $X$ with
its Euclidean topology, and the open sets containing $\infty$ are the sets $U \cup \{\infty\}$ with
$U$ a Euclidean open set whose complement in $\mathbb{R}$ is countable.

These sets form a topology. The real parts of unions and finite intersections are unions and
finite intersections of the real parts. If a union contains $\infty$, some member $W$ does, and
the complement in $\mathbb{R}$ of the real part of the union lies in that of $W$, which is
countable; if a finite intersection contains $\infty$, every member does, and the complement of
the real part of the intersection is a finite union of countable sets.

## Description

Every [neighbourhood of $\infty$ is dense](results/neighbourhoods-of-infinity-dense.md), as a
cocountable set meets every nonempty Euclidean open set. So $\infty$ and a real point have no
disjoint neighbourhoods, and the space is [T₁](t1.md) but [not Hausdorff](t2.md), and every
continuous real function is constant: the space is [strongly connected](strongly-connected.md).
Yet it is [not path connected](path-connected.md):
[no sequence of reals converges to $\infty$](results/no-sequence-converges-to-infinity.md), so
$\mathbb{R}$ is open and contains the limit of each of its convergent sequences, and no path can leave it. For the same
reason the space is [not sequential](sequential.md).

The real line is a dense open subspace with its Euclidean topology. The space is
[separable](separable.md), [σ-compact](sigma-compact.md) and a [Baire space](baire.md). It is
[locally connected](locally-connected.md), every open set containing $\infty$ being connected, but
[not weakly locally compact](weakly-locally-compact.md), [not semiregular](semiregular.md) and
[not countably paracompact](countably-paracompact.md).
