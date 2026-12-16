---
name: "McCord's six-point two-sphere"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.McCordSixPointTwoSphere.Space
  module: TopologyByExample.Spaces.McCordSixPointTwoSphere
forms:
  subject: "McCord's six-point two-sphere"
---
## Definition

The underlying set is the six-element set $X = \{0, 1, 2\} \times \{-, +\}$, written $a_i^{\pm} = (i, \pm)$, with the partial order in which $x \le y$ if and only if $x = y$ or the first coordinate of $x$ is strictly less than that of $y$. Thus $a_0^{\pm} < a_1^{\pm} < a_2^{\pm}$, while the two points at each level are incomparable. The topology on $X$ is the Alexandroff upper-set topology, in which a subset $U \subseteq X$ is open if and only if $x \in U$ and $x \le y$ imply $y \in U$.

## Description

McCord's six-point two-sphere has six points, so it has [cardinality less than $\mathfrak{c}$](cardinality-less-than-c.md) — hence [not cardinality $\mathfrak{c}$](../../theorems/cardinality-c-implies-not-cardinality-less-than-c.md) and [not injectively path connected](../../theorems/injectively-path-connected-less-than-continuum-implies-subsingleton.md). It is [simply connected](simply-connected.md) (hence [path connected](../../theorems/simply-connected-implies-path-connected.md)) with [finitely generated](finitely-generated-homology.md), [torsion-free](torsion-free-homology.md) singular homology isomorphic to that of the two-sphere ($H_0 \cong H_2 \cong \mathbb{Z}$, all other $H_n = 0$), so it is [not acyclic](acyclic.md) and [not aspherical](aspherical.md). It is a [k₂-space](k2-space.md) that is [not a k₃-space](k3-space.md), and it [has an isolated point](has-isolated-point.md) (hence is [not T₁](../../theorems/connected-t1-has-isolated-point-implies-subsingleton.md), since [simply connected spaces are connected](../../theorems/simply-connected-implies-connected.md)).
