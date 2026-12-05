/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenCorrespondence
public import TopologyByExample.Theorems.ClopenHomeomorphism
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.ClopenBox

/-!
# Finite clopen splitting for relative Cantor homeomorphisms

Compact prescribed positive and negative sets can be separated by clopens.
If their union lies in a closed nowhere-dense set, any nonempty clopen atom
can be split while respecting both prescriptions and retaining both sides.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]

/-- A compact set can be enclosed in a clopen set avoiding a disjoint closed set. -/
theorem exists_clopen_superset_avoiding {L N : Set X} (hL : IsCompact L)
    (hN : IsClosed N) (hLN : Disjoint L N) :
    ∃ V : Clopens X, L ⊆ V ∧ Disjoint (V : Set X) N := by
  classical
  have hp (x : L) : ∃ V : Clopens X, x.val ∈ V ∧ (V : Set X) ⊆ Nᶜ := by
    obtain ⟨V, hV, hxV, hVN⟩ := exists_isClopen_mem_of_isOpen hN.isOpen_compl
      (disjoint_left.mp hLN x.property)
    exact ⟨⟨V, hV⟩, hxV, hVN⟩
  choose V hxV hVN using hp
  obtain ⟨A, hA⟩ := hL.elim_finite_subcover (fun x : L ↦ (V x : Set X))
    (fun x ↦ (V x).isOpen) (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩)
  let W : Set X := ⋃ x ∈ A, (V x : Set X)
  have hW : IsClopen W := isClopen_biUnion_finset fun x _ ↦ (V x).isClopen
  refine ⟨⟨W, hW⟩, hA, disjoint_left.mpr ?_⟩
  intro x hx hxN
  obtain ⟨a, _, hxa⟩ := mem_iUnion₂.mp hx
  exact hVN a hxa hxN

omit [ZeroDimensionalSpace X] in
/-- A nonempty open set in a perfect space has two distinct points. -/
theorem exists_two_points_open [PerfectSpace X] {U : Set X}
    (hU : IsOpen U) (hUn : U.Nonempty) :
    ∃ a ∈ U, ∃ b ∈ U, a ≠ b := by
  obtain ⟨a, ha⟩ := hUn
  obtain ⟨b, hb, hba⟩ := (preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := X)))
    a (mem_univ a) U (hU.mem_nhds ha)
  exact ⟨a, ha, b, hb.1, hba.symm⟩

/-- Prescriptions inside a thin closed set extend to a nontrivial split of a clopen atom. -/
theorem exists_clopen_split [T2Space X] [PerfectSpace X]
    {C : Clopens X} {F L N : Set X} (hCn : (C : Set X).Nonempty)
    (hFc : IsClosed F) (hF : IsNowhereDense F)
    (hLc : IsCompact L) (hNc : IsCompact N) (hLC : L ⊆ C)
    (hLF : L ⊆ F) (hNF : N ⊆ F) (hLN : Disjoint L N) :
    ∃ V : Clopens X, (V : Set X) ⊆ C ∧ L ⊆ V ∧ Disjoint (V : Set X) N ∧
      (V : Set X).Nonempty ∧ ((C : Set X) ∩ (V : Set X)ᶜ).Nonempty := by
  have hd : Dense Fᶜ := (isClosed_isNowhereDense_iff_compl.mp ⟨hFc, hF⟩).2
  have hne : ((C : Set X) ∩ Fᶜ).Nonempty := hd.inter_open_nonempty C C.isOpen hCn
  obtain ⟨a, ha, b, hb, hab⟩ := exists_two_points_open (C.isOpen.inter hFc.isOpen_compl) hne
  have hdis : Disjoint (L ∪ {a}) (N ∪ {b}) := by
    refine disjoint_left.mpr ?_
    rintro x (hx | hx) (hy | hy)
    · exact disjoint_left.mp hLN hx hy
    · exact hb.2 (mem_singleton_iff.mp hy ▸ hLF hx)
    · exact ha.2 (mem_singleton_iff.mp hx ▸ hNF hy)
    · exact hab ((mem_singleton_iff.mp hx).symm.trans (mem_singleton_iff.mp hy))
  obtain ⟨V, hLV, hVN⟩ := exists_clopen_superset_avoiding
    (hLc.union isCompact_singleton) (hNc.isClosed.union isClosed_singleton) hdis
  refine ⟨V ⊓ C, inter_subset_right, ?_, ?_, ?_, ?_⟩
  · intro x hx
    exact ⟨hLV (Or.inl hx), hLC hx⟩
  · exact hVN.mono inter_subset_left subset_union_left
  · exact ⟨a, hLV (Or.inr rfl), ha.1⟩
  · refine ⟨b, hb.1, ?_⟩
    intro hbV
    exact disjoint_left.mp hVN hbV.1 (Or.inr rfl)

omit [ZeroDimensionalSpace X] in
/-- A signature fibre of a finite clopen family is itself clopen. -/
theorem isClopen_fibre_finite {ι : Type*} [Finite ι] (A : ι → Clopens X) (t : ι → Bool) :
    IsClopen (ClopenPatterns.fibre A t) := by
  rw [ClopenPatterns.fibre_eq_iInter]
  exact isClopen_iInter_of_finite fun i ↦ (ClopenPatterns.literal A (i, t i)).isClopen

end TopologyByExample.Conj5CantorHomeomorph
