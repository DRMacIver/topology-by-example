---
name: Uncountable star
aliases: [uncountable CW-star, '$\omega_1$-star']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWStar.nonempty}
lean:
  type: "TopologyByExample.UncountableStar"
  module: TopologyByExample.Spaces.CWComplexes.Bundle03
forms:
  subject: the uncountable star
---
## Definition

The **uncountable star** is the wedge $\bigvee_{\alpha < \omega_1} [0, 1]$ of $\omega_1$ copies of the unit interval joined at $0$, equipped with the weak (inductive-limit) topology induced by the spoke inclusions $[0, 1] \hookrightarrow X$.

## Description

The uncountable star is a $1$-dimensional [CW-complex](cw-complex.md) with [covering dimension at most one](dim-at-most-one.md). Its $\omega_1$ pairwise disjoint nonempty open spokes obstruct any countable dense subset, so it is [not separable](separable.md).

Simultaneous radial scaling makes the space [contractible](contractible.md) and shows that it [admits an H-space structure](h-space.md), and the spoke-retraction argument establishes the [fixed-point property](fixed-point-property.md). Because compact subsets meet only finitely many open spokes, the space is [not locally compact](locally-compact.md), yet every autohomeomorphism fixes the centre and permutes the spokes, giving [finitely many orbits](finitely-many-orbits.md) and a [compact-open topological homeomorphism group](compact-open-homeo-group.md).
