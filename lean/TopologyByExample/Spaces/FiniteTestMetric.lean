/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestSeparation

/-!
# Metrization for a countable set of tests

Exhaust the tests by finite initial segments. This gives both a
development and disjoint expansions of the tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

/-- An increasing sequence of finite lists that exhausts the tests. -/
theorem lists (h : Countable D.I) :
    ∃ E : ℕ → Finset D.I, Monotone E ∧ ∀ J : Finset D.I, ∃ n, J ⊆ E n := by
  classical
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat D.I
  have hc (n : ℕ) : {i | f i ≤ n}.Finite := (finite_Iic n).preimage hf.injOn
  refine ⟨fun n ↦ (hc n).toFinset, ?_, fun J ↦ ?_⟩
  · exact fun n m he _ h ↦ (hc m).mem_toFinset.mpr
      (le_trans ((hc n).mem_toFinset.mp h) he)
  obtain ⟨n, hn⟩ := (J.finite_toSet.image f).bddAbove
  exact ⟨n, fun _ hi ↦ (hc n).mem_toFinset.mpr (hn (mem_image_of_mem f hi))⟩

theorem separates_of_tests (h : Countable D.I) : D.Separates := by
  obtain ⟨E, hm, he⟩ := D.lists h
  choose J hj using D.distinguish
  choose n hn using fun y ↦ he (J y)
  refine ⟨fun y ↦ E (n y), fun y z h ↦ ?_⟩
  rcases le_total (n y) (n z) with hle | hle
  · obtain ⟨i, hi, he⟩ := hj y z h
    exact ⟨i, hn y hi, hm hle (hn y hi), he⟩
  obtain ⟨i, hi, he⟩ := hj z y h.symm
  exact ⟨i, hm hle (hn z hi), hn z hi, he.symm⟩

theorem developable (h : Countable D.I) : Develop.Developable D.Space := by
  obtain ⟨E, hm, he⟩ := D.lists h
  let V (n : ℕ) : D.Space → Set D.Space
    | tip y => D.patch y (E n) n
    | row r => {row r}
  refine ⟨V, ?_, ?_⟩
  · rintro n (y | r)
    · exact ⟨D.patch_open _ _ _, D.mem_patch _ _ _⟩
    exact ⟨D.row_open _, rfl⟩
  rintro (y | r) U hu
  · obtain ⟨W, hs, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨J, k, hj⟩ := D.open_iff.mp ho y hx
    obtain ⟨n, hn⟩ := he J
    refine ⟨max k n, ?_⟩
    rintro (z | r) h
    · obtain rfl : y = z := h
      exact (D.patch_mono _ (hn.trans (hm (le_max_right _ _))) (le_max_left _ _)).trans
        (hj.trans hs)
    cases h
  refine ⟨r.height + 1, ?_⟩
  rintro (z | s) hx
  · exact (Nat.not_succ_le_self _ hx.1).elim
  exact singleton_subset_iff.mpr ((show row r = row s from hx) ▸ mem_of_mem_nhds hu)

theorem metrizable (h : Countable D.I) : MetrizableSpace D.Space := by
  have := D.t2
  have := D.developable h
  have := D.paracompact_iff.mpr (D.separates_of_tests h)
  have := collectionwiseNormalSpace_of_paracompactSpace (X := D.Space)
  exact metrizable_of_collectionwise_developable

end TopologyByExample.FiniteTests.Data
