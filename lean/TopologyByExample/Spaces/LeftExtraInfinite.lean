/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraDenseOpen
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Infinite covering dimension of the thin deletion lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule}

/-- Any open shrinking of a suitable finite cover has a point in
every member of the shrinking. -/
theorem full_order (hi : Thin I) (m : ℕ) [NeZero m] :
    ∃ U : Fin m → Set (Line I), (∀ i, IsOpen (U i)) ∧ (⋃ i, U i) = univ ∧
      ∀ V : Fin m → Set (Line I), (∀ i, IsOpen (V i)) → (∀ i, V i ⊆ U i) →
        (⋃ i, V i) = univ → ∃ x, ∀ i, x ∈ V i := by
  obtain ⟨A, W, ha, hw, hd, h⟩ := layers m
  let T (i : Fin m) := ⋃ j ∈ ({i} : Set (Fin m))ᶜ, W j
  let U (i) := ((val : Line I → ℝ) ⁻¹' T i)ᶜ
  have he (i) : W i ⊆ val '' U i := by
    intro t ht
    refine ⟨⟨t⟩, ?_, rfl⟩
    intro hm
    obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (show t ∈ T i from hm)
    exact disjoint_left.mp (hd (show j ≠ i from hj)) hj' ht
  have ht (i) : RightGaps (T i) :=
    ha.mono (iUnion₂_subset fun j _ ↦ hw j)
  refine ⟨U, fun i ↦ ((ht i).closed I).isOpen_compl, eq_univ_of_forall ?_, ?_⟩
  · intro x
    by_cases e : ∃ i, x.val ∈ W i
    · obtain ⟨i, hi'⟩ := e
      obtain ⟨z, hz, he'⟩ := he i hi'
      exact mem_iUnion.mpr ⟨i, (Line.ext he' : z = x) ▸ hz⟩
    refine mem_iUnion.mpr ⟨0, ?_⟩
    intro hm
    obtain ⟨i, _, hi'⟩ := mem_iUnion₂.mp (show x.val ∈ T 0 from hm)
    exact e ⟨i, hi'⟩
  intro V ho hs hu
  have hv (i) : W i ⊆ val '' V i := by
    intro t ht'
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show (⟨t⟩ : Line I) ∈ ⋃ i, V i from
      hu.symm ▸ mem_univ _)
    by_cases he' : i = j
    · exact ⟨⟨t⟩, he'.symm ▸ hj, rfl⟩
    exact (hs j hj (show t ∈ T j from mem_iUnion₂.mpr ⟨i, he', ht'⟩)).elim
  obtain ⟨t, _, ht'⟩ := h _ (fun _ ↦ isOpen_interior)
    (fun i ↦ (hv i).trans (open_envelope hi (ho i)))
  exact meet_envelopes ht'

theorem not_finite_dimensional (hi : Thin I) : ¬FiniteDimensionalSpace (Line I) := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  obtain ⟨U, hu, hs, hU⟩ := full_order hi (n + 2)
  obtain ⟨V, hv, ht, hc, he⟩ := hn _ U hu hs
  obtain ⟨x, hx⟩ := hU V hv ht hc
  have h' := he x
  rw [show {i | x ∈ V i} = univ from eq_univ_of_forall hx, ncard_univ,
    Nat.card_fin] at h'
  lia

end TopologyByExample.LeftDeletion.Line
