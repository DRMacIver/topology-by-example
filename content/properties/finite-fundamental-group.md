---
name: Finite fundamental group
aliases: [has finite fundamental group]
role: secondary
lean: TopologyByExample.FiniteFundamentalGroupSpace X
lean_invariant: TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff
forms:
  noun: a finite fundamental group
  predicate: has a finite fundamental group
  negation: does not have a finite fundamental group
  plural: have a finite fundamental group
  plural_negation: do not have a finite fundamental group
---
## Definition

A space $X$ **has a finite fundamental group** if the fundamental group
$\pi_1(X, x)$ is finite at every basepoint $x \in X$.

Every [simply connected](simply-connected.md) space has a finite fundamental
group, and every space with a finite fundamental group has a
[finitely generated fundamental group](finitely-generated-fundamental-group.md).

## Motivation

Finite fundamental groups generalise [simple connectedness](../theorems/simply-connected-implies-finite-fundamental-group.md), where the groups are trivial. The [real projective plane](../spaces/real-projective-plane/index.md) has a fundamental group with two elements, while that of the [circle](../spaces/circle/index.md) is infinite. A finite group is torsion-free only if it is trivial, so a space whose fundamental groups are both finite and [torsion-free](torsion-free-fundamental-group.md) has [trivial first homology](../theorems/finite-fundamental-group-torsion-free-fundamental-group-implies-trivial-first-homology.md).
