/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Stable
public import TopologyByExample.Theorems.AlphaSums.Nowhere
import Mathlib.Order.Interval.Finset.Nat

/-!
# Stable selectors from countably many tests

Fix a countable family of sets. In row n thin down to an infinite
part homogeneous for the first n tests. If a transversal of these
parts misses a test, every other transversal meets it only finitely.
For the nowhere dense ideal use the cones above the individual nodes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Timing

private theorem homogeneous (E : ℕ → Set ℕ) {A : Set ℕ} (ha : A.Infinite) (n : ℕ) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ i < n, ∀ a ∈ B, ∀ b ∈ B, a ∈ E i → b ∈ E i := by
  induction n with
  | zero => exact ⟨A, Subset.rfl, ha, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
  | succ n ih =>
    obtain ⟨B, hb, hf, ht⟩ := ih
    by_cases he : (B ∩ E n).Infinite
    · refine ⟨_, inter_subset_left.trans hb, he, fun i hi a ha b hb' hm ↦ ?_⟩
      rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hlt
      · exact hb'.2
      exact ht i hlt a ha.1 b hb'.1 hm
    refine ⟨_, sdiff_subset.trans hb, hf.sdiff (not_infinite.mp he),
      fun i hi a ha b hb' hm ↦ ?_⟩
    rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hlt
    · exact (ha.2 ⟨ha.1, hm⟩).elim
    exact ht i hlt a ha.1 b hb'.1 hm

/-- A countable family detecting smallness by avoidance up to finite
errors suffices for stability. -/
theorem stable_of_tests {I : Set (Set ℕ)} (E : ℕ → Set ℕ)
    (h : ∀ A ∈ I, ∀ B, (∀ i, Disjoint A (E i) → (B ∩ E i).Finite) → B ∈ I) :
    StableSelectors I := by
  intro s hs
  choose t ht hi he using fun n ↦ homogeneous E (hs n) n
  choose g hg using fun n ↦ (hi n).nonempty
  refine ⟨g, t, ht, hi, fun a H ha hh ↦ h _ hh _ fun i hd ↦ ?_⟩
  refine ((finite_Iic i).image a).subset ?_
  rintro _ ⟨⟨n, hn, rfl⟩, hm⟩
  refine ⟨n, mem_Iic.mpr (le_of_not_gt fun hlt ↦ ?_), rfl⟩
  exact disjoint_left.mp hd (mem_image_of_mem g hn) (he n i hlt _ (ha n hn) _ (hg n) hm)

/-- The tree ideal is stable. Extend a witness of avoidance far enough
to miss the finitely many exceptions of the new transversal. -/
theorem stable_nwd (e : ℕ ≃ List ℕ) : StableSelectors (nwd e) := by
  let E i := {n | e i <:+ e n}
  apply stable_of_tests E
  intro A h B hb v
  obtain ⟨w, hw, hm⟩ := h v
  obtain ⟨i, rfl⟩ := e.surjective w
  have hf := hb i (disjoint_left.mpr fun _ ha he ↦ hm _ ha he)
  obtain ⟨t, ht, hn⟩ := (law_nwd e).finite hf (e i)
  exact ⟨t, hw.trans ht, fun j hj he ↦ hn j ⟨hj, ht.trans he⟩ he⟩

end TopologyByExample.Alpha.Timing
