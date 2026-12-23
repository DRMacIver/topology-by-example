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

Having a torsion-free fundamental group rules out non-trivial loops of finite order, such as the generator of $\pi_1(\mathbb{R}P^2) \cong \mathbb{Z}/2\mathbb{Z}$ in the [real projective plane](../spaces/real-projective-plane/index.md). It is a homotopy invariant weaker than being [simply connected](simply-connected.md) and is satisfied by aspherical finite-dimensional CW complexes, including surfaces of positive genus and the [circle](../spaces/circle/index.md). In algebraic and geometric topology, torsion-freeness of $\pi_1$ is closely tied to the existence of finite-dimensional classifying spaces and to free actions of groups on contractible spaces.
