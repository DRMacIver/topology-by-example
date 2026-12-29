/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Window
public import TopologyByExample.Theorems.TwistedTorus.Labels
import Mathlib.Tactic.Linarith

/-!
# The interiors and boundaries of cube slices

In the open slice all integer parts remain unchanged. On the boundary
at least one more coordinate becomes integral. The corresponding space of
allowed directions is then strictly smaller.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set

variable {ι : Type*} [Fintype ι] {v : Plane ι} {w : tangent v}

theorem floor_window (hw : w ∈ window v) (i : ι) :
    ⌊(v + w.val).val i⌋ = ⌊v.val i⌋ := by
  obtain ⟨hl, hu⟩ := window_bounds v hw i
  change ⌊v.val i + w.val.val i⌋ = _
  rw [Int.floor_eq_iff]
  unfold Int.fract at hl hu
  constructor <;> linarith

theorem label_window (hw : w ∈ window v) : label (v + w.val) = label v := by
  refine Prod.ext (Set.ext fun i ↦ ?_) (Finset.sum_congr rfl fun i _ ↦ floor_window hw i)
  change Int.fract ((v + w.val).val i) = 0 ↔ Int.fract (v.val i) = 0
  by_cases hi : Int.fract (v.val i) = 0
  · simp [tangent_zero v w i hi, hi]
  have h := (hw i hi).1
  have he : Int.fract ((v + w.val).val i) = Int.fract (v.val i) + w.val.val i := by
    rw [Int.fract, floor_window hw, Int.fract, Submodule.coe_add, Pi.add_apply, add_sub_right_comm]
  rw [he]
  exact iff_of_false (ne_of_gt (by linarith)) hi

theorem window_unique {u : tangent v} (hu : u ∈ window v) (hw : w ∈ window v)
    {n : Lattice ι} (hn : embed n + (v + u.val) = v + w.val) : u = w := by
  have hz : n = 0 := by
    ext i
    have h := congrArg (fun a : Plane ι ↦ ⌊a.val i⌋) hn
    change ⌊(n.val i : ℝ) + (v + u.val).val i⌋ = ⌊(v + w.val).val i⌋ at h
    rw [add_comm, Int.floor_add_intCast, floor_window hu, floor_window hw, add_eq_left] at h
    exact h
  rw [hz, map_zero, zero_add] at hn
  exact Subtype.ext (add_left_cancel hn)

private theorem tangent_mono : tangent (v + w.val) ≤ tangent v := by
  intro u hu i hi
  apply hu
  simp [tangent_zero v w i hi, hi]

theorem height_bound (w : tangent v) : height (v + w.val) ≤ height v :=
  Submodule.finrank_mono tangent_mono

private theorem endpoints {a b : ℝ} (h : Int.fract (a + b) ≠ 0)
    (hb : Int.fract a + b ∈ Icc (0 : ℝ) 1) : b ∈ Ioo (-Int.fract a) (1 - Int.fract a) := by
  have he : Int.fract (a + b) = Int.fract (Int.fract a + b) := by
    rw [show Int.fract a = a - ⌊a⌋ from rfl, sub_add_eq_add_sub, Int.fract_sub_intCast]
  rw [he] at h
  have h₀ : Int.fract a + b ≠ 0 := fun e ↦ h (by rw [e]; simp)
  have h₁ : Int.fract a + b ≠ 1 := fun e ↦ h (by rw [e]; simp)
  obtain ⟨hl, hu⟩ := hb
  constructor <;> linarith [hl.lt_of_ne' h₀, hu.lt_of_ne h₁]

theorem window_of_height (hw : w ∈ closure (window v)) (hh : height v ≤ height (v + w.val)) :
    w ∈ window v := by
  have he : tangent (v + w.val) = tangent v := Submodule.eq_of_le_of_finrank_le tangent_mono hh
  have hm : w.val ∈ tangent (v + w.val) := he.symm ▸ w.property
  intro i hi
  refine endpoints ?_ (window_closure_bounds v hw i)
  intro h
  have hz : w.val.val i = 0 := hm i h
  rw [hz, add_zero] at h
  exact hi h

end TopologyByExample.TwistedTorus
