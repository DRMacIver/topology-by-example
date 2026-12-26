/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullNormality
import Mathlib.Topology.ShrinkingLemma

/-!
# Finite choices in open covers

An upper semicontinuous choice of a nonempty finite set of cover indices
through each point gives an open point-star refinement. In a normal
paracompact T₁ space these choices can be prescribed independently at
two points. First remove each marked point from all sets whose indices
are not prescribed for it. Shrink a locally finite refinement of the
resulting cover and then restore any missing incidences at the marked
points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

namespace FiniteSelections

variable {X ι : Type*}

/-- A nonempty finite set of indices of members of a cover containing x. -/
structure Choice (U : ι → Set X) (x : X) (S : Set ι) : Prop where
  /-- There is at least one choice. -/
  nonempty : S.Nonempty
  /-- There are finitely many choices. -/
  finite : S.Finite
  /-- All chosen sets contain x. -/
  mem : ∀ i ∈ S, x ∈ U i

/-- A single index always suffices for a choice at one point. -/
theorem exists_choice {U : ι → Set X} (hc : ∀ x, ∃ i, x ∈ U i) (x : X) :
    ∃ S : Set ι, Choice U x S := by
  obtain ⟨i, hi⟩ := hc x
  exact ⟨{i}, singleton_nonempty i, finite_singleton i, by rintro _ rfl; exact hi⟩

universe u

/-- Upper semicontinuous finite choices in every open cover imply full T₄. -/
theorem fullyT4Space {Y : Type u} [TopologicalSpace Y]
    (h : ∀ (I : Type u) (U : I → Set Y), (∀ i, IsOpen (U i)) → (∀ y, ∃ i, y ∈ U i) →
      ∃ L : Y → Set I, (∀ y, Choice U y (L y)) ∧ ∀ D, IsOpen {y | L y ⊆ D}) :
    FullyT4Space Y := by
  refine ⟨fun U ho hc ↦ ?_⟩
  obtain ⟨L, hL, hu⟩ := h U Subtype.val (fun i ↦ ho i i.property) (fun x ↦ by
    obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
    exact ⟨⟨W, hw⟩, hx⟩)
  let V (y : Y) := {z | L z ⊆ L y} ∩ ⋂ i ∈ L y, i.val
  refine ⟨range V, forall_mem_range.mpr fun y ↦
    (hu _).inter ((hL y).finite.isOpen_biInter fun i _ ↦ ho i i.property),
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x,
      show L x ⊆ L x from subset_rfl, mem_iInter₂.mpr (hL x).mem⟩, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := (hL x).nonempty
  refine ⟨i, i.property, ?_⟩
  rintro _ ⟨y, rfl⟩ hx z hz
  exact mem_iInter₂.mp hz.2 i (hx.1 hi)

variable [TopologicalSpace X] [T1Space X]

private theorem open_condition (a : X) (P : Prop) : IsOpen {x : X | x = a → P} := by
  by_cases h : P
  · simp [h]
  · simpa [h, Set.compl_def] using
      (isClosed_singleton (x := a)).isOpen_compl

/-- Prescribe upper semicontinuous finite choices at two distinct points. -/
theorem extend_pair [NormalSpace X] [ParacompactSpace X] (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    {a b : X} (hne : a ≠ b) {A B : Set ι} (ha : Choice U a A) (hb : Choice U b B) :
    ∃ L : X → Set ι, (∀ x, Choice U x (L x)) ∧ L a = A ∧ L b = B ∧
      ∀ D, IsOpen {x | L x ⊆ D} := by
  let V (i : ι) := U i ∩ {x | x = a → i ∈ A} ∩ {x | x = b → i ∈ B}
  have hv (i) : IsOpen (V i) := ((ho i).inter (open_condition a _)).inter (open_condition b _)
  have he : ⋃ i, V i = univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    by_cases h : x = a
    · subst x
      obtain ⟨i, hi⟩ := ha.nonempty
      exact ⟨i, ⟨ha.mem i hi, fun _ ↦ hi⟩, fun h ↦ (hne h).elim⟩
    by_cases h' : x = b
    · subst x
      obtain ⟨i, hi⟩ := hb.nonempty
      exact ⟨i, ⟨hb.mem i hi, fun e ↦ (h e).elim⟩, fun _ ↦ hi⟩
    obtain ⟨i, hi⟩ := hc x
    exact ⟨i, ⟨hi, fun e ↦ (h e).elim⟩, fun e ↦ (h' e).elim⟩
  obtain ⟨W, hw, hew, hf, hs⟩ := precise_refinement V hv he
  obtain ⟨K, hk, hkc, hkw⟩ := exists_iUnion_eq_closed_subset hw hf.point_finite hew
  have hkv (i) := (hkw i).trans (hs i)
  have hlf : LocallyFinite K := hf.subset hkw
  let L (x : X) := {i | x ∈ K i ∨ x = a ∧ i ∈ A ∨ x = b ∧ i ∈ B}
  refine ⟨L, fun x ↦ ?_, ?_, ?_, fun D ↦ ?_⟩
  · obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hk x
    refine ⟨⟨i, Or.inl hi⟩, ((hlf.point_finite x).union (ha.finite.union hb.finite)).subset
      (fun _ h ↦ h.imp id (fun h ↦ h.imp And.right And.right)), ?_⟩
    rintro j (hj | ⟨rfl, hj⟩ | ⟨rfl, hj⟩)
    · exact (hkv j hj).1.1
    · exact ha.mem _ hj
    · exact hb.mem _ hj
  · refine Subset.antisymm ?_ fun i hi ↦ Or.inr (Or.inl ⟨rfl, hi⟩)
    rintro i (hi | ⟨_, hi⟩ | ⟨h, _⟩)
    · exact (hkv i hi).1.2 rfl
    · exact hi
    · exact (hne h).elim
  · refine Subset.antisymm ?_ fun i hi ↦ Or.inr (Or.inr ⟨rfl, hi⟩)
    rintro i (hi | ⟨h, _⟩ | ⟨_, hi⟩)
    · exact (hkv i hi).2 rfl
    · exact (hne h.symm).elim
    · exact hi
  · have heq : {x | L x ⊆ D} = (⋃ i : {i // i ∉ D}, K i.val)ᶜ ∩
        {x | x = a → A ⊆ D} ∩ {x | x = b → B ⊆ D} := by
      ext x
      simp only [L, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_iUnion,
        Subtype.exists, subset_def]
      grind
    rw [heq]
    exact (((hlf.comp_injective Subtype.val_injective).isClosed_iUnion
      (fun i ↦ hkc _)).isOpen_compl.inter (open_condition a _)).inter (open_condition b _)

end FiniteSelections

end TopologyByExample
