/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic

/-!
# Weak compactness by norm approximation

A bounded set in a Banach space is relatively weakly compact when it
can be approximated in norm, to any prescribed accuracy, by some weakly
compact set. In the bidual this follows from closedness of the canonical
image in norm and compactness of balls in the weak-star topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric NormedSpace

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {s : Set E}

/-- Continuous linear maps preserve relative weak compactness. -/
theorem isCompact_weak_closure_image (hc : IsCompact (closure (toWeakSpace ℝ E '' s)))
    (f : E →L[ℝ] F) : IsCompact (closure (toWeakSpace ℝ F '' (f '' s))) := by
  have hi := hc.image (WeakSpace.map f).continuous
  refine hi.of_isClosed_subset isClosed_closure (closure_minimal ?_ hi.isClosed)
  rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
  exact ⟨_, subset_closure (mem_image_of_mem _ hx), rfl⟩

/-- Approximation by weakly compact sets implies relative weak compactness. -/
theorem isCompact_weak_closure_of_approx [CompleteSpace E] (hb : Bornology.IsBounded s)
    (h : ∀ ε : ℝ, 0 < ε → ∃ K : Set E, IsCompact (toWeakSpace ℝ E '' K) ∧
      ∀ x ∈ s, ∃ y ∈ K, ‖x - y‖ ≤ ε) : IsCompact (closure (toWeakSpace ℝ E '' s)) := by
  apply NormedSpace.isCompact_closure_of_isBounded
  · rwa [(toWeakSpace ℝ E).injective.preimage_image]
  intro Φ hΦ
  let J := inclusionInDoubleDualWeak ℝ E
  let L := inclusionInDoubleDualLi ℝ (E := E)
  let W := toWeakSpace ℝ E
  suffices Φ.toStrongDual ∈ range L by
    obtain ⟨x, hx⟩ := this
    exact ⟨W x, congrArg StrongDual.toWeakDual hx⟩
  apply L.isometry.isClosedEmbedding.isClosed_range.closure_subset
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨K, hc, hk⟩ := h _ (half_pos hε)
  let P (z : WeakSpace ℝ E × WeakDual ℝ (StrongDual ℝ E)) := J z.1 + z.2
  have hp : Continuous P := (J.continuous.comp continuous_fst).add continuous_snd
  have hP := ((hc.prod (WeakDual.isCompact_closedBall 0 (ε / 2))).image hp).isClosed
  have hs : J '' (W '' s) ⊆
      P '' ((W '' K) ×ˢ (WeakDual.toStrongDual ⁻¹' closedBall 0 (ε / 2))) := by
    rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    obtain ⟨y, hy, hxy⟩ := hk x hx
    refine ⟨(W y, J (W x) - J (W y)), ⟨mem_image_of_mem _ hy, ?_⟩, add_sub_cancel ..⟩
    change L x - L y ∈ closedBall 0 (ε / 2)
    rwa [mem_closedBall_zero_iff, ← map_sub, LinearIsometry.norm_map]
  obtain ⟨⟨y, ψ⟩, ⟨_, hψ⟩, rfl⟩ := closure_minimal hs hP hΦ
  refine ⟨L (W.symm y), mem_range_self _, ?_⟩
  change dist (L (W.symm y) + ψ.toStrongDual) (L (W.symm y)) < ε
  rw [dist_eq_norm, add_sub_cancel_left]
  exact (mem_closedBall_zero_iff.mp hψ).trans_lt (half_lt_self hε)

end TopologyByExample.Banach
