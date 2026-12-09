---
name: Real projective three-space
aliases: ['$\mathbb{R}P^3$', '$\mathrm{SO}(3)$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RealProjectiveThreeSpace"
  module: TopologyByExample.Spaces.CWManifoldLandmarks
forms:
  subject: real projective three-space
---
## Definition

**Real projective three-space** $\mathbb{R}P^3$ is the quotient topological group $S^3 / \{\pm 1\}$ of the group of unit quaternions by its central two-element subgroup $\{\pm 1\}$ (equivalently, the space of antipodal pairs on $S^3$, or the rotation group $\mathrm{SO}(3)$).

## Description

Real projective three-space is a [compact](compact.md), [path-connected](path-connected.md) $3$-dimensional manifold and [CW-complex](cw-complex.md) with [covering dimension greater than one](dim-at-most-one.md). Because $\{\pm 1\}$ is a closed normal subgroup of the unit quaternions, $\mathbb{R}P^3$ [admits a topological group structure](admits-topological-group-structure.md), is [strongly locally homogeneous](strongly-locally-homogeneous.md), and lacks the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md).

The quotient map $S^3 \to \mathbb{R}P^3$ is a $2$-sheeted universal covering, showing that $\pi_1(\mathbb{R}P^3) \cong \mathbb{Z}/2\mathbb{Z}$ is [finite](finite-fundamental-group.md) and [not torsion-free](torsion-free-fundamental-group.md), while $\mathbb{R}P^3$ is [not aspherical](aspherical.md). Its integral homology is $H_0 \cong H_3 \cong \mathbb{Z}$, $H_1 \cong \mathbb{Z}/2\mathbb{Z}$, and $H_n = 0$ otherwise, so it has [nontrivial first homology](trivial-first-homology.md) with [torsion](torsion-free-homology.md) and [vanishing Euler characteristic](euler-characteristic-zero.md).
