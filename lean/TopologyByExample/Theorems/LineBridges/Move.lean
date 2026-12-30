/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Pattern

/-!
# Translations preserving the family of marked rows

A translation taking every offset to another offset extends to
an open embedding. For a nonzero shift it has no fixed point,
even on the bridges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

variable {I : Type} (P : Pattern I)

/-- Extend a translation of the real line by relabelling the bridges. -/
def move (t : ℝ) (u : I → I) : P.Space → P.Space :=
  Sum.elim (fun y ↦ P.rows.base (t + y)) (fun b ↦ P.rows.joint (u b.1, b.2))

variable {t : ℝ} {u : I → I} (hu : ∀ i, P.offset (u i) = t + P.offset i)

include hu in
private theorem move_chart (b : I × ℕ) (x : ℝ) :
    t + P.rows.chart b x = P.rows.chart (u b.1, b.2) x := by
  simp only [P.chart, hu, add_assoc]

include hu in
theorem move_cross (b : I × ℕ) :
    P.move t u ∘ P.rows.cross b = P.rows.cross (u b.1, b.2) := by
  funext x
  rw [comp_apply]
  rcases lt_trichotomy x 0 with h | rfl | h
  · rw [P.rows.left b h, P.rows.left _ h]
    exact congrArg P.rows.base (P.move_chart hu b x)
  · rw [P.rows.cross_zero, P.rows.cross_zero]
    rfl
  rw [P.rows.right b h, P.rows.right _ h]
  exact congrArg P.rows.base (P.move_chart hu (step b) x)

include hu in
theorem move_nhds (z : P.Space) : map (P.move t u) (𝓝 z) = 𝓝 (P.move t u z) := by
  rcases z with x | ⟨i, n⟩
  · change map _ (𝓝 (P.rows.base x)) = 𝓝 (P.rows.base (t + x))
    rw [← P.rows.open_base.map_nhds_eq, map_map]
    change map (P.rows.base ∘ Homeomorph.addLeft t) _ = _
    rw [← map_map, (Homeomorph.addLeft t).map_nhds_eq, P.rows.open_base.map_nhds_eq]
    rfl
  change map _ (𝓝 (P.rows.joint (i, n))) = 𝓝 (P.rows.joint (u i, n))
  rw [← P.rows.cross_zero, ← P.rows.map_cross, map_map, P.move_cross hu,
    P.rows.map_cross, P.rows.cross_zero]

include hu in
theorem move_open : IsOpenEmbedding (P.move t u) := by
  have hi : Injective u := fun i j he ↦ P.injective (add_left_cancel
    ((hu i).symm.trans ((congrArg P.offset he).trans (hu j))))
  refine .of_continuous_injective_isOpenMap
    (continuous_iff_continuousAt.mpr fun z ↦ (P.move_nhds hu z).le) ?_
    (isOpenMap_iff_nhds_le.mpr fun z ↦ (P.move_nhds hu z).ge)
  rintro (x | ⟨i, m⟩) (y | ⟨j, n⟩) he
  · exact congrArg P.rows.base (add_left_cancel (P.rows.base_injective he))
  · cases he
  · cases he
  exact congrArg P.rows.joint (Prod.ext (hi (Prod.mk.inj (P.rows.joint_injective he)).1)
    (Prod.mk.inj (P.rows.joint_injective he)).2)

include hu in
theorem no_fixed_point (ht : t ≠ 0) (z : P.Space) : P.move t u z ≠ z := by
  rcases z with x | ⟨i, n⟩
  · exact fun he ↦ ht (add_right_cancel ((P.rows.base_injective he).trans (zero_add _).symm))
  intro he
  have h : u i = i := congrArg Prod.fst (P.rows.joint_injective he)
  exact ht (add_right_cancel ((hu i).symm.trans ((congrArg P.offset h).trans (zero_add _).symm)))

end Pattern

end TopologyByExample.LineBridges
