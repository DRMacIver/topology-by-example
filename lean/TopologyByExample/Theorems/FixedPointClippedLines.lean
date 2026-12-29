/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointOnFlats
public import Mathlib.Analysis.Normed.Group.Constructions

/-!
# Clipping exceptional coordinate lines

Only the portions of finitely many exceptional lines meeting
a compact set need to move. Together these portions form a compact
set carried by finitely many one-dimensional flats.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FixedPointIndex

variable {ι : Type}
local notation "V" => (ι → ℝ)

/-- The portions of the coordinate lines through B which lie in D. -/
theorem clipped_lines (i : ι) {B D : Set V} (hb : B.Finite) (hd : IsCompact D) :
    ∃ T : Set V, IsCompact T ∧ OnFlats 1 T ∧ T ⊆ D ∧ (B = ∅ → T = ∅) ∧
      ∀ p ∈ B, ∀ w ∈ D, (∀ j, j ≠ i → w j = p j) → w ∈ T := by
  classical
  let L (p : V) := ⋂ j, ⋂ _ : j ≠ i, {w : V | w j = p j}
  have hc (p : V) : IsClosed (L p) := isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply j) continuous_const
  have hf (p : V) : OnFlats 1 (L p) := by
    let b : V := Pi.single i 1
    refine OnFlats.of_submodule p (M := Submodule.span ℝ {b})
      ((finrank_span_le_ncard _ (by simp)).trans (by simp)) ?_
    intro x hx
    refine Submodule.mem_span_singleton.mpr ⟨x i - p i, ?_⟩
    ext j
    by_cases h : j = i
    · simp [h, b]
    have hx' : x j = p j := mem_iInter₂.mp hx j h
    simp [b, h, hx']
  refine ⟨D ∩ ⋃ p ∈ B, L p, hd.inter_right (hb.isClosed_biUnion fun p _ ↦ hc p),
    (OnFlats.biUnion hb fun p _ ↦ hf p).mono inter_subset_right, inter_subset_left,
    fun h ↦ by simp [h], fun p hp w hw he ↦ ?_⟩
  exact ⟨hw, mem_iUnion₂.mpr ⟨p, hp, mem_iInter₂.mpr he⟩⟩

end TopologyByExample.FixedPointIndex
