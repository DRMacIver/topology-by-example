/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.Order.ProjIcc
public import Mathlib.Algebra.Order.Floor.Semiring
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Concatenating a sequence of paths

Traverse the nth prescribed path during the nth unit interval.
These closed intervals form a locally finite cover of the
nonnegative ray, so endpoint agreement gives continuity.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

namespace Walk

variable {Y : Type*} [TopologicalSpace Y] {d : ℕ → Y} (p : ∀ n, Path (d n) (d (n + 1)))

/-- Parameter on the nth segment, clipped to the unit interval. -/
def param (n : ℕ) (t : ℝ) : I := projIcc 0 1 zero_le_one (t - n)

theorem continuous_param (n : ℕ) : Continuous (param n) :=
  continuous_projIcc.comp (continuous_id.sub continuous_const)

@[simp] theorem param_left (n : ℕ) : param n n = 0 := by
  apply Subtype.ext
  simp [param]

@[simp] theorem param_right (n : ℕ) : param n (n + 1) = 1 := by
  apply Subtype.ext
  simp [param]

/-- Concatenation, evaluated for nonnegative arguments. -/
def walk (t : ℝ) : Y := p ⌊t⌋₊ (param ⌊t⌋₊ t)

@[simp]
theorem walk_nat (n : ℕ) : walk p n = d n := by simp [walk]

theorem on_unit (n : ℕ) {t : ℝ} (ht : t ∈ Icc (n : ℝ) (n + 1)) :
    walk p t = p n (param n t) := by
  rcases ht.2.eq_or_lt with rfl | h
  · rw [param_right, Path.target, ← Nat.cast_add_one, walk_nat]
  · unfold walk
    rw [(Nat.floor_eq_iff ((Nat.cast_nonneg _).trans ht.1)).mpr ⟨ht.1, h⟩]

theorem locallyFinite : LocallyFinite (fun n : ℕ ↦ Icc (n : ℝ) (n + 1)) := by
  intro x
  obtain ⟨n, hn⟩ := exists_nat_gt x
  refine ⟨Iio (n : ℝ), Iio_mem_nhds hn, (finite_Iio n).subset ?_⟩
  rintro m ⟨t, ht, ht'⟩
  exact Nat.cast_lt.mp ((show (m : ℝ) ≤ t from ht.1).trans_lt ht')

theorem continuous_walk : ContinuousOn (walk p) (Ioi 0) := by
  refine (locallyFinite.continuousOn_iUnion (fun _ ↦ isClosed_Icc) ?_).mono ?_
  · intro n
    exact ((p n).continuous.comp (continuous_param _)).continuousOn.congr
      (fun _ ht ↦ on_unit p n ht)
  · intro x hx
    exact mem_iUnion.mpr ⟨⌊x⌋₊, Nat.floor_le (le_of_lt hx), (Nat.lt_floor_add_one x).le⟩

end Walk

end TopologyByExample.RigidHI
