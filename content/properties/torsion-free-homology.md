---
name: Torsion-free homology
aliases: [has torsion-free homology]
role: secondary
lean: TopologyByExample.TorsionFreeHomologySpace X
lean_invariant: TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff
forms:
  noun: torsion-free homology
  predicate: has torsion-free homology
  negation: does not have torsion-free homology
  plural: have torsion-free homology
  plural_negation: do not have torsion-free homology
---
## Definition

A space $X$ **has torsion-free homology** if for every integer $n \ge 0$ the
integral singular homology group $H_n(X; \mathbb{Z})$ has no nonzero element
annihilated by a positive integer.

Every [acyclic](acyclic.md) space has torsion-free homology.
