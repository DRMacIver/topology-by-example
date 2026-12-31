---
name: 'Separate continuity from commuting homeomorphisms'
kind: general
concerns:
  properties: [homogeneous, abelian-homeomorphism-group, uniquely-homogeneous]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.has_separate_mul
---
## Statement

A nonempty [homogeneous](../properties/homogeneous.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
admits a group operation with separately continuous multiplication.

## Proof

Fix $p\in X$. By [unique homogeneity](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md),
evaluation at $p$ is a bijection from the homeomorphism group to $X$.
Write $h_x$ for the unique homeomorphism sending $p$ to $x$.
Transport composition along this bijection. Then
$xy=(h_x\circ h_y)(p)=h_x(y)$, so every left translation is continuous.
The transported group is abelian, hence right translations are
continuous as well.
$\blacksquare$
