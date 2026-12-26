/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.LargeSingle

/-!
# Finite selections and large covers

In Lindelöf spaces the large-output finite selection principles reduce to Menger
selection. For finite unions the row covers by increasing initial unions are first
thinned to prevent repeated choices from collapsing the large output.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.SelectionPrinciples

variable {X : Type} [TopologicalSpace X] [LindelofSpace X] {A B : Set (Set (Set X))}

/-- Every Menger space admits finite selections from large covers yielding a large cover. -/
theorem Menger.sFinite_large (h : Menger X) : SFinite (largeCovers X) (largeCovers X) := by
  intro U hu
  obtain ⟨V, hs, hv, ht⟩ := thin_large hu
  obtain ⟨F, hf, hc⟩ := h.frequently_finite_selections (fun n ↦ (hv n).1)
  have hm (n) := (hf n).trans (hs n)
  let : Nonempty X := (hu 0).1.toIsCover.nonempty_type
  refine ⟨F, hm, isOpenCover_iUnion_selections (fun n ↦ (hu n).1) F hm ?_,
    fun x ↦ infinite_of_frequent ht x ?_⟩
  · intro x
    obtain ⟨n, u, hu, hx⟩ := (hc x).exists
    exact ⟨n, u, hu, hx⟩
  · refine (hc x).mono fun n hn ↦ ?_
    obtain ⟨u, hu, hx⟩ := hn
    exact ⟨u, mem_iUnion.mpr ⟨n, hu⟩, hf n hu, hx⟩

/-- Finite selections from γ-covers yielding ordinary covers suffice for Menger selection. -/
theorem sFinite_gamma_open_iff :
    SFinite (gammaCovers X) (openCovers X) ↔ Menger X := by
  refine ⟨fun h ↦ menger_of_uFinite_open_open ?_, fun h ↦ h.mono (fun _ hu ↦ hu.1) subset_rfl⟩
  apply (uFinite_iff_open (X := X) subset_rfl (fun _ hu ↦ hu.1)).mp
  intro U hu hn
  obtain ⟨F, hf, ho⟩ := h U hu
  refine ⟨F, hf, ⟨range_nonempty _, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨v, hv, hx⟩ := ho.covers x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact ⟨_, mem_range_self n, v, hn, hx⟩
  · rintro ⟨n, he⟩
    exact hn n _ (hf n) he
  · rintro _ ⟨n, rfl⟩
    exact isOpen_sUnion_selection (hu n).1 (hf n)

/-- Finite selection from Λ, Ω or Γ to ordinary or large covers is Menger selection. -/
theorem sFinite_large_iff (hl : gammaCovers X ⊆ A) (hu : A ⊆ largeCovers X)
    (hb : largeCovers X ⊆ B) (ho : B ⊆ openCovers X) : SFinite A B ↔ Menger X :=
  ⟨fun h ↦ sFinite_gamma_open_iff.mp (h.mono hl ho), fun h ↦ h.sFinite_large.mono hu hb⟩

/-- Menger selections can be made to yield a large family of row unions. -/
theorem Menger.uFinite_large (h : Menger X) :
    UFinite (openCovers X) (largeCovers X) := by
  intro U hu hn
  choose u hm hc using fun n ↦ (hu n).exists_enumeration
  let V (n k : ℕ) := ⋃₀ (initialSelection (u n) k : Set (Set X))
  have hv (n) : range (V n) ∈ gammaCovers X :=
    gammaCovers_initial_unions (hu n) (hn n) (hm n) (hc n)
  obtain ⟨W, hs, hw, ht⟩ := thin_gamma hv
  obtain ⟨F, hf, hcov⟩ := h.frequently_finite_selections fun n ↦ (hw n).1
  have hex (n) : ∃ k, V n k ∈ W n ∧ ⋃₀ (F n : Set (Set X)) ⊆ V n k := by
    obtain ⟨b, hb⟩ := exists_bound_finite_subfamily (sUnion_initialSelection_mono (u n))
      (F n) ((hf n).trans (hs n))
    obtain ⟨v, hv, hne⟩ := ((hw n).2.infinite.sdiff ((finite_Iio b).image (V n))).nonempty
    obtain ⟨k, rfl⟩ := hs n hv
    have hb' : b ≤ k := le_of_not_gt fun h ↦ hne (mem_image_of_mem _ h)
    exact ⟨k, hv, hb.trans (sUnion_initialSelection_mono (u n) hb')⟩
  choose k hk he using hex
  have hx (x) : ∃ᶠ n in atTop, x ∈ V n (k n) := (hcov x).mono fun n h ↦ he n h
  refine ⟨fun n ↦ initialSelection (u n) (k n), fun n ↦ initialSelection_subset (hm n) _,
    isOpenCover_range_selection (fun n ↦ (hw n).1) hk (fun x ↦ (hx x).exists),
    fun x ↦ infinite_of_frequent ht x ?_⟩
  exact (hx x).mono fun n h ↦ ⟨_, mem_range_self n, hk n, h⟩

/-- Finite unions from any standard input into ordinary or large covers give Menger. -/
theorem uFinite_large_iff (hl : gammaCovers X ⊆ A) (hu : A ⊆ openCovers X)
    (hb : largeCovers X ⊆ B) (ho : B ⊆ openCovers X) : UFinite A B ↔ Menger X := by
  rw [uFinite_iff_open hl hu]
  exact ⟨fun h ↦ menger_of_uFinite_open_open (h.mono subset_rfl ho),
    fun h ↦ h.uFinite_large.mono subset_rfl hb⟩

end TopologyByExample.SelectionPrinciples
