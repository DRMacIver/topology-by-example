/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Panel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Coordinate directions and edges

The directions of a face embed in a coordinate space of the asserted
dimension. A face with just one active coordinate is a segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Panel

variable {m : ℕ} {A B C : Panel m} {x y z : V m}

/-- Coordinate directions for a subset of the axes. -/
def directions (s : Finset (Fin m)) : Submodule ℝ (V m) where
  carrier := {x | ∀ i ∉ s, x i = 0}
  add_mem' hx hy i hi := by simp [hx i hi, hy i hi]
  zero_mem' _ _ := rfl
  smul_mem' a _ h i hi := by simp [h i hi]

theorem directions_le (s : Finset (Fin m)) :
    Module.finrank ℝ (directions s) ≤ s.card := by
  let f : directions s →ₗ[ℝ] (s → ℝ) := {
    toFun x i := x.val i.val
    map_add' _ _ := rfl
    map_smul' _ _ := rfl }
  have hf : Injective f := by
    intro x y e
    apply Subtype.ext
    funext i
    by_cases hi : i ∈ s
    · exact congrFun e ⟨i, hi⟩
    · exact (x.property i hi).trans (y.property i hi).symm
  simpa only [Module.finrank_pi, Fintype.card_coe] using
    LinearMap.finrank_le_finrank_of_injective hf

theorem flats (A : Panel m) : OnFlats A.dim A.region := by
  apply OnFlats.of_submodule A.lo (directions_le A.axes)
  intro x hx i hi
  exact sub_eq_zero.mpr (pinned hx hi)

theorem segment_of_dim_one (h : A.dim = 1) :
    A.lo ≠ A.hi ∧ A.region = segment ℝ A.lo A.hi := by
  obtain ⟨i, hi⟩ := Finset.card_eq_one.mp h
  have hlt : A.lo i < A.hi i := mem_axes.mp (hi.symm ▸ Finset.mem_singleton_self i)
  refine ⟨fun e ↦ hlt.ne (congrFun e i), Subset.antisymm ?_ (segment_subset_Icc A.le)⟩
  intro x hx
  rw [segment_eq_image]
  have d := sub_pos.mpr hlt
  refine ⟨(x i - A.lo i) / (A.hi i - A.lo i),
    ⟨div_nonneg (sub_nonneg.mpr (hx.1 i)) d.le,
      (div_le_one d).mpr (sub_le_sub (hx.2 i) le_rfl)⟩, ?_⟩
  funext j
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  by_cases e : j = i
  · subst j
    field_simp
    ring
  · have hj : j ∉ A.axes := by simp [hi, e]
    rw [← eq_of_inactive hj, pinned hx hj]
    ring

end Panel

end TopologyByExample.FixedPointIndex.Sweep
