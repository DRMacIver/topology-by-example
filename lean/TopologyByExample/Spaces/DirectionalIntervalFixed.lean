/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCenter
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A fixed point free selfmap

Fold the ordinary interval below its midpoint, and move the central point
of the middle fibre to its left label.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

/-- A triangular contraction of levels towards the midpoint. -/
def ridge (x : ℝ) := 1 / 2 - |x - 1 / 2| / 2

theorem ridge_mem {x : ℝ} (h : x ∈ Icc (0 : ℝ) 1) : ridge x ∈ Ioo (0 : ℝ) 1 := by
  obtain ⟨hx, hx'⟩ := h
  unfold ridge
  rcases le_total x (1 / 2) with e | e
  · rw [abs_of_nonpos (sub_nonpos.mpr e)]
    constructor <;> linarith
  rw [abs_of_nonneg (sub_nonneg.mpr e)]
  constructor <;> linarith

private theorem eq_midpoint {x : ℝ} (h : ridge x = x) : x = 1 / 2 := by
  unfold ridge at h
  rcases le_total x (1 / 2) with e | e
  · rw [abs_of_nonpos (sub_nonpos.mpr e)] at h
    linarith
  rw [abs_of_nonneg (sub_nonneg.mpr e)] at h
  linarith

open Classical in
/-- The fold has ordinary values except at the ordinary midpoint. -/
def fold (p : Space) : Space :=
  if p.val = ordinary (1 / 2) then ⟨left (1 / 2), Or.inl (show (1 / 2 : ℝ) ∈ Ioo 0 1 by
    constructor <;> norm_num)⟩
  else ⟨ordinary (ridge (coord p.val)), Or.inl (ridge_mem (level p).property)⟩

private theorem coord_fold (p : Space) : coord (fold p).val = ridge (coord p.val) := by
  unfold fold
  split_ifs with h
  · simp [coord, ridge, h]
  rfl

/-- All coordinates near the exceptional input, apart from that input,
are folded strictly to the left of the midpoint. -/
theorem continuous_fold : Continuous fold := by
  apply continuous_iff_continuousAt.mpr
  intro p
  apply IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr
  apply tendsto_point.mpr
  constructor
  · have hc : Continuous (ridge ∘ coord ∘ (Subtype.val : Space → Point)) := by
      have hr : Continuous ridge := by unfold ridge; fun_prop
      exact hr.comp (continuous_coord.comp continuous_subtypeVal)
    rw [show coord ∘ (Subtype.val ∘ fold) = ridge ∘ coord ∘ Subtype.val from funext coord_fold]
    exact (coord_fold p).symm ▸ hc.tendsto p
  by_cases h : p.val = ordinary (1 / 2)
  · have hp := (tendsto_point.mp (continuous_subtypeVal.tendsto p)).2
    filter_upwards [hp] with q hq
    change (fold q).val ∈ sector (fold p).val
    rw [h] at hq
    simp only [fold, h, ↓reduceIte]
    split_ifs with hq'
    · exact mem_sector _
    have hne : coord q.val ≠ 1 / 2 := hq.resolve_left hq'
    exact Or.inr (show ridge (coord q.val) < 1 / 2 from
      sub_lt_self _ (half_pos (abs_pos.mpr (sub_ne_zero.mpr hne))))
  have hp : ∀ᶠ q : Space in 𝓝 p, q.val ≠ ordinary (1 / 2) :=
    (continuous_subtypeVal.tendsto p).eventually (isOpen_compl_singleton.mem_nhds h)
  filter_upwards [hp] with q hq
  change (fold q).val ∈ sector (fold p).val
  simp only [fold, h, hq, ↓reduceIte]
  by_cases e : ridge (coord q.val) = ridge (coord p.val)
  · rw [e]
    exact mem_sector _
  exact Or.inr e

/-- The only candidate fixed level has its ordinary point moved to the left label. -/
theorem fold_ne (p : Space) : fold p ≠ p := by
  intro he
  have hm := eq_midpoint ((coord_fold p).symm.trans (congrArg (fun z : Space ↦ coord z.val) he))
  have hv := congrArg Subtype.val he
  unfold fold at hv
  split_ifs at hv with h
  · simp [h] at hv
  have hk : ridge (coord p.val) = 1 / 2 := by simp [hm, ridge]
  exact h (hv.symm.trans (congrArg ordinary hk))

/-- Every nonempty power admits a fixed point free continuous selfmap. -/
theorem not_fixedPoint (ι : Type*) [Nonempty ι] : ¬FixedPointProperty (ι → Space) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  obtain ⟨x, hx⟩ := h.out (fun x i ↦ fold (x i))
    (continuous_pi fun i ↦ continuous_fold.comp (continuous_apply i))
  exact fold_ne _ (congrFun hx i)

end TopologyByExample.DirectionalInterval
