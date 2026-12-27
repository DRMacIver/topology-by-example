/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Colour

/-!
# Refining descending sequences of uncountable sets

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Order Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne

open Filter

private theorem uniform_tower {α : Type*} (A : ℕ → Set α) (ha : Antitone A)
    (hu : ∀ n, ¬ (A n).Countable) :
    ∃ D : Ultrafilter α, (∀ n, A n ∈ D) ∧ ∀ s ∈ D, ¬ (s : Set α).Countable := by
  let l : Filter α := {
    sets := {s | ∃ n, (A n \ s).Countable}
    univ_sets := ⟨0, by simp⟩
    sets_of_superset := by
      rintro s t ⟨n, hn⟩ h
      exact ⟨n, hn.mono (sdiff_subset_sdiff (Subset.refl _) h)⟩
    inter_sets := by
      rintro s t ⟨n, hn⟩ ⟨m, hm⟩
      refine ⟨max n m, (hn.union hm).mono fun x hx ↦ ?_⟩
      by_cases h : x ∈ s
      · exact .inr ⟨ha (le_max_right ..) hx.1, fun ht ↦ hx.2 ⟨h, ht⟩⟩
      exact .inl ⟨ha (le_max_left ..) hx.1, h⟩ }
  have : l.NeBot := by
    rw [neBot_iff, ne_eq, ← empty_mem_iff_bot]
    rintro ⟨n, h⟩
    exact hu n (by simpa using h)
  refine ⟨Ultrafilter.of l, fun n ↦ Ultrafilter.of_le l (show A n ∈ l from
    ⟨n, by simp⟩), fun s hs hc ↦ ?_⟩
  have h : sᶜ ∈ l := ⟨0, hc.mono fun _ h ↦ not_not.mp h.2⟩
  exact (Ultrafilter.of l).nonempty_of_mem (inter_mem hs (Ultrafilter.of_le l h)) |>.elim
    fun _ hx ↦ hx.2 hx.1

/-- Escape refines any decreasing sequence of uncountable sets along a labelling.
If the labels concentrate on a bounded set, keep just those labels. -/
theorem Escape.refine {T : I → Set I} (ht : Escape T)
    {α : Type*} (A : ℕ → Set α) (ha : Antitone A) (hu : ∀ n, ¬ (A n).Countable)
    (f : α → I) :
    ∃ B : ℕ → Set α, Antitone B ∧ (∀ n, B n ⊆ A n) ∧
      (∀ n, ¬ (B n).Countable) ∧ ∃ δ : I, ∀ b, ∃ n, ∀ x ∈ B n, f x ∈ T b → f x < δ := by
  classical
  obtain ⟨D, hd, hd'⟩ := uniform_tower A ha hu
  have he : ∃ U : ℕ → Set I, (∀ n, U n ∈ D.map f) ∧
      ∃ δ : I, ∀ b, ∃ n, ∀ i ∈ U n, i ∈ T b → i < δ := by
    by_cases h : ∀ s ∈ D.map f, ¬ (s : Set I).Countable
    · obtain ⟨U, hU, hU'⟩ := ht _ h
      refine ⟨U, hU, Classical.arbitrary _, fun b ↦ ?_⟩
      obtain ⟨n, hn⟩ := hU' b
      exact ⟨n, fun _ hi hi' ↦ (disjoint_left.mp hn hi hi').elim⟩
    push Not at h
    obtain ⟨s, hs, hc⟩ := h
    obtain ⟨δ, hδ⟩ := OrdinalCombinatorics.exists_bound_of_countable hc
    exact ⟨fun _ ↦ s, fun _ ↦ hs, δ, fun _ ↦ ⟨0, fun _ hi _ ↦ hδ hi⟩⟩
  obtain ⟨U, hU, δ, he⟩ := he
  let B (n : ℕ) := A n ∩ ⋂ j ∈ Iic n, f ⁻¹' U j
  refine ⟨B, fun n m h ↦ inter_subset_inter (ha h) (biInter_subset_biInter_left
    (Iic_subset_Iic.mpr h)), fun _ ↦ inter_subset_left, fun n ↦ hd' _ (inter_mem (hd n)
      ((biInter_mem (finite_Iic n)).mpr fun j _ ↦ hU j)), δ, fun b ↦ ?_⟩
  obtain ⟨n, hn⟩ := he b
  exact ⟨n, fun _ hx ↦ hn _ (mem_iInter₂.mp hx.2 n self_mem_Iic)⟩

end TopologyByExample.CompactHausdorff
