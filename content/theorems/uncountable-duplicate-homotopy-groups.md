---
name: Fundamental groups and homology of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
clauses:
  - [~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
  - [~result.finite-fundamental-group, arg1.finite-fundamental-group]
  - [~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
  - [~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~result.finitely-generated-homology, arg1.finitely-generated-homology]
status: lean
lean: TopologyByExample.UncountableDuplicate.group_reflections
---
## Statement

If the [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ has abelian, finite, finitely generated or torsion-free
fundamental groups, the corresponding property holds for $X$.

The same applies to vanishing of the first integral homology group,
torsion-freeness of the integral homology groups in all degrees and
finite generation of total integral homology.

## Proof

The inclusion of the original copy followed by the projection is
the identity on $X$. The induced homomorphisms thus compose to the
identity, both on fundamental groups at each original point and
on integral homology in each degree.

Consequently each group of $X$ embeds in the corresponding group
of the duplicate, so it inherits commutativity, finiteness,
torsion-freeness or triviality whenever the latter group has the
property. In particular, if all homology groups of the duplicate
vanish above some degree, the same bound works for $X$.
The projection induces a surjection, so finite generation also
descends in each degree. $\blacksquare$
