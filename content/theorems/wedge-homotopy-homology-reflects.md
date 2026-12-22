---
name: Fundamental groups and homology of the summands of a closed-point wedge
kind: transfer
lean_universe: shared
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.finitely-generated-fundamental-group, arg2.finitely-generated-fundamental-group]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.torsion-free-fundamental-group, arg2.torsion-free-fundamental-group]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.torsion-free-homology, arg2.torsion-free-homology]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.trivial-first-homology, arg2.trivial-first-homology]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.finitely-generated-homology, arg1.finitely-generated-homology]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.finitely-generated-homology, arg2.finitely-generated-homology]
status: lean
lean: TopologyByExample.SatX2.Wedge.torsionFreeHomology_of_wedge
lean_proof: >-
  ⟨fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.finitelyGeneratedFundamentalGroup_of_wedge (X := X) (Y := Y)).1,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.finitelyGeneratedFundamentalGroup_of_wedge (X := X) (Y := Y)).2,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.torsionFreeFundamentalGroup_of_wedge (X := X) (Y := Y)).1,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.torsionFreeFundamentalGroup_of_wedge (X := X) (Y := Y)).2,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.torsionFreeHomology_of_wedge (X := X) (Y := Y)).1,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.torsionFreeHomology_of_wedge (X := X) (Y := Y)).2,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.trivialFirstHomology_of_wedge (X := X) (Y := Y)).1,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.trivialFirstHomology_of_wedge (X := X) (Y := Y)).2,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.finitelyGeneratedHomology_of_wedge (X := X) (Y := Y)).1,
  fun a b h ↦ by let := a; let := b; let := h; exact (TopologyByExample.SatX2.Wedge.finitelyGeneratedHomology_of_wedge (X := X) (Y := Y)).2⟩
---
## Statement

Let $X$ and $Y$ have [closed points](../properties/has-closed-point.md). Each of the following
properties passes from their [closed-point wedge](../operators/wedge.md) $X\vee Y$ to $X$ and to $Y$.

* [Finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
* [Torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md)
* [Torsion-free homology](../properties/torsion-free-homology.md)
* [Trivial first homology](../properties/trivial-first-homology.md)
* [Finitely generated homology](../properties/finitely-generated-homology.md)

## Proof

The map $X\vee Y\to X$ which is the identity on $X$ and sends $Y$ to the glued point is
continuous, since its restrictions to $X$ and to $Y$ are. So $X$ is a retract of $X\vee Y$, and
likewise $Y$ is. Each of the properties passes to retracts:

* [finitely generated fundamental groups](retract-finitely-generated-fundamental-group.md),
* [torsion-free fundamental groups](retract-torsion-free-fundamental-group.md),
* [torsion-free homology](retract-torsion-free-homology.md),
* [trivial first homology](retract-trivial-first-homology.md),
* [finitely generated homology](retract-finitely-generated-homology.md). $\blacksquare$
