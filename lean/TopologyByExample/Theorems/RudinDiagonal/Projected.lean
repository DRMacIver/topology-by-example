/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle028
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Countable metacompactness from projected closed sets

A continuous map can be used to handle a decreasing sequence of closed
sets with empty intersection if the common limit points of their images
pull back to a Lindelöf set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem regroup {G : ℕ → Set X} (hm : Monotone G)
    {D : Set (Set X)} (hc : D.Countable) (hd : ∀ s ∈ D, IsClosed s ∧ ∃ n, s ⊆ G n)
    (hu : ∀ x, ∃ s ∈ D, x ∈ s) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ := by
  obtain ⟨A, hA⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have ha (k : ℕ) : IsClosed (A k) ∧ ∃ n, A k ⊆ G n := by
    have h : A k ∈ insert (∅ : Set X) D := hA.symm ▸ mem_range_self k
    rcases h with h | h
    · rw [h]
      exact ⟨isClosed_empty, 0, empty_subset _⟩
    exact hd _ h
  let J (n : ℕ) := {k ∈ Iic n | A k ⊆ G n}
  refine ⟨fun n ↦ ⋃ k ∈ J n, A k, fun n ↦ ?_, fun n ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · exact ((finite_Iic n).subset (show J n ⊆ Iic n from sep_subset _ _)).isClosed_biUnion
      fun k _ ↦ (ha k).1
  · exact iUnion₂_subset fun _ hk ↦ hk.2
  obtain ⟨s, hs, hx⟩ := hu x
  obtain ⟨k, rfl⟩ := (show s ∈ range A by rw [← hA]; exact mem_insert_of_mem _ hs)
  obtain ⟨m, hm'⟩ := (ha k).2
  exact mem_iUnion.mpr ⟨max k m, mem_iUnion₂.mpr
    ⟨k, ⟨mem_Iic.mpr (le_max_left _ _), hm'.trans (hm (le_max_right _ _))⟩, hx⟩⟩

/-- A regular space mapping continuously to a perfectly normal space is
countably metacompact if every decreasing sequence of closed sets with empty
intersection has a Lindelöf inverse image of the intersection of the closures
of its images. -/
theorem countably_metacompact [RegularSpace X] [PerfectlyNormalSpace Y]
    {f : X → Y} (hf : Continuous f)
    (hl : ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F → ⋂ n, F n = ∅ →
      IsLindelof (f ⁻¹' ⋂ n, closure (f '' F n))) : CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_exists_closed_shrinking
  intro G hm ho hu
  let F (n : ℕ) := (G n)ᶜ
  have he : ⋂ n, F n = ∅ := by simp only [F, ← compl_iUnion, hu, compl_univ]
  have hL := hl F (fun n ↦ (ho n).isClosed_compl) (fun _ _ h ↦ compl_subset_compl.mpr (hm h)) he
  let C := {s : Set X | IsClosed s ∧ ∃ n, s ⊆ G n}
  obtain ⟨A, hA, hc, hcov⟩ := hL.elim_countable_subcover_image
    (b := C) (c := interior) (fun _ _ ↦ isOpen_interior) (by
      intro x _
      obtain ⟨n, hn⟩ := mem_iUnion.mp (show x ∈ ⋃ n, G n by rw [hu]; trivial)
      obtain ⟨s, hs, hsc, hs'⟩ := exists_mem_nhds_isClosed_subset ((ho n).mem_nhds hn)
      exact mem_iUnion₂.mpr ⟨s, ⟨hsc, n, hs'⟩, mem_interior_iff_mem_nhds.mpr hs⟩)
  choose U hop hU using fun n ↦ (isClosed_closure (s := f '' F n)).isGδ.eq_iInter_nat
  let P (a : ℕ × ℕ) := f ⁻¹' (U a.1 a.2)ᶜ
  refine regroup hm (hc.union (countable_range P)) ?_ ?_
  · rintro s (hs | ⟨⟨n, k⟩, rfl⟩)
    · exact hA hs
    refine ⟨(hop n k).isClosed_compl.preimage hf, n, ?_⟩
    intro x hx
    by_contra h
    have h' : f x ∈ closure (f '' F n) := subset_closure (mem_image_of_mem f h)
    rw [hU] at h'
    exact hx (mem_iInter.mp h' k)
  intro x
  by_cases h : f x ∈ ⋂ n, closure (f '' F n)
  · obtain ⟨s, hs, hx⟩ := mem_iUnion₂.mp (hcov h)
    exact ⟨s, Or.inl hs, interior_subset hx⟩
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr h)
  rw [hU] at hn
  obtain ⟨k, hk⟩ := not_forall.mp (mt mem_iInter.mpr hn)
  exact ⟨P (n, k), Or.inr (mem_range_self _), hk⟩

end TopologyByExample.RudinDiagonal
