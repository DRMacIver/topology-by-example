/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MADPCollection

/-!
# Removing unsupported subfamilies while preserving positivity

The splitting argument removes the union of the finitely many members of a
subfamily meeting a tested set infinitely. Almost disjointness preserves
positivity for the ambient family, while the selected subfamily loses all
infinite intersections. A positive diagonal can also be restricted to the
first member of its decreasing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Removing finitely many almost-disjoint family members preserves positivity. -/
theorem Positive.sdiff_sUnion {𝒜 F : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) {S : Set ℕ} (hS : Positive 𝒜 S)
    (hF : F.Finite) (hFA : F ⊆ 𝒜) : Positive 𝒜 (S \ ⋃₀ F) := by
  apply (hS.sdiff hF).mono
  rintro A ⟨hAS, hnot⟩
  refine ⟨hAS.1, ?_⟩
  have hsmall := finite_inter_sUnion h𝒜 hF hFA hAS.1 hnot
  apply (hAS.2.sdiff hsmall).mono
  rintro x ⟨hx, hnot⟩
  exact ⟨hx.1, hx.2, fun h ↦ hnot ⟨hx.1, h⟩⟩

/-- A subfamily failing positivity can be made entirely unsupported on a positive subset. -/
theorem exists_positive_unsupported {𝒜 ℬ : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hBA : ℬ ⊆ 𝒜) {S : Set ℕ}
    (hS : Positive 𝒜 S) (hnot : ¬Positive ℬ S) :
    ∃ T ⊆ S, Positive 𝒜 T ∧ support ℬ T = ∅ := by
  let F := support ℬ S
  have hF : F.Finite := not_infinite.mp hnot
  refine ⟨S \ ⋃₀ F, sdiff_subset,
    hS.sdiff_sUnion h𝒜 hF (fun _ h ↦ hBA h.1), ?_⟩
  apply eq_empty_iff_forall_notMem.mpr
  intro A hA
  have hAF : A ∈ F := support_mono sdiff_subset hA
  apply hA.2
  have he : A ∩ (S \ ⋃₀ F) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨hxA, _, hx⟩
    exact hx (mem_sUnion.mpr ⟨A, hAF, hxA⟩)
  exact he ▸ finite_empty

/-- The positive pseudointersection can lie inside the sequence's first set. -/
theorem PositivePCollection.exists_subset_first {𝒜 : Set (Set ℕ)}
    (h𝒜 : PositivePCollection 𝒜) {Q : ℕ → Set ℕ} (hQ : Antitone Q)
    (hpos : ∀ n, Positive 𝒜 (Q n)) :
    ∃ S ⊆ Q 0, Positive 𝒜 S ∧ ∀ n, S ⊆* Q n := by
  obtain ⟨S, hS, hSQ⟩ := h𝒜 Q hQ hpos
  have hSinter : S ⊆* S ∩ Q 0 := by
    exact (hSQ 0).subset (by rintro x ⟨hxS, hx⟩; exact ⟨hxS, fun h ↦ hx ⟨hxS, h⟩⟩)
  exact ⟨S ∩ Q 0, inter_subset_right, hS.mono_almost hSinter,
    fun n ↦ AlmostSubset.subset_trans inter_subset_left (hSQ n)⟩

/-- Every ambient-positive subset of a fixed set is positive for the selected subfamily. -/
def Captures (𝒜 ℬ : Set (Set ℕ)) (T : Set ℕ) : Prop :=
  ∀ S ⊆ T, Positive 𝒜 S → Positive ℬ S

/-- A capturing property persists on smaller underlying sets. -/
theorem Captures.mono {𝒜 ℬ : Set (Set ℕ)} {S T : Set ℕ}
    (h : Captures 𝒜 ℬ T) (hST : S ⊆ T) : Captures 𝒜 ℬ S :=
  fun _ hU hpos ↦ h _ (hU.trans hST) hpos

/-- Every family captures itself on each set. -/
theorem captures_self (𝒜 : Set (Set ℕ)) (T : Set ℕ) : Captures 𝒜 𝒜 T :=
  fun _ _ h ↦ h

end TopologyByExample.MADSlicing
