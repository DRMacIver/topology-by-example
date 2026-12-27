/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Local
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.Semicontinuity.Hemicontinuity

/-!
# Finite-dimensional approximations to lower hemicontinuous maps

Use finitely many spanning vectors and a bound on the norm of the
approximant to obtain open sets admitting countable covers by domains
of approximate selections. The allowed error decreases strictly as
the size of the spanning family grows, while staying bounded away
from zero. Dense linear span therefore guarantees coverage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric TopologicalSpace

namespace TopologyByExample.Banach.SelectionApproximation

variable {X E ι : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : X → Set E} {v : ι → E} {ε R : ℝ}

/-- The tolerance at level `n`, strictly between half the target error
and the target error. -/
def tolerance (ε : ℝ) (n : ℕ) : ℝ := ε / 2 + (ε / 4) / ((n : ℝ) + 1)

theorem half_lt_tolerance (hε : 0 < ε) (n : ℕ) : ε / 2 < tolerance ε n :=
  lt_add_of_pos_right _ (by positivity)

theorem tolerance_lt (hε : 0 < ε) (n : ℕ) : tolerance ε n < ε := by
  have hn : 1 ≤ (n : ℝ) + 1 := by simp
  unfold tolerance
  linarith [div_le_self (show 0 ≤ ε / 4 by positivity) hn]

theorem tolerance_strictAnti (hε : 0 < ε) : StrictAnti (tolerance ε) := by
  intro m n h
  exact add_lt_add_right
    (div_lt_div_of_pos_left (by positivity) (by positivity)
      (add_lt_add_left (Nat.cast_lt.mpr h) _)) _

/-- Where a bounded vector from a given finite span approximates the fibre. -/
def hit (F : X → Set E) (v : ι → E) (ε R : ℝ) (s : Finset ι) : Set X :=
  {x | ∃ w ∈ Submodule.span ℝ (v '' (s : Set ι)), ‖w‖ ≤ R ∧
    w ∈ thickening (tolerance ε s.card) (F x)}

/-- Where some support of size at most `n` suffices. -/
def level (F : X → Set E) (v : ι → E) (ε R : ℝ) (n : ℕ) : Set X :=
  ⋃ s : {s : Finset ι // s.card ≤ n}, hit F v ε R s.val

theorem isOpen_hit (hF : LowerHemicontinuous F) (v : ι → E) (ε R : ℝ) (s : Finset ι) :
    IsOpen (hit F v ε R s) := by
  rw [isOpen_iff_mem_nhds]
  rintro x ⟨w, hw, hR, hx⟩
  obtain ⟨y, hy, hd⟩ := mem_thickening_iff.mp hx
  have ho := lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hF
    (ball w (tolerance ε s.card)) isOpen_ball
  refine Filter.mem_of_superset (ho.mem_nhds (x := x) ⟨y, hy, ?_⟩) ?_
  · rwa [mem_ball, dist_comm]
  · rintro z ⟨u, hu, hd⟩
    exact ⟨w, hw, hR, mem_thickening_iff.mpr ⟨u, hu, (dist_comm w u).trans_lt hd⟩⟩

theorem isOpen_level (hF : LowerHemicontinuous F) (v : ι → E) (ε R : ℝ) (n : ℕ) :
    IsOpen (level F v ε R n) :=
  isOpen_iUnion fun _ ↦ isOpen_hit hF _ _ _ _

/-- At one fixed finite support, a countable dense set of values gives
enough constant approximate selections. -/
theorem hasSelectionCover_hit (hF : LowerHemicontinuous F) (v : ι → E)
    (hε : 0 < ε) (R : ℝ) (s : Finset ι) :
    HasSelectionCover (fun x ↦ thickening ε (F x)) (hit F v ε R s) := by
  let P := Submodule.span ℝ (v '' (s : Set ι))
  have : FiniteDimensional ℝ P := FiniteDimensional.span_of_finite ℝ (s.finite_toSet.image v)
  let d (n : ℕ) := (denseSeq P n).val
  refine HasSelectionCover.of_countable (U := fun n ↦ {x | (F x ∩ ball (d n) ε).Nonempty})
    (fun n ↦ ⟨lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hF _ isOpen_ball,
      fun _ ↦ d n, continuousOn_const, ?_⟩) ?_
  · rintro x ⟨y, hy, hd⟩
    exact mem_thickening_iff.mpr ⟨y, hy, (dist_comm _ _).trans_lt hd⟩
  · rintro x ⟨w, hw, _, hx⟩
    obtain ⟨y, hy, hd⟩ := mem_thickening_iff.mp hx
    obtain ⟨n, hn⟩ := denseRange_iff.mp (denseRange_denseSeq P) ⟨w, hw⟩
      (ε - tolerance ε s.card) (sub_pos.mpr (tolerance_lt hε _))
    change dist w (d n) < _ at hn
    refine mem_iUnion.mpr ⟨n, y, hy, mem_ball.mpr ?_⟩
    rw [dist_comm] at hd
    linarith [dist_triangle y w (d n)]

/-- A vector in a span of a family uses only finitely many members. -/
theorem exists_finite_span {w : E} (hw : w ∈ Submodule.span ℝ (range v)) :
    ∃ s : Finset ι, w ∈ Submodule.span ℝ (v '' (s : Set ι)) := by
  classical
  obtain ⟨t, ht, hm⟩ := Submodule.mem_span_finite_of_mem_span hw
  choose a ha using fun y : t ↦ ht y.property
  refine ⟨t.attach.image a, Submodule.span_mono ?_ hm⟩
  intro y hy
  exact ⟨a ⟨y, hy⟩, Finset.mem_image_of_mem a (Finset.mem_attach _ _), ha ⟨y, hy⟩⟩

omit [TopologicalSpace X] in
/-- Countably many levels cover all points with nonempty fibre. -/
theorem exists_level (hd : Dense (Submodule.span ℝ (range v) : Set E))
    (hε : 0 < ε) {x : X} (hx : (F x).Nonempty) :
    ∃ p : ℕ × ℕ, x ∈ level F v ε p.1 p.2 := by
  obtain ⟨y, hy⟩ := hx
  obtain ⟨w, hw', hw⟩ := dense_iff.mp hd y _ (half_pos hε)
  obtain ⟨R, hR⟩ := exists_nat_ge ‖w‖
  obtain ⟨s, hs⟩ := exists_finite_span (v := v) hw
  refine ⟨⟨R, s.card⟩, mem_iUnion.mpr ⟨⟨s, le_rfl⟩, w, hs, hR,
    mem_thickening_iff.mpr ⟨y, hy, ?_⟩⟩⟩
  exact (mem_ball.mp hw').trans (half_lt_tolerance hε _)

end TopologyByExample.Banach.SelectionApproximation
