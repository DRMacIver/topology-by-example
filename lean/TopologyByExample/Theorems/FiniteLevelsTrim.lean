/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lemmas
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Trimming a small point-finite clopen cover

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.FiniteLevels

open Cardinal

/-- A point-finite clopen refinement indexed by at most ℵ₁ points gives
a sequence of open refinements attaining order one at each point. -/
theorem trim {X I : Type} [TopologicalSpace X] [Nonempty I]
    (h : #I ≤ aleph 1) {U : Set (Set X)} (V : I → Set X)
    (ho : ∀ i, IsClopen (V i)) (hc : ∀ x, ∃ i, x ∈ V i)
    (hf : ∀ x, {i | x ∈ V i}.Finite) (hr : ∀ i, ∃ W ∈ U, V i ⊆ W) :
    ∃ R : ℕ → Set (Set X), (∀ n, OpenRefinement U (R n)) ∧
      ∀ x, ∃ n, {W ∈ R n | x ∈ W}.Subsingleton := by
  classical
  obtain ⟨e⟩ : Nonempty (I ↪ OmegaOne) := h.trans_eq OrdinalCardinalities.omegaOne.symm
  choose f he using fun i ↦ countable_iff_exists_subset_range.mp
    ((OmegaOne.countable_Iio (e i)).preimage e.injective)
  let A (i : I) (m : ℕ) := if e (f i m) < e i then V (f i m) else ∅
  let W (n : ℕ) (i : I) := V i \ ⋃ m ∈ Finset.range n, A i m
  have lowest (x : X) : ∃ i, (∀ n, x ∈ W n i) ∧ ∀ j, x ∈ V j → e i ≤ e j := by
    obtain ⟨i, hi, hmin⟩ := Set.exists_min_image _ e (hf x) (hc x)
    refine ⟨i, fun n ↦ ⟨hi, ?_⟩, fun j hj ↦ hmin j hj⟩
    intro hm
    obtain ⟨m, _, hm⟩ := mem_iUnion₂.mp hm
    unfold A at hm
    split at hm
    · next hlt => exact hlt.not_ge (hmin _ hm)
    exact hm
  refine ⟨fun n ↦ range (W n), fun n ↦ ⟨?_, eq_univ_of_forall ?_, ?_⟩, fun x ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    apply (ho i).isOpen.sdiff
    refine (Finset.range n).finite_toSet.isClosed_biUnion fun m _ ↦ ?_
    dsimp [A]
    split
    · exact (ho _).isClosed
    exact isClosed_empty
  · intro x
    obtain ⟨i, hi, _⟩ := lowest x
    exact mem_sUnion.mpr ⟨_, mem_range_self i, hi n⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨B, hb, hs⟩ := hr i
    exact ⟨B, hb, sdiff_subset.trans hs⟩
  obtain ⟨i, hi, hmin⟩ := lowest x
  have elim (j : I) (hj : x ∈ V j) : ∀ᶠ n in atTop, x ∈ W n j → j = i := by
    by_cases heq : j = i
    · exact Eventually.of_forall fun _ _ ↦ heq
    have hl := lt_of_le_of_ne (hmin j hj) (e.injective.ne (Ne.symm heq))
    obtain ⟨m, hm⟩ := he j (show i ∈ e ⁻¹' Iio (e j) from hl)
    filter_upwards [eventually_gt_atTop m] with n hn hx
    exfalso
    apply hx.2
    refine mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr hn, ?_⟩
    simpa [A, hm, hl] using (hi 0).1
  obtain ⟨n, hn⟩ := ((eventually_all_finite (hf x)).mpr elim).exists
  refine ⟨n, ?_⟩
  rintro _ ⟨⟨j, rfl⟩, hj⟩ _ ⟨⟨l, rfl⟩, hl⟩
  exact congrArg (W n) ((hn j hj.1 hj).trans (hn l hl.1 hl).symm)

end TopologyByExample.FiniteLevels
