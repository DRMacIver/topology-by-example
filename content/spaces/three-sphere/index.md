---
name: Three-sphere
aliases: ['$S^3$', unit quaternions, '$\mathrm{SU}(2)$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ThreeSphere"
  module: TopologyByExample.Spaces.CWManifoldLandmarks
forms:
  subject: the three-sphere
---
## Definition

The **three-sphere** $S^3$ is the unit sphere $\{q \in \mathbb{H} : \|q\| = 1\}$ in the normed algebra of real quaternions $\mathbb{H} \cong \mathbb{R}^4$, endowed with the subspace topology.

## Description

The three-sphere is a [compact](compact.md), [simply connected](simply-connected.md) $3$-dimensional manifold and [CW-complex](cw-complex.md) with [covering dimension greater than one](dim-at-most-one.md). Quaternion multiplication makes $S^3$ a compact connected Lie group, so it [admits a topological group structure](admits-topological-group-structure.md), is [strongly locally homogeneous](strongly-locally-homogeneous.md), and lacks the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md).

Its integral singular homology is $H_0 \cong H_3 \cong \mathbb{Z}$ and $H_n = 0$ otherwise, which is [torsion-free](torsion-free-homology.md) with [vanishing Euler characteristic](euler-characteristic-zero.md) $\chi(S^3) = 1 - 1 = 0$. In particular, it is [not aspherical](aspherical.md) (the identity map $S^3 \to S^3$ is not nullhomotopic, since it induces the identity on $H_3 \cong \mathbb{Z}$).
