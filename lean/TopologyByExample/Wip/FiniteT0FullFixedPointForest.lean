/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricAndDimension.Bundle04
public import TopologyByExample.Wip.FiniteT0FullFixedPointGraph

/-!
# The minimal-point multigraph of a finite space with the fixed-point property

Let `P` be a finite partial order of covering dimension at most one, so that every point lies
above at most two minimal points. Its *minimal-point multigraph* has the minimal points as
vertices and one edge for each component of the set of points above two distinct minimal
points. If `P` has the fixed-point property, this multigraph is a forest:

* the minimal-point graph `minGraph P` is acyclic
  (`minGraph_isAcyclic_of_orderFixedPointProperty`), and
* the points above two distinct minimal points cannot be split into two nonempty pieces with no
  comparisons between them (`mem_of_orderFixedPointProperty`).

Since the fixed-point property also forces connectedness, the multigraph is then a tree. This is
the combinatorial half of conjecture C1 of the finite-space study (a finite space of dimension at
most one with the fixed-point property is simply connected). The other half, that the
fundamental group of such a space is that of its minimal-point multigraph, is the van Kampen
comparison for the cover by the principal open sets of the minimal points; it is not formalized
here.

## Main results

* `TopologyByExample.FinitePoset.minGraph_isAcyclic_of_orderFixedPointProperty`,
  `TopologyByExample.FinitePoset.minGraph_isAcyclic_of_fixedPointProperty`
* `TopologyByExample.FinitePoset.mem_of_orderFixedPointProperty`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set

variable {P : Type*} [PartialOrder P] [Finite P]

/-- In a finite partial order in which every point lies above at most two minimal points, two
minimal points `u, w` list all minimal points below any given point. -/
theorem exists_minimal_pair (hdim : ∀ x : P, (minimalBelow x).ncard ≤ 2) (x : P) :
    ∃ u w, IsMin u ∧ IsMin w ∧ u ≤ x ∧ w ≤ x ∧ ∀ m, IsMin m → m ≤ x → m = u ∨ m = w := by
  obtain ⟨k, hkx, hk⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : P ↦ True) x trivial
  have hkmin : IsMin k := fun _ hle ↦ hk.2 trivial hle
  have hmem {m : P} (hm : IsMin m) (hmx : m ≤ x) : m ∈ minimalBelow x := ⟨hm, hmx⟩
  have hpos : 0 < (minimalBelow x).ncard :=
    (ncard_pos (toFinite _)).2 ⟨k, hmem hkmin hkx⟩
  have hle := hdim x
  rcases (show (minimalBelow x).ncard = 1 ∨ (minimalBelow x).ncard = 2 by omega) with h | h
  · obtain ⟨a, ha⟩ := ncard_eq_one.mp h
    have haM : a ∈ minimalBelow x := ha ▸ mem_singleton a
    refine ⟨a, a, haM.1, haM.1, haM.2, haM.2, fun m hm hmx ↦ Or.inl ?_⟩
    have := hmem hm hmx
    rwa [ha, mem_singleton_iff] at this
  · obtain ⟨a, b, -, hab⟩ := ncard_eq_two.mp h
    have haM : a ∈ minimalBelow x := hab ▸ mem_insert a {b}
    have hbM : b ∈ minimalBelow x := hab ▸ mem_insert_of_mem a (mem_singleton b)
    refine ⟨a, b, haM.1, hbM.1, haM.2, hbM.2, fun m hm hmx ↦ ?_⟩
    have := hmem hm hmx
    rwa [hab, mem_insert_iff, mem_singleton_iff] at this

/-- **Conjecture C1, combinatorial half, cycles.** If every point lies above at most two minimal
points and `P` has the fixed-point property, then the minimal-point graph is acyclic. -/
theorem minGraph_isAcyclic_of_orderFixedPointProperty
    (hdim : ∀ x : P, (minimalBelow x).ncard ≤ 2) (h : OrderFixedPointProperty P) :
    (minGraph P).IsAcyclic := by
  by_contra hc
  exact not_orderFixedPointProperty_of_not_isAcyclic (exists_minimal_pair hdim) hc h

/-- **Conjecture C1, combinatorial half, double edges.** If every point lies above at most two
minimal points and `P` has the fixed-point property, then for distinct minimal points `m` and
`n`, a nonempty set `C` of points above both that is closed under comparison among such points
contains every point above both. -/
theorem mem_of_orderFixedPointProperty (hdim : ∀ x : P, (minimalBelow x).ncard ≤ 2)
    (h : OrderFixedPointProperty P) {m n : P} (hm : IsMin m) (hn : IsMin n) (hmn : m ≠ n)
    {C : Set P} (hC : ∀ x ∈ C, m ≤ x ∧ n ≤ x) (hCup : ∀ x ∈ C, ∀ y, x ≤ y → y ∈ C)
    (hCdown : ∀ x y, y ∈ C → x ≤ y → m ≤ x → n ≤ x → x ∈ C) (hCne : C.Nonempty)
    {b : P} (hmb : m ≤ b) (hnb : n ≤ b) : b ∈ C := by
  by_contra hb
  obtain ⟨a, ha⟩ := hCne
  refine not_orderFixedPointProperty_of_split_overlap hm hn hmn hC hCup hCdown ha hmb hnb hb
    (fun x k hk hkx hmx hnx ↦ ?_) h
  obtain ⟨u, w, -, -, -, -, hall⟩ := exists_minimal_pair hdim x
  rcases hall m hm hmx with rfl | rfl <;> rcases hall n hn hnx with rfl | rfl <;>
    first
    | exact absurd rfl hmn
    | exact (hall k hk hkx).imp id id
    | exact (hall k hk hkx).symm

section Topology

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The topological form of `minGraph_isAcyclic_of_orderFixedPointProperty`. -/
theorem minGraph_isAcyclic_of_fixedPointProperty [DimAtMostOneSpace P] [FixedPointProperty P] :
    (minGraph P).IsAcyclic :=
  minGraph_isAcyclic_of_orderFixedPointProperty (dimAtMostOneSpace_iff.mp inferInstance)
    (fixedPointProperty_iff.mp inferInstance)

end Topology

end TopologyByExample.FinitePoset
