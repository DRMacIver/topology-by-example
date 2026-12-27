/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailAmbient

/-!
# How a common bound recovers a limit in the subgroup

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I]

theorem above_last (c : I) : above c ⁻¹' {⊤} = tail c := by
  ext t
  rw [mem_preimage, mem_singleton_iff, tail, mem_Ici, above]
  split
  · rename_i h
    exact iff_of_false (ne_top_of_lt h) h.not_ge
  · rename_i h
    exact iff_of_true rfl (le_of_not_gt h)

theorem ambient_clip_mem (c : I) (z : Ambient I) : above c ⁻¹' z.val ∈ span (tails I) := by
  obtain ⟨L, he⟩ := z.mem
  rw [← he]
  clear he
  induction L with
  | nil => exact span_zero
  | cons t L ih =>
    rw [ThinBranch.add, preimage_symmDiff]
    refine span_difference _ (span_contains ?_) _ ih
    rcases t.mem with ht | ⟨a, ha⟩
    · rw [ht, above_last]
      exact mem_range_self _
    rw [← ha, above_tail]
    exact mem_range_self _

/-- Reset all coordinates from c onwards to the endpoint value. -/
def cut (c : I) (z : Ambient I) : Space I := ⟨_, ambient_clip_mem c z⟩

/-- The test on a given set of letters, always including the endpoint. -/
def marked (S : Set I) : Set (WithTop I) := insert ⊤ ((↑) '' S)

theorem approximate {D : Set (Space I)} {z : Ambient I}
    (hz : z ∈ closure (incl I '' D)) {S : Set I} (hs : S.Countable) :
    ∃ x ∈ D, Agree x.val z.val (marked S) := by
  have hc : (marked S).Countable := (hs.image _).insert _
  obtain ⟨_, h, x, hx, rfl⟩ := mem_closure_iff.mp hz _ (box_clopen z hc).isOpen mem_box
  exact ⟨x, hx, h⟩

theorem cut_agree {c : I} {z : Ambient I} {x : Space I} {K : Set (WithTop I)} {S : Set I}
    (h : Agree x.val z.val (marked S)) (he : Settled x.val c)
    (hs : ((↑) ⁻¹' K : Set I) ∩ Iio c ⊆ S) : Agree x.val (cut c z).val K := by
  have ht := h _ (mem_insert _ _)
  intro t hk
  change t ∈ x.val ↔ above c t ∈ z.val
  cases t with
  | top => rw [above_top]; exact ht
  | coe i =>
    rw [above]
    split
    · rename_i hi
      exact h _ (Or.inr (mem_image_of_mem _ (hs ⟨hk, WithTop.coe_lt_coe.mp hi⟩)))
    · rename_i hi
      exact (he _ (WithTop.coe_le_coe.mp (le_of_not_gt hi))).trans ht

end TopologyByExample.OrdinalTail
