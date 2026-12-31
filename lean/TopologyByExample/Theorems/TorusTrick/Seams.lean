/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Cyclic
public import Mathlib.Algebra.Order.ToIntervalMod
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A periodic local homeomorphism near the cubical grid

Reduce coordinates modulo the period before choosing a face. The jumps
in the representatives disappear on that face by periodicity of the
other two coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real

/-- Indices of the translates of a period cube. -/
abbrev Grid := Fin 3 → ℤ

/-- The period lattice. -/
def lattice : Grid →+ E where
  toFun n i := n i • (2 * π)
  map_zero' := by ext; simp
  map_add' _ _ := by ext; simp [add_smul]

/-- Representative modulo a full turn in the interval starting at minus pi. -/
def turn (t : ℝ) : ℝ := toIcoMod (by positivity : 0 < 2 * π) (-π) t

theorem turn_add (t : ℝ) (n : ℤ) : turn (t + n • (2 * π)) = turn t :=
  toIcoMod_add_zsmul _ _ _ _

theorem turn_eq {t : ℝ} (ht : |t| < π) : turn t = t :=
  (toIcoMod_eq_self _).mpr ⟨(abs_lt.mp ht).1.le, by linarith [(abs_lt.mp ht).2]⟩

theorem turn_mem (t : ℝ) : -π ≤ turn t ∧ turn t < π := by
  simpa [turn, two_mul] using toIcoMod_mem_Ico (by positivity : 0 < 2 * π) (-π) t

/-- Reduce all three coordinates modulo a full turn. -/
def wrap (x : E) : E := turn ∘ x

theorem wrap_add (x : E) (n : Grid) : wrap (x + lattice n) = wrap x :=
  funext fun _ ↦ turn_add _ _

theorem exists_wrap (x : E) : ∃ n, x = wrap x + lattice n :=
  ⟨fun i ↦ toIcoDiv (by positivity : 0 < 2 * π) (-π) (x i),
    funext fun _ ↦ (toIcoMod_add_toIcoDiv_zsmul _ _ _).symm⟩

private theorem band_turn (t v : ℝ) : band (turn t, v) = band (t, v) := by
  have h : Periodic (fun u ↦ band (u, v)) (2 * π) := fun _ ↦ band_period _ _
  exact h.sub_zsmul_eq (x := t) (toIcoDiv (by positivity : 0 < 2 * π) (-π) t)

private theorem front_wrap {x : E} (h : |x 2| < π / 3) : front (wrap x) = front x := by
  unfold front wrap
  simp only [comp_apply, turn_eq (show |x 2| < π by linarith [pi_pos]), band_turn]

/-- Select a band chart, first giving priority to the last coordinate. -/
def stitch (x : E) : E :=
  if |x 2| < π / 3 then front x
  else if |x 0| < π / 3 then rot.symm (front (rot x)) else rot (front (rot.symm x))

private theorem stitch_fst {x : E} (h : |x 0| < π / 3) :
    stitch x = rot.symm (front (rot x)) := by
  unfold stitch
  split_ifs with h₂
  · rw [front_rotate h h₂, Homeomorph.symm_apply_apply]
  · rfl

private theorem stitch_snd {x : E} (h : |x 1| < π / 3) :
    stitch x = rot (front (rot.symm x)) := by
  unfold stitch
  split_ifs with h₂ h₀
  · have he := front_rotate (x := rot.symm x) h₂ h
    rwa [Homeomorph.apply_symm_apply] at he
  · have he := front_rotate (x := rot x) h h₀
    have hr : rot (rot x) = rot.symm x := rot.injective (by rw [rot3, Homeomorph.apply_symm_apply])
    rw [hr] at he
    rw [he, Homeomorph.symm_apply_eq, rot3]
  · rfl

/-- The lifted three-torus chart. Values outside the open grid neighbourhood are unused. -/
def raw (x : E) : E := stitch (wrap x)

theorem raw_add (x : E) (n : Grid) : raw (x + lattice n) = raw x := by
  rw [raw, wrap_add]; rfl

private theorem wrap_short {x : E} {i} (h : |x i| < π / 3) : |wrap x i| < π / 3 := by
  rwa [wrap, comp_apply, turn_eq (show |x i| < π by linarith [pi_pos])]

theorem raw_last {x : E} (h : |x 2| < π / 3) : raw x = front x := by
  rw [raw, stitch, ite_eq_left (wrap_short h), front_wrap h]

theorem raw_fst {x : E} (h : |x 0| < π / 3) : raw x = rot.symm (front (rot x)) := by
  rw [raw, stitch_fst (wrap_short h), show rot (wrap x) = wrap (rot x) from ext3 rfl rfl rfl,
    front_wrap (x := rot x) h]

theorem raw_snd {x : E} (h : |x 1| < π / 3) : raw x = rot (front (rot.symm x)) := by
  rw [raw, stitch_snd (wrap_short h),
    show rot.symm (wrap x) = wrap (rot.symm x) from ext3 rfl rfl rfl,
    front_wrap (x := rot.symm x) h]

end TopologyByExample.FixedPointIndex.TorusTrick
