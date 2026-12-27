/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Advance
import Mathlib.Tactic.Linarith

/-!
# Nested compact regions for points of the original space

At each step take the union of the rectangles belonging to the lifts
of all labels of a point at the next original frame. This avoids
choosing a compatible sequence of individual labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

namespace Tower

variable {X : Type*} [MetricSpace X] {p : X} {S : System p} (T : Tower S)

/-- The original frame after the current contour. -/
def future (n : ℕ) := S.frame (T.stage (n + 1)).node.a

/-- The planar rectangle associated to a label on the next frame. -/
def cell (n : ℕ) (i : ℤ) := (T.stage n).layout.link (T.lift n i)

/-- The region of possible values at one stage. -/
def region (n : ℕ) (x : X) : Set Plane := ⋃ i ∈ {i | (T.future n).Allows x i}, T.cell n i

theorem mem_region {n : ℕ} {x : X} {z : Plane} :
    z ∈ T.region n x ↔ ∃ i, (T.future n).Allows x i ∧ z ∈ T.cell n i := by
  simp [region]

theorem nonempty (n : ℕ) (x : X) : (T.region n x).Nonempty := by
  obtain ⟨i, hi⟩ := (T.future n).exists_label x
  exact ⟨_, T.mem_region.mpr ⟨i, hi, strip_center (T.stage n).layout.pos _ _⟩⟩

theorem compact (n : ℕ) (x : X) : IsCompact (T.region n x) := by
  have hfin : {i | (T.future n).Allows x i}.Finite := by
    let m := (T.future n).size
    apply (finite_Icc (-(m : ℤ)) (m : ℤ)).subset
    intro i hi
    have hh : i.natAbs ≤ m := hi.1
    exact ⟨by omega, by omega⟩
  exact hfin.isCompact_biUnion fun i _ ↦ compact_strip _ _ _

theorem nested (n : ℕ) (x : X) : T.region (n + 1) x ⊆ T.region n x := by
  intro z hz
  obtain ⟨i, hi, hzi⟩ := T.mem_region.mp hz
  have h := T.next (n + 1)
  have hf := (T.next n).refines _ (h.bound i)
  refine T.mem_region.mpr ⟨_, ?_, hf.1 hzi⟩
  rw [h.value]
  exact S.bond_allows h.lt.le hi

theorem eventually_subset (n : ℕ) (x : X) :
    ∀ᶠ y in 𝓝 x, T.region n y ⊆ T.region n x := by
  refine ((T.future n).eventually_allows x).mono fun y hy z hz ↦ ?_
  obtain ⟨i, hi, hzi⟩ := T.mem_region.mp hz
  exact T.mem_region.mpr ⟨i, hy i hi, hzi⟩

theorem cell_small {n : ℕ} (hn : 0 < n) (i : ℤ) :
    ∀ z ∈ T.cell n i, ∀ w ∈ T.cell n i, dist z w < mesh n := by
  cases n with
  | zero => omega
  | succ n => exact ((T.next n).refines _ ((T.next (n + 1)).bound i)).2

theorem small {n : ℕ} (hn : 0 < n) (x : X) {z w : Plane} (hz : z ∈ T.region n x)
    (hw : w ∈ T.region n x) : dist z w < 2 * mesh n := by
  obtain ⟨i, hi, hzi⟩ := T.mem_region.mp hz
  obtain ⟨j, hj, hwj⟩ := T.mem_region.mp hw
  have hd := (T.next n).walk.step i j ((T.future n).allows_near hi hj)
  obtain ⟨v, hv, hv'⟩ := strip_overlap (T.stage n).layout.pos (T.stage n).layout.chart
    (i := T.lift n i) (j := T.lift n j) (by omega)
  calc
    _ ≤ _ := dist_triangle z v w
    _ < _ := by linarith [T.cell_small hn i z hzi v hv, T.cell_small hn j v hv' w hwj]

theorem zero_mem (n : ℕ) : (0, 0) ∈ T.region n p := by
  refine T.mem_region.mpr ⟨0, (T.future n).allows_zero, ?_⟩
  unfold cell
  rw [(T.next n).walk.zero]
  exact strip_zero (T.stage n).layout.pos _

theorem ray {n : ℕ} {x : X} {y : ℝ} (hy : 0 ≤ y) (h : (0, y) ∈ T.region n x) :
    (0, 0) ∈ T.region n x := by
  obtain ⟨i, hi, hzi⟩ := T.mem_region.mp h
  exact T.mem_region.mpr ⟨i, hi, strip_on_ray (T.stage n).layout.pos hy hzi⟩

end Tower

end TopologyByExample.Accessible
