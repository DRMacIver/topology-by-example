/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Grid
import Mathlib.Tactic.Linarith

/-!
# Rectangular faces in an angular grid

A face can be degenerate in any subset of coordinates. We keep both
endpoints in every coordinate and use relative interiors in the
coordinate plane determined by the degenerate coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

/-- A closed axis-parallel box, allowing degenerate intervals. -/
@[ext]
structure Panel (m : ℕ) where
  /-- Lower endpoints. -/
  lo : V m
  /-- Upper endpoints. -/
  hi : V m
  /-- Order of the endpoints. -/
  le : lo ≤ hi

namespace Panel

variable {m : ℕ} {A B C : Panel m} {x y z : V m}

/-- The closed set of a face. -/
def region (A : Panel m) := Icc A.lo A.hi

/-- Coordinates allowed to vary on the face. -/
def axes (A : Panel m) : Finset (Fin m) := Finset.univ.filter fun i ↦ A.lo i < A.hi i

/-- Number of directions along a face. -/
def dim (A : Panel m) := A.axes.card

/-- The relative interior of a face. -/
def core (A : Panel m) : Set (V m) :=
  {x ∈ A.region | ∀ i ∈ A.axes, A.lo i < x i ∧ x i < A.hi i}

/-- The midpoint in every coordinate. -/
def ctr (A : Panel m) : V m := fun i ↦ (A.lo i + A.hi i) / 2

@[simp] theorem mem_axes {i : Fin m} : i ∈ A.axes ↔ A.lo i < A.hi i := by simp [axes]

theorem eq_of_inactive {i : Fin m} (h : i ∉ A.axes) : A.lo i = A.hi i :=
  (A.le i).antisymm (not_lt.mp (mt mem_axes.mpr h))

theorem pinned (hx : x ∈ A.region) {i : Fin m} (h : i ∉ A.axes) : x i = A.lo i :=
  (le_trans (hx.2 i) (eq_of_inactive h).ge).antisymm (hx.1 i)

theorem dim_le (A : Panel m) : A.dim ≤ m := by
  simpa [dim] using Finset.card_le_univ A.axes

theorem lo_mem (A : Panel m) : A.lo ∈ A.region := left_mem_Icc.mpr A.le
theorem hi_mem (A : Panel m) : A.hi ∈ A.region := right_mem_Icc.mpr A.le

theorem ctr_core (A : Panel m) : A.ctr ∈ A.core := by
  refine ⟨⟨fun i ↦ ?_, fun i ↦ ?_⟩, fun i hi ↦ ?_⟩
  · dsimp [ctr]; linarith [A.le i]
  · dsimp [ctr]; linarith [A.le i]
  · dsimp [ctr]; constructor <;> linarith [mem_axes.mp hi]

theorem ctr_mem (A : Panel m) : A.ctr ∈ A.region := A.ctr_core.1

theorem region_compact (A : Panel m) : IsCompact A.region := isCompact_Icc

theorem sub_iff : A.region ⊆ B.region ↔ B.lo ≤ A.lo ∧ A.hi ≤ B.hi :=
  ⟨fun h ↦ ⟨(h A.lo_mem).1, (h A.hi_mem).2⟩, fun h ↦ Icc_subset_Icc h.1 h.2⟩

theorem region_injective : Injective (region (m := m)) := by
  intro A B h
  obtain ⟨a, b⟩ := sub_iff.mp h.subset
  obtain ⟨c, d⟩ := sub_iff.mp h.symm.subset
  exact Panel.ext (c.antisymm a) (b.antisymm d)

theorem axes_mono (h : A.region ⊆ B.region) : A.axes ⊆ B.axes := by
  obtain ⟨a, b⟩ := sub_iff.mp h
  exact fun i hi ↦ mem_axes.mpr (lt_of_le_of_lt (a i) ((mem_axes.mp hi).trans_le (b i)))

theorem dim_mono (h : A.region ⊆ B.region) : A.dim ≤ B.dim :=
  Finset.card_le_card (axes_mono h)

theorem zero_region (h : A.dim = 0) : A.region = {A.lo} := by
  have he : A.axes = ∅ := Finset.card_eq_zero.mp h
  exact Set.eq_singleton_iff_unique_mem.mpr
    ⟨A.lo_mem, fun _ hx ↦ funext fun i ↦ pinned hx (by simp [he])⟩

end Panel

end TopologyByExample.FixedPointIndex.Sweep
