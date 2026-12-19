/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Segments and positive coordinates in the Hilbert cube

The points with all coordinates positive are dense in each open box.
Consequently any subspace containing them has connected intersections
with the basic boxes of the cube. The same segments will be used to
describe accumulation sets of families of deleted cubes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set unitInterval Topology Filter

namespace TopologyByExample.Unknot

/-- The straight segment between two points of the Hilbert cube. -/
def line (x y : Cube) (t : I) : Cube := fun i ↦
  ⟨(1 - (t : ℝ)) * (x i : ℝ) + t * (y i : ℝ),
    add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) (x i).property.1)
      (mul_nonneg t.property.1 (y i).property.1),
    by linarith [mul_le_of_le_one_right (sub_nonneg.mpr t.property.2) (x i).property.2,
      mul_le_of_le_one_right t.property.1 (y i).property.2]⟩

@[simp] theorem line_zero (x y : Cube) : line x y 0 = x := by
  ext i
  simp [line]

@[simp] theorem line_one (x y : Cube) : line x y 1 = y := by
  ext i
  simp [line]

theorem continuous_line {T : Type*} [TopologicalSpace T] {x y : T → Cube} {t : T → I}
    (hx : Continuous x) (hy : Continuous y) (ht : Continuous t) :
    Continuous fun z ↦ line (x z) (y z) (t z) := by
  unfold line
  fun_prop

/-- Points all of whose coordinates are positive. -/
def positive : Set Cube := {x | ∀ i, 0 < (x i : ℝ)}

theorem line_positive {x y : Cube} (hy : y ∈ positive) {t : I} (ht : t ≠ 0) :
    line x y t ∈ positive := by
  intro i
  have ht' := t.property.1.lt_of_ne (coe_ne_zero.mpr ht).symm
  exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr t.property.2) (x i).property.1)
    (mul_pos ht' (hy _))

theorem line_close {D : Finset ℕ} {ε : ℝ} {x y z : Cube} (hx : Close D ε x z)
    (hy : Close D ε y z) (t : I) : Close D ε (line x y t) z := by
  intro i hi
  change |(1 - (t : ℝ)) * (x i : ℝ) + t * (y i : ℝ) - z i| < ε
  have hor : (t : ℝ) = 0 ∨ 0 < (t : ℝ) := t.property.1.eq_or_lt.imp_left Eq.symm
  rcases hor with he | ht
  · simpa only [he, sub_zero, one_mul, zero_mul, add_zero] using hx i hi
  obtain ⟨h₁, h₂⟩ := abs_lt.mp (hx i hi)
  obtain ⟨h₃, h₄⟩ := abs_lt.mp (hy i hi)
  have hn := sub_nonneg.mpr t.property.2
  rw [abs_lt]
  constructor
  · linarith [mul_le_mul_of_nonneg_left h₁.le hn, mul_lt_mul_of_pos_left h₃ ht]
  · linarith [mul_le_mul_of_nonneg_left h₂.le hn, mul_lt_mul_of_pos_left h₄ ht]

/-- Every neighbourhood contains a finite-coordinate box about its centre. -/
theorem exists_box {x : Cube} {V : Set Cube} (hV : V ∈ 𝓝 x) :
    ∃ D : Finset ℕ, ∃ ε : ℝ, 0 < ε ∧ ∀ y, Close D ε y x → y ∈ V := by
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hV
  obtain ⟨D, ε, hε, h⟩ := separation ho.isClosed_compl (isCompact_singleton (x := x))
    (disjoint_singleton_left.mpr (not_not.mpr hx))
  exact ⟨D, ε, hε, fun y hy ↦ hu (not_not.mp (h _ rfl y hy.symm))⟩

theorem dense_positive : Dense positive := by
  intro x
  apply mem_closure_iff_nhds.mpr
  intro V hv
  obtain ⟨D, ε, hε, h⟩ := exists_box hv
  let r : I := ⟨min 1 (ε/2), le_min zero_le_one (half_pos hε).le, min_le_left _ _⟩
  have hr : 0 < (r : ℝ) := lt_min zero_lt_one (half_pos hε)
  have hr' : (r : ℝ) < ε := (min_le_right _ _).trans_lt (half_lt_self hε)
  let y := fun i ↦ max (x i) r
  refine ⟨y, h y (fun i _ ↦ ?_), fun i ↦ hr.trans_le (le_max_right _ _)⟩
  change |max (x i : ℝ) (r : ℝ) - x i| < ε
  rw [abs_of_nonneg (sub_nonneg.mpr (le_max_left _ _)), sub_lt_iff_lt_add]
  exact max_lt (lt_add_of_pos_left _ hε) (hr'.trans_le (le_add_of_nonneg_right (x i).property.1))

/-- Connected basic neighbourhoods in any subspace containing the positive points. -/
theorem connected_box {X : Set Cube} (hX : positive ⊆ X) (D : Finset ℕ) (ε : ℝ) (z : Cube) :
    IsPreconnected ({x | Close D ε x z} ∩ X) := by
  let B := {x | Close D ε x z}
  have ho : IsOpen B := isOpen_close continuous_id continuous_const _ _
  have hp : IsPreconnected (B ∩ positive) := by
    apply isPreconnected_of_forall_pair
    intro x hx y hy
    refine ⟨range (line x y), ?_, ⟨0, line_zero _ _⟩, ⟨1, line_one _ _⟩,
      isPreconnected_range (continuous_line continuous_const continuous_const continuous_id)⟩
    rintro _ ⟨t, rfl⟩
    refine ⟨line_close hx.1 hy.1 t, ?_⟩
    by_cases ht : t = 0
    · simpa [ht] using hx.2
    exact line_positive hy.2 ht
  exact hp.subset_closure (inter_subset_inter_right _ hX)
    (inter_subset_left.trans (dense_positive.open_subset_closure_inter ho))

theorem connected_of_positive {X : Set Cube} (hX : positive ⊆ X) : IsConnected X := by
  refine ⟨dense_positive.nonempty.mono hX, ?_⟩
  simpa [Close] using connected_box hX ∅ 1 (fun _ ↦ 0)

end TopologyByExample.Unknot
