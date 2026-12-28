---
name: Homotopy and homology of the fibres in a wedge of copies
kind: transfer
operator: wedge-of-copies
conditions: [arg1.nontrivial, arg2.nonempty]
clauses:
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.abelian-fundamental-group, arg2.abelian-fundamental-group]
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.finite-fundamental-group, arg2.finite-fundamental-group]
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.finitely-generated-fundamental-group, arg2.finitely-generated-fundamental-group]
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.torsion-free-fundamental-group, arg2.torsion-free-fundamental-group]
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.aspherical, arg2.aspherical]
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.semilocally-simply-connected, arg2.semilocally-simply-connected]
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.trivial-first-homology, arg2.trivial-first-homology]
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.torsion-free-homology, arg2.torsion-free-homology]
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.path-connected, ~result.finitely-generated-homology, arg2.finitely-generated-homology]
status: lean
lean: TopologyByExample.WedgeOfCopies.labels_homotopy
lean_proof: >-
  let f := TopologyByExample.WedgeOfCopies.labels_homotopy (X := X) (L := Y);
  ⟨fun t p l ↦ (f t p l).1, fun t p l ↦ (f t p l).2.1,
   fun t p l ↦ (f t p l).2.2.1, fun t p l ↦ (f t p l).2.2.2.1,
   fun t p l ↦ (f t p l).2.2.2.2.1, fun t p l ↦ (f t p l).2.2.2.2.2.1,
   fun t p l ↦ (f t p l).2.2.2.2.2.2.1, fun t p l ↦ (f t p l).2.2.2.2.2.2.2.1,
   fun t p l ↦ (f t p l).2.2.2.2.2.2.2.2⟩
---
## Statement

Let $X$ be [T₁](../properties/t1.md) and [totally path disconnected](../properties/totally-path-disconnected.md) with at least two points. Let $L$ be nonempty and [path connected](../properties/path-connected.md). Each of the following properties passes from the [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ to $L$.

- [Abelian](../properties/abelian-fundamental-group.md), [finite](../properties/finite-fundamental-group.md), [finitely generated](../properties/finitely-generated-fundamental-group.md) or [torsion-free](../properties/torsion-free-fundamental-group.md) fundamental groups
- [Asphericity](../properties/aspherical.md)
- [Semilocal simple connectivity](../properties/semilocally-simply-connected.md)
- [Trivial first homology](../properties/trivial-first-homology.md)
- [Torsion-free homology](../properties/torsion-free-homology.md)
- [Finitely generated total homology](../properties/finitely-generated-homology.md)

## Proof

The projection to $X$ is constant along paths. Choose $x\ne x_0$. The fibre over $x$ is homeomorphic to $L$, hence path connected, so it is an entire path component.

At each of its points the homotopy groups of the fibre are those of the wedge, since based spheres and their based homotopies stay in that component. A neighbourhood witnessing semilocal simple connectivity restricts to one in the component for the same reason.

Every singular simplex lies in a single path component. Discarding simplices in other components therefore commutes with taking boundaries and gives a left inverse to inclusion on chains. The homology of the fibre embeds in that of the wedge in each degree. This preserves vanishing and absence of torsion, and subgroups of finitely generated abelian groups are finitely generated. $\blacksquare$
