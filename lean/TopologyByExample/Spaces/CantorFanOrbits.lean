/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorFanAction
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import Mathlib.Analysis.SpecialFunctions.Log.Base

/-!
# Three representatives suffice

Bit flips are transitive on each level. By a positive power map
one can carry the midpoint to any interior height. The bottom,
middle and top levels therefore meet all orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.CantorFan

open HomeoGroups (unitIntervalPow)

/-- A positive power fixes the bottom endpoint. -/
theorem power_zero (c : ℝ) (hc : 0 < c) : unitIntervalPow c hc 0 = 0 :=
  Subtype.ext (Real.zero_rpow hc.ne')

/-- A positive power fixes the top endpoint. -/
theorem power_one (c : ℝ) (hc : 0 < c) : unitIntervalPow c hc 1 = 1 :=
  Subtype.ext (Real.one_rpow c)

theorem power_between {t : I} (h0 : t ≠ 0) (h1 : t ≠ 1) :
    ∃ c : ℝ, ∃ hc : 0 < c, unitIntervalPow c hc middle = t := by
  have hp : 0 < t.val := t.property.1.lt_of_ne fun h ↦ h0 (Subtype.ext h.symm)
  have hl : t.val < 1 := t.property.2.lt_of_ne fun h ↦ h1 (Subtype.ext h)
  have hhalf : (0 : ℝ) < 1 / 2 := by norm_num
  have hone : (1 / 2 : ℝ) < 1 := by norm_num
  exact ⟨_, Real.logb_pos_of_base_lt_one hhalf hone hp hl,
    Subtype.ext (Real.rpow_logb hhalf hone.ne hp)⟩

variable (J : Type) (s : Bool)

/-- Joint bit and interval transformations fixing the end heights. -/
def transform (b : J → Bool) (e : I ≃ₜ I) (h0 : e 0 = 0) (h1 : e 1 = 1) : Change J s where
  bits := flips J b
  level := e
  compatible t := by
    rw [width_zero, width_zero, ← h0, ← h1, e.injective.eq_iff, e.injective.eq_iff, h0, h1]

theorem transform_axis (b : J → Bool) (e : I ≃ₜ I) (h0 : e 0 = 0) (h1 : e 1 = 1) (t : I) :
    (transform J s b e h0 h1).act (axis J s t) = join J s (b, e t) := by
  rw [axis, Change.act_join]
  exact congrArg (fun c ↦ join J s (c, e t)) (flips_origin J b)

/-- Bit flips alone move the distinguished point throughout a level. -/
def flip (b : J → Bool) := (transform J s b (Homeomorph.refl _) rfl rfl).act

theorem flip_axis (b : J → Bool) (t : I) :
    flip J s b (axis J s t) = join J s (b, t) :=
  transform_axis J s b (Homeomorph.refl _) rfl rfl t

theorem few : FinitelyManyOrbitsSpace (Space J s) := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  refine ⟨{axis J s 0, axis J s 1, axis J s middle}, by simp, fun x ↦ ?_⟩
  obtain ⟨⟨b, t⟩, rfl⟩ := surjective J s x
  by_cases h0 : t = 0
  · subst t
    exact ⟨_, Or.inl rfl, flip J s b, flip_axis J s b _⟩
  by_cases h1 : t = 1
  · subst t
    exact ⟨_, Or.inr (Or.inl rfl), flip J s b, flip_axis J s b _⟩
  obtain ⟨c, hc, he⟩ := power_between h0 h1
  refine ⟨_, Or.inr (Or.inr rfl),
    (transform J s b _ (power_zero c hc) (power_one c hc)).act, ?_⟩
  rw [transform_axis, he]

theorem flip_injective : Injective (flip J s) := by
  intro b c he
  have hx := DFunLike.congr_fun he (axis J s middle)
  rw [flip_axis, flip_axis] at hx
  exact slice_injective J s (middle_ne s) hx

theorem uncountable [Uncountable J] : ¬CountableHomeomorphismGroup (Space J s) := by
  classical
  rintro ⟨h⟩
  let b (j i : J) : Bool := decide (i = j)
  have hb : Injective b := by
    intro i j he
    simpa [b] using congrFun he i
  exact not_countable ((flip_injective J s).comp hb).countable

end TopologyByExample.CantorFan
