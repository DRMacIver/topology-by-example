/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Space
import Mathlib.Tactic.Ring

/-!
# Continuous coordinates for the exact pairing

On interior fibres keep the row display and all positions of the thread,
weighted by a scalar vanishing at the ends. At the ends the remaining
coordinates record the thread up to simultaneous reflection and exchange
of the two ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

/-- A weight vanishing precisely over the two ends. -/
def weight (z : Space) := (parameter (base z)).val * (1 - (parameter (base z)).val)

@[fun_prop] theorem continuous_weight : Continuous weight := by unfold weight; fun_prop

theorem weight_eq_zero {z : Space} : weight z = 0 ↔ base z = left ∨ base z = right := by
  unfold weight
  rw [mul_eq_zero, sub_eq_zero, eq_comm (a := (1 : ℝ)), Set.Icc.coe_eq_zero,
    Set.Icc.coe_eq_one, parameter_zero, parameter_one]

/-- Signed coordinates distinguishing threads at each end. -/
def signed (z : Space) (i : ℕ) : ℝ :=
  (1 - 2 * (parameter (base z)).val) * ((thread i z).val - 1 / 2)

/-- Ambient countable product for the image. -/
abbrev ScreenSpace := ℝ × Screen × (ℕ → ℝ) × (ℕ → ℝ)

/-- A continuous family of coordinates with exactly two points in each fibre. -/
def signal (z : Space) : ScreenSpace :=
  (weight z, fun i j ↦ weight z * display (base z) i j,
    fun i ↦ weight z * (thread i z).val, signed z)

@[fun_prop] theorem continuous_signal : Continuous signal := by
  have hd (i j : ℕ) : Continuous (fun z : Space ↦ display (base z) i j) :=
    (continuous_apply j).comp ((continuous_apply i).comp (continuous_display.comp base.continuous))
  have hs : Continuous signed := by
    apply continuous_pi
    intro i
    unfold signed
    fun_prop
  exact continuous_weight.prodMk ((continuous_pi fun i ↦ continuous_pi fun j ↦
    continuous_weight.mul (hd i j)).prodMk ((continuous_pi fun i ↦ continuous_weight.mul
      (continuous_subtypeVal.comp (thread i).continuous)).prodMk hs))

theorem signal_weight {z w : Space} (h : signal w = signal z) : weight w = weight z :=
  congrArg Prod.fst h

theorem signal_interior {z w : Space} (hp : weight z ≠ 0) :
    signal w = signal z ↔ display (base w) = display (base z) ∧
      ∀ k, thread k w = thread k z := by
  constructor
  · intro h
    have he := signal_weight h
    constructor
    · funext i j
      have hm : weight w * display (base w) i j = weight z * display (base z) i j :=
        congrArg (fun q : ScreenSpace ↦ q.2.1 i j) h
      rw [he] at hm
      exact mul_left_cancel₀ hp hm
    · intro k
      have hm : weight w * (thread k w).val = weight z * (thread k z).val :=
        congrArg (fun q : ScreenSpace ↦ q.2.2.1 k) h
      rw [he] at hm
      exact Subtype.ext (mul_left_cancel₀ hp hm)
  · rintro ⟨hb, ht⟩
    have hs : signed w = signed z := by
      funext i
      simp only [signed, parameter_eq hb, ht]
    simp only [signal, weight, hs, hb, parameter_eq hb, ht]

theorem signal_end {z w : Space} (hz : weight z = 0) (hw : weight w = 0) :
    signal w = signal z ↔ signed w = signed z := by simp [signal, hz, hw]

theorem signed_left {z : Space} (h : base z = left) (i : ℕ) :
    signed z i = (thread i z).val - 1 / 2 := by simp [signed, h]

theorem signed_right {z : Space} (h : base z = right) (i : ℕ) :
    signed z i = 1 / 2 - (thread i z).val := by
  simp only [signed, h, parameter_right, Set.Icc.coe_one]
  ring

theorem signal_end_injective {z w : Space} (h : signal w = signal z)
    (he : weight z = 0) (hb : base w = base z) : w = z := by
  have hs := (signal_end he ((signal_weight h).trans he)).mp h
  apply space_ext hb
  intro i
  have hi := congrFun hs i
  rcases weight_eq_zero.mp he with hl | hr
  · rw [signed_left (hb.trans hl), signed_left hl] at hi
    exact Subtype.ext (sub_left_inj.mp hi)
  · rw [signed_right (hb.trans hr), signed_right hr] at hi
    exact Subtype.ext (sub_right_inj.mp hi)

end TopologyByExample.Krzempek
