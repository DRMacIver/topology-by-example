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
