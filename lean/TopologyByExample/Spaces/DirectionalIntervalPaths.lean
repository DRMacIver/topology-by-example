/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalSegments
public import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Tactic.Linarith

/-!
# Paths in the directional interval

A one-sided label can start a path whose other points are ordinary,
provided that the departure is on the permitted side. Inside a block
these departures connect every point to the ordinary interior.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

variable {a b x y : ℝ} {p : Point} {t : I}

/-- The real projection of a straight segment, in unit interval coordinates. -/
theorem segment_value (x y : ℝ) (t : I) :
    Path.segment x y t = (1 - (t : ℝ)) * x + (t : ℝ) * y := by
  rw [Path.segment_apply, AffineMap.lineMap_apply_module, smul_eq_mul, smul_eq_mul]

private theorem segment_lt (h : x < y) (ht : t ≠ 0) :
    x < Path.segment x y t := by
  have ht' := lt_of_le_of_ne t.property.1 (unitInterval.coe_ne_zero.mpr ht).symm
  rw [segment_value]
  linarith [mul_lt_mul_of_pos_left h ht']

private theorem segment_gt (h : y < x) (ht : t ≠ 0) :
    Path.segment x y t < x := by
  have ht' := lt_of_le_of_ne t.property.1 (unitInterval.coe_ne_zero.mpr ht).symm
  rw [segment_value]
  linarith [mul_lt_mul_of_pos_left h ht']

private theorem on_side (hy : y ∈ approach p) (ht : t ≠ 0) :
    Path.segment (coord p) y t ∈ approach p := by
  rcases p with x | x | x
  · exact segment_gt hy ht
  · rcases lt_or_gt_of_ne (show y ≠ x from hy) with h | h
    · exact (segment_gt h ht).ne
    exact (segment_lt h ht).ne'
  exact segment_lt hy ht

private theorem inner (hx : x ∈ Icc a b) (hy : y ∈ Ioo a b) (ht : t ≠ 0) :
    Path.segment x y t ∈ Ioo a b := by
  have ht' := lt_of_le_of_ne t.property.1 (unitInterval.coe_ne_zero.mpr ht).symm
  have h := sub_nonneg.mpr t.property.2
  rw [segment_value, mem_Ioo]
  constructor
  · linarith [mul_le_mul_of_nonneg_left hx.1 h, mul_lt_mul_of_pos_left hy.1 ht']
  linarith [mul_le_mul_of_nonneg_left hx.2 h, mul_lt_mul_of_pos_left hy.2 ht']

/-- Depart a label by following the segment to an ordinary point. -/
def travel (p : Point) (y : ℝ) (t : I) : Point :=
  if t = 0 then p else ordinary (Path.segment (coord p) y t)

private theorem coord_travel (p : Point) (y : ℝ) (t : I) :
    coord (travel p y t) = Path.segment (coord p) y t := by
  by_cases ht : t = 0
  · subst t
    simp [travel]
  rw [travel, ite_eq_right ht]
  rfl

/-- Departure is continuous on the permitted side. -/
theorem continuous_travel (hy : y ∈ approach p) : Continuous (travel p y) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  by_cases ht : t = 0
  · subst t
    apply tendsto_point.mpr
    rw [Function.comp_def]
    refine ⟨?_, Eventually.of_forall fun s ↦ ?_⟩
    · simp only [coord_travel]
      exact (Path.segment (coord p) y).continuous.tendsto 0
    rw [show travel p y 0 = p by simp [travel]]
    by_cases hs : s = 0
    · simp [hs, travel, mem_sector]
    rw [travel, ite_eq_right hs]
    exact Or.inr (on_side hy hs)
  apply (embedding_ordinary.continuous.comp (Path.segment (coord p) y).continuous).continuousAt
    |>.congr_of_eventuallyEq
  filter_upwards [isOpen_compl_singleton.mem_nhds ht] with s hs
  exact (ite_eq_right hs)

/-- A straight departure from a label into a permitted ordinary point. -/
def depart (p : Point) (y : ℝ) (hy : y ∈ approach p) : Path p (ordinary y) where
  toFun := travel p y
  continuous_toFun := continuous_travel hy
  source' := by simp [travel]
  target' := by simp [travel]

/-- Projection turns a departure into a straight segment. -/
theorem coord_depart (hy : y ∈ approach p) (t : I) :
    coord (depart p y hy t) = Path.segment (coord p) y t := coord_travel p y t

/-- An ordinary straight segment in the line. -/
def straight (x y : ℝ) : Path (ordinary x) (ordinary y) :=
  (Path.segment x y).map embedding_ordinary.continuous

/-- Projection turns an ordinary straight segment into the corresponding real segment. -/
theorem coord_straight (x y : ℝ) (t : I) :
    coord (straight x y t) = Path.segment x y t := rfl

namespace Block

variable (B : Block)

/-- Points in a block can depart to any ordinary interior point on the prescribed side. -/
theorem depart_mem (hp : p ∈ B.carrier) (hy : y ∈ Ioo B.a B.b ∩ approach p) (t : I) :
    depart p y hy.2 t ∈ B.carrier := by
  by_cases ht : t = 0
  · simpa [ht] using hp
  change travel p y t ∈ B.carrier
  rw [travel, ite_eq_right ht]
  exact B.inner _ (DirectionalInterval.inner (coord_mem B.lt (B.sub hp)) hy.1 ht)

/-- The ordinary straight segment stays in a block's interior. -/
theorem straight_mem (hx : x ∈ Ioo B.a B.b) (hy : y ∈ Ioo B.a B.b) (t : I) :
    straight x y t ∈ B.carrier := by
  by_cases ht : t = 0
  · simpa [ht] using B.inner _ hx
  exact B.inner _ (DirectionalInterval.inner (Ioo_subset_Icc_self hx) hy ht)

/-- A block is path connected, even when an endpoint label is prescribed. -/
theorem isPathConnected : IsPathConnected B.carrier := by
  obtain ⟨x, hx, hx'⟩ := exists_between B.lt
  refine ⟨ordinary x, B.inner _ ⟨hx, hx'⟩, ?_⟩
  intro p hp
  obtain ⟨y, hy⟩ := B.accessible hp
  exact (show JoinedIn B.carrier (ordinary x) (ordinary y) from
    ⟨straight x y, B.straight_mem ⟨hx, hx'⟩ hy.1⟩).trans
      (JoinedIn.symm ⟨depart p y hy.2, B.depart_mem hp hy⟩)

end Block

end TopologyByExample.DirectionalInterval
