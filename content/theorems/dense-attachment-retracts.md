---
name: Homotopy and homology of the factors of a repeated dense attachment
kind: transfer
operator: dense-attachment
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
  - [~result.abelian-fundamental-group, arg2.abelian-fundamental-group]
  - [~result.finite-fundamental-group, arg1.finite-fundamental-group]
  - [~result.finite-fundamental-group, arg2.finite-fundamental-group]
  - [~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
  - [~result.finitely-generated-fundamental-group, arg2.finitely-generated-fundamental-group]
  - [~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~result.torsion-free-fundamental-group, arg2.torsion-free-fundamental-group]
  - [~result.aspherical, arg1.aspherical]
  - [~result.aspherical, arg2.aspherical]
  - [~result.semilocally-simply-connected, arg1.semilocally-simply-connected]
  - [~result.semilocally-simply-connected, arg2.semilocally-simply-connected]
  - [~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~result.trivial-first-homology, arg2.trivial-first-homology]
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~result.torsion-free-homology, arg2.torsion-free-homology]
  - [~result.finitely-generated-homology, arg1.finitely-generated-homology]
  - [~result.finitely-generated-homology, arg2.finitely-generated-homology]
status: lean
lean: TopologyByExample.DenseAttachment.retracts
lean_proof: >-
  open TopologyByExample.DenseAttachment in
  ⟨fun h ↦ (abelian h).1, fun h ↦ (abelian h).2,
  fun h ↦ (finite_pi h).1, fun h ↦ (finite_pi h).2,
  fun h ↦ (fg_pi h).1, fun h ↦ (fg_pi h).2,
  fun h ↦ (torsionFree_pi h).1, fun h ↦ (torsionFree_pi h).2,
  fun h ↦ (aspherical h).1, fun h ↦ (aspherical h).2,
  fun h ↦ (semiSimple h).1, fun h ↦ (semiSimple h).2,
  fun h ↦ (trivial_h1 h).1, fun h ↦ (trivial_h1 h).2,
  fun h ↦ (torsionFree_homology h).1, fun h ↦ (torsionFree_homology h).2,
  fun h ↦ (fg_homology h).1, fun h ↦ (fg_homology h).2⟩
---
## Statement

Let $X$ and $T$ be nonempty. Each of the following properties passes from the [repeated dense attachment](../operators/dense-attachment.md) $\mathcal D(X,T)$ to both $X$ and $T$.

- [Abelian](../properties/abelian-fundamental-group.md), [finite](../properties/finite-fundamental-group.md), [finitely generated](../properties/finitely-generated-fundamental-group.md) or [torsion-free](../properties/torsion-free-fundamental-group.md) fundamental groups
- [Asphericity](../properties/aspherical.md)
- [Semilocal simple connectivity](../properties/semilocally-simply-connected.md)
- [Trivial first homology](../properties/trivial-first-homology.md)
- [Torsion-free homology](../properties/torsion-free-homology.md)
- [Finitely generated total homology](../properties/finitely-generated-homology.md)

## Proof

The first coordinate retracts the attachment onto the core, and the $n$-th coordinate of the sequence retracts it onto the $n$-th leaf. In the product case $X\times T$ both projections likewise have continuous sections.

The induced homomorphisms on homotopy groups and integral homology groups have left inverses in the direction from the factor into the attachment. Thus the groups of the factor are both subgroups and quotients of the corresponding groups of the attachment. This gives the group conditions, including the common bound on degrees with nonzero homology in the case of finite generation of total homology. [Semilocal simple connectivity passes to retracts](retract-semilocally-simply-connected.md) by composing null-homotopies with the retraction. $\blacksquare$
