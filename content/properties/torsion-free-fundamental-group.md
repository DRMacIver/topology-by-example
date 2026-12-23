---
name: Torsion-free fundamental group
aliases: [has torsion-free fundamental group]
role: secondary
lean: TopologyByExample.TorsionFreeFundamentalGroupSpace X
lean_invariant: TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff
forms:
  noun: a torsion-free fundamental group
  predicate: has a torsion-free fundamental group
  negation: does not have a torsion-free fundamental group
  plural: have a torsion-free fundamental group
  plural_negation: do not have a torsion-free fundamental group
---
## Definition

A space $X$ **has a torsion-free fundamental group** if at every basepoint
$x \in X$ the only element $g \in \pi_1(X, x)$ satisfying $g^n = 1$ for some
positive integer $n$ is the identity element $1$.

Every [simply connected](simply-connected.md) space has a torsion-free
fundamental group. A nonempty [path connected](path-connected.md) space whose
fundamental group is both [finite](finite-fundamental-group.md) and
torsion-free is simply connected.

## Motivation

In a space with torsion-free fundamental groups no loop that cannot be contracted becomes contractible when it is repeated. The [circle](../spaces/circle/index.md) has this property, and so does every [simply connected](../theorems/simply-connected-implies-torsion-free-fundamental-group.md) space. The [real projective plane](../spaces/real-projective-plane/index.md) does not, since it has a loop whose square is contractible. Every [R₁ space of dimension at most one](../theorems/r1-dimension-one-torsion-free.md) has torsion-free fundamental groups.
