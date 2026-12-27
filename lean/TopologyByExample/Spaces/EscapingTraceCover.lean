/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceInstall

/-!
# Meeting an infinite set of integers

If the old family misses a designated infinite set almost everywhere,
choose half of an appropriate subsequence to meet it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces Function

variable {X I : Type} [DecidableEq I] {B : I → Set X} {A S F : I → Set ℕ}
  {p : I → Ultrafilter X} {D J : Set I} {i : I}

theorem Aligned.addSet [Nonempty X] (h : Aligned B A F p D J) (hc : D.Countable)
    (hi : i ∉ J) (hs : Covered S F J) :
    ∃ (E : Set ℕ) (q : Ultrafilter X),
      Aligned B A (update F i E) (update p i q) D (insert i J) ∧
      Covered S (update F i E) (insert i J) := by
  by_cases hh : (S i).Infinite ∧ ∀ j ∈ J, (F j ∩ S i).Finite
  · obtain ⟨r, q, hr, hr', hd⟩ := select h.represents hc hh.1
    let E := range (fun k ↦ r (2 * k))
    have hE : E ⊆ S i := by
      rintro _ ⟨k, rfl⟩
      exact hr' _
    have he : E.Infinite := by
      apply infinite_range_of_injective
      intro k l hkl
      have : 2 * k = 2 * l := hr.injective hkl
      omega
    refine ⟨E, q, h.install (fun j hj ↦ (hh.2 j hj).subset (inter_subset_inter_right _ hE))
      ?_ (h.fresh hh.2 hr hr' hd), hs.install hi (fun _ ↦ Or.inl ?_)⟩
    · intro j hj
      obtain ⟨K, hK⟩ := eventually_atTop.mp (hd j hj)
      filter_upwards [eventually_ge_atTop (r K)] with n hn
      rintro ⟨k, rfl⟩
      exact hK _ (hr.le_iff_le.mp hn)
    exact he.mono fun n hn ↦ ⟨hn, hE hn⟩
  refine ⟨∅, p i, h.install (fun _ _ ↦ finite_empty.inter_of_right _) ?_ ?_,
    hs.install hi (fun ha ↦ Or.inr ?_)⟩
  · exact fun _ _ ↦ Eventually.of_forall fun _ hn ↦ (notMem_empty _ hn).elim
  · intro T ht ht' L hl hl' x m
    obtain ⟨n, hn, hx, ha⟩ := h.repeats _ ht ht' _ hl hl' x m
    exact ⟨n, hn, hx, notMem_empty _, ha⟩
  by_contra! h'
  exact hh ⟨ha, h'⟩

end TopologyByExample.EscapingTraces
