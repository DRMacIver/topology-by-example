---
name: Finite generation of fundamental groups of a countable power forces triviality
kind: transfer
operator: countable-power
clauses:
  - [~result.finitely-generated-fundamental-group, arg1.finite-fundamental-group]
  - [~result.finitely-generated-fundamental-group, arg1.abelian-fundamental-group]
  - [~result.finitely-generated-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~result.finitely-generated-fundamental-group, result.finite-fundamental-group]
lean_proof: "⟨fun h ↦ (TopologyByExample.CWComplexes.piNat_fg_trivial h).1, fun h ↦ (TopologyByExample.CWComplexes.piNat_fg_trivial h).2.1, fun h ↦ (TopologyByExample.CWComplexes.piNat_fg_trivial h).2.2.1, fun h ↦ (TopologyByExample.CWComplexes.piNat_fg_trivial h).2.2.2⟩"
status: lean
lean: TopologyByExample.CWComplexes.piNat_fg_trivial
---
## Statement

Suppose the [countable power](../operators/countable-power.md)
$X^{\mathbb N}$ has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).
Then the fundamental groups of $X$ and of the power are trivial at
all basepoints. In particular they are [finite](../properties/finite-fundamental-group.md),
[abelian](../properties/abelian-fundamental-group.md) and
[torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

Fix $x\in X$. At the constant sequence with value $x$, the fundamental
group of the power is $\pi_1(X,x)^{\mathbb N}$, by taking loops and
homotopies coordinatewise. A finitely generated group is countable
because its elements are represented by finite words over a finite
alphabet. If $\pi_1(X,x)$ had two distinct elements, the power would
contain all binary sequences, contradicting Cantor's diagonal argument.
This proves triviality for every $x$. At any point of the power the
fundamental group is therefore a product of trivial groups. $\blacksquare$
