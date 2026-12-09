---
name: Uncountable bouquet of circles
aliases: [uncountable wedge of circles, '$\bigvee_{\alpha < \omega_1} S^1$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UncountableBouquet"
  module: TopologyByExample.Spaces.CWWedgeLandmarks
forms:
  subject: the uncountable bouquet of circles
---
## Definition

The **uncountable bouquet of circles** $\bigvee_{\alpha < \omega_1} S^1$ is the wedge of $\omega_1$ copies of the circle joined at a single basepoint, equipped with the weak (inductive-limit) topology induced by the petal inclusions $S^1 \hookrightarrow X$.

## Description

The uncountable bouquet of circles is a [path-connected](path-connected.md) $1$-dimensional [CW-complex](cw-complex.md) with [covering dimension at most one](dim-at-most-one.md). Its $\omega_1$ pairwise disjoint nonempty open petals make it [not separable](separable.md), and every compact subset meets only finitely many petals, so it is [not locally compact](locally-compact.md).

Its universal cover is the contractible Cayley tree of the free group on $\omega_1$ generators, so it is [aspherical](aspherical.md) with a [torsion-free](torsion-free-fundamental-group.md), [non-abelian](abelian-fundamental-group.md), [non-finitely-generated](finitely-generated-fundamental-group.md) fundamental group. Its homology is [torsion-free](torsion-free-homology.md) with $H_1 \cong \bigoplus_{\omega_1} \mathbb{Z}$, so it has [nontrivial first homology](trivial-first-homology.md), is [not rationally acyclic](rationally-acyclic.md), and does [not have finitely generated total homology](finitely-generated-homology.md). Every autohomeomorphism fixes the basepoint and permutes the petals, yielding the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md), [finitely many orbits](finitely-many-orbits.md), and a [compact-open topological homeomorphism group](compact-open-homeo-group.md), while it lacks the [fixed-point property](fixed-point-property.md).
