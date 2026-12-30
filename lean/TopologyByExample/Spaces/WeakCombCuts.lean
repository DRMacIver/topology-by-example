/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakComb
public import TopologyByExample.Theorems.CutPoints

/-!
# Cutting the weak comb

Each point is the unique point on one level of a continuous real
coordinate taking values on both sides of that level. At a point
of the spine the coordinate folds any attached tooth to the right.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample.WeakComb

/-- The spine coordinate, folded upwards along a tooth attached at `a`. -/
private def onSpine (a : ℝ) : WeakComb → ℝ
  | spine x => x
  | branch n t _ => if mark n = a then a + |t| else mark n

private theorem onSpine_continuous (a : ℝ) : Continuous (onSpine a) := by
  refine continuous_iff.mpr ⟨continuous_id, fun n ↦ ?_⟩
  have he : onSpine a ∘ hair n = fun t ↦ if mark n = a then a + |t| else mark n := by
    funext t
    by_cases ht : t = 0
    · simp [ht, onSpine]
    rw [comp_apply, hair_ne ht]
    rfl
  rw [he]
  by_cases h : mark n = a
  · simp only [ite_eq_left h]
    exact continuous_const.add continuous_id.abs
  · simp only [ite_eq_right h]
    exact continuous_const

/-- The signed coordinate on the tooth `n`, extended by zero. -/
private def onTooth (n : ℕ) : WeakComb → ℝ
  | spine _ => 0
  | branch m t _ => if m = n then t else 0

private theorem onTooth_hair (n m : ℕ) (t : ℝ) :
    onTooth n (hair m t) = if m = n then t else 0 := by
  by_cases ht : t = 0
  · simp [ht, onTooth]
  rw [hair_ne ht]
  rfl

private theorem onTooth_continuous (n : ℕ) : Continuous (onTooth n) := by
  refine continuous_iff.mpr ⟨continuous_const, fun m ↦ ?_⟩
  by_cases h : m = n
  · simp only [comp_def, onTooth_hair, ite_eq_left h]
    exact continuous_id
  · simp only [comp_def, onTooth_hair, ite_eq_right h]
    exact continuous_const

private theorem cut_of_singleton_level {p : WeakComb} {f : WeakComb → ℝ}
    (hf : Continuous f) (hs : Surjective f) (he : ∀ q, f q = f p → q = p) :
    ¬IsPreconnected ({p}ᶜ : Set WeakComb) := by
  intro h
  obtain ⟨a, ha⟩ := hs (f p - 1)
  obtain ⟨b, hb⟩ := hs (f p + 1)
  have hl : f a < f p := ha.trans_lt (sub_lt_self _ zero_lt_one)
  have hr : f p < f b := (lt_add_one _).trans_eq hb.symm
  have h₁ : a ∈ ({p}ᶜ : Set WeakComb) := fun e ↦ hl.ne (congrArg f e)
  have h₂ : b ∈ ({p}ᶜ : Set WeakComb) := fun e ↦ hr.ne' (congrArg f e)
  obtain ⟨q, hq, eq⟩ := h.intermediate_value h₁ h₂ hf.continuousOn ⟨hl.le, hr.le⟩
  exact hq (he q eq)

/-- Every point of the weak comb separates it. -/
theorem cutPointSpace : CutPointSpace WeakComb where
  cut p := by
    cases p with
    | spine a =>
      refine cut_of_singleton_level (onSpine_continuous a) (fun x ↦ ⟨spine x, rfl⟩) ?_
      rintro (x | ⟨n, t, ht⟩)
      · exact fun h ↦ congrArg spine h
      by_cases h : mark n = a
      · simp [onSpine, h, ht]
      · simp [onSpine, h]
    | branch n t ht =>
      refine cut_of_singleton_level (onTooth_continuous n)
        (fun y ↦ ⟨hair n y, by simp [onTooth_hair]⟩) ?_
      rintro (x | ⟨m, s, hs⟩)
      · simp [onTooth, Ne.symm ht]
      by_cases h : m = n
      · subst m
        simp [onTooth]
      · simp [onTooth, h, Ne.symm ht]

end TopologyByExample.WeakComb
