/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailBasic
public import TopologyByExample.Spaces.ThinBranchMatch

/-!
# Matching an arbitrary group element to a finite list of recorded starts

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] {C : Set I}

/-- All finite sums of tails at recorded positions or cofinal seed positions. -/
def prepared (C : Set I) (K : Set (WithTop I)) :=
  {x : Space I | x.val ∈ span (tail '' (C ∪ (↑) ⁻¹' K))}

theorem prepared_countable (hc : C.Countable) {K : Set (WithTop I)} (hk : K.Countable) :
    (prepared C K).Countable :=
  Set.MapsTo.countable_of_injOn (f := Row.val) (fun _ h ↦ h)
    (fun _ _ _ _ he ↦ Row.ext he)
    (span_small ((hc.union (hk.preimage WithTop.coe_injective)).image _))

theorem prepared_mono : Monotone (prepared C) :=
  fun _ _ h _ hx ↦ span_mono
    (image_mono (union_subset_union_right _ (preimage_mono h))) hx

variable [WellFoundedLT I] {K : ℕ → Set (WithTop I)}

theorem prepared_tail (hc : ∀ i : I, ∃ b ∈ C, i ≤ b) (a : I) :
    ∃ b, (∃ n, point b ∈ prepared C (K n)) ∧ Agree (tail b) (tail a) (⋃ n, K n) := by
  let S := {i | a ≤ i ∧ (i ∈ C ∨ (i : WithTop I) ∈ ⋃ n, K n)}
  obtain ⟨j, hj, ha⟩ := hc a
  have hs : S.Nonempty := ⟨j, ha, Or.inl hj⟩
  let b := wellFounded_lt.min S hs
  have hb : b ∈ S := wellFounded_lt.min_mem S hs
  refine ⟨b, ?_, fun i hi ↦ ?_⟩
  · obtain h | h := hb.2
    · exact ⟨0, span_contains (mem_image_of_mem _ (Or.inl h))⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact ⟨n, span_contains (mem_image_of_mem _ (Or.inr hn))⟩
  cases i with
  | top => exact iff_of_true (top_mem_tail _) (top_mem_tail _)
  | coe i =>
    rw [mem_tail, mem_tail]
    exact ⟨hb.1.trans, fun h ↦ le_of_not_gt
      (wellFounded_lt.not_lt_min S (show i ∈ S from ⟨h, Or.inr hi⟩))⟩

theorem prepared_match (hc : ∀ i : I, ∃ b ∈ C, i ≤ b) (hm : Monotone K) (x : Space I) :
    ∃ y ∈ ⋃ n, prepared C (K n), Agree y.val x.val (⋃ n, K n) := by
  obtain ⟨L, rfl⟩ := sumPoint_surjective x
  induction L with
  | nil => exact ⟨1, mem_iUnion.mpr ⟨0, span_zero⟩, Agree.refl⟩
  | cons t L ih =>
    obtain ⟨a, ha⟩ := t.mem
    obtain ⟨b, ⟨m, hb⟩, he⟩ := prepared_tail (K := K) hc a
    obtain ⟨y, hy, hh⟩ := ih
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    refine ⟨point b * y, mem_iUnion.mpr ⟨max m n, ?_⟩, fun i hi ↦ ?_⟩
    · have h₁ := prepared_mono (hm (le_max_left m n)) hb
      have h₂ := prepared_mono (hm (le_max_right m n)) hn
      exact span_difference _ h₁ _ h₂
    change i ∈ tail b ∆ y.val ↔ i ∈ t.val ∆ (sumPoint L).val
    rw [← ha, mem_symmDiff, mem_symmDiff, he _ hi, hh _ hi]

end TopologyByExample.OrdinalTail
