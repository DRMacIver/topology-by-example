/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceSmall
public import TopologyByExample.Spaces.MooreTraceBasis

/-!
# Size and weight of integer extensions

Each infinite upper bound on weight is preserved. The underlying set is
the disjoint sum of the old space and the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem size : #M.Space = #X + ℵ₀ := by
  let e : M.Space ≃ X ⊕ ℕ := {
    toFun := fun p ↦ match p with
      | old x => Sum.inl x
      | added n => Sum.inr n
    invFun := Sum.elim old added
    left_inv := by rintro (x | n) <;> rfl
    right_inv := by rintro (x | n) <;> rfl }
  rw [mk_congr e, mk_sum, lift_id, lift_id, mk_nat]

theorem weight_iff {κ : Cardinal} (hk : ℵ₀ ≤ κ) :
    (∃ B : Set (Set M.Space), IsTopologicalBasis B ∧ #B ≤ κ) ↔
    ∃ D : Set (Set X), IsTopologicalBasis D ∧ #D ≤ κ := by
  constructor
  · rintro ⟨B, hb, hs⟩
    exact ⟨_, M.embedding.isEmbedding.isInducing.isTopologicalBasis hb, mk_image_le.trans hs⟩
  rintro ⟨D, hd, hs⟩
  obtain ⟨E, he, hE, hc⟩ := small_subfamily hd hs hk M.basis
  refine ⟨_, liftBasis he hE, (mk_union_le _ _).trans (add_le_of_le hk
    (mk_range_le.trans ?_) (mk_range_le.trans ?_))⟩
  · rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_le_of_le hk hc hk
  rwa [mk_nat]

end TopologyByExample.MooreTraces.Data
