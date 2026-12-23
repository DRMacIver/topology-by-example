---
name: Torsion homeomorphism group
aliases: [periodic homeomorphism group]
role: secondary
lean: TopologyByExample.TorsionHomeomorphismGroup X
lean_invariant: TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff
forms:
  noun: a torsion homeomorphism group
  predicate: has a torsion homeomorphism group
  negation: does not have a torsion homeomorphism group
  plural: have a torsion homeomorphism group
  plural_negation: do not have a torsion homeomorphism group
---
## Definition

A space $X$ has a **torsion homeomorphism group** if every autohomeomorphism
$h \colon X \to X$ has finite order, meaning that there exists a positive integer
$n \ge 1$ such that $h^n = \mathrm{id}_X$.

Every space with a [finite homeomorphism group](finite-homeomorphism-group.md)
has a torsion homeomorphism group.

## Motivation

Having a torsion homeomorphism group means that the space admits no autohomeomorphism of infinite order, such as a translation or an irrational rotation. It is a weaker form of topological rigidity than being [rigid](rigid.md) or having a [finite homeomorphism group](finite-homeomorphism-group.md), while ruling out spaces like the [real line](../spaces/real-line/index.md) or the [circle](../spaces/circle/index.md) that carry infinite-order symmetries. The property helps classify spaces by the algebraic structure of their symmetry groups.
