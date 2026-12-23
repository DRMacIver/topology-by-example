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

Having a finite fundamental group means that, up to homotopy, there are only finitely many loops at each basepoint; for well-behaved spaces, this is equivalent to the universal cover having finitely many sheets. It is a natural weakening of [simple connectedness](simply-connected.md) that still rules out infinite-order loops, occurring in spaces such as real projective spaces $\mathbb{R}P^n$ ($n \ge 2$) and lens spaces. Combined with having a [torsion-free fundamental group](torsion-free-fundamental-group.md), it forces every fundamental group to be trivial.
