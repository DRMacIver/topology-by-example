/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSquareAxis
import TopologyByExample.Theorems.FixedPointPushBoxes
import Mathlib.Tactic.Linarith

/-!
# A relative square in the complement of the endpoint boxes

On a closed part of a square avoid the segment and finite set first.
Push off the two boxes without changing values on the overlap with
the protected closed part. The two formulas paste continuously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {F : Set (Space n)} {r : ℝ}

/-- Extend the avoidance on A ∩ Q to all of A by changing only
the values off Q. The closed sets A and Q cover the square. -/
theorem square_boxes (hn : 2 ≤ n) (hf : F.Finite) (hr : 0 < r) (hr' : r < 1 / 4)
    (hF : ∀ x ∈ F, r < dist x (0, 0, 0) ∧ r < dist x (1, 0, 0))
    {A Q : Set (I × I)} (ha : IsClosed A) (hq : IsClosed Q) (hcover : A ∪ Q = univ)
    {u : I × I → Space n} (hu : Continuous u) (h : MapsTo u (A ∩ Q) (boxPatch F r)) :
    ∃ v : I × I → Space n, Continuous v ∧ EqOn v u Q ∧ MapsTo v A (boxPatch F r) := by
  classical
  have h' (p) (hp : p ∈ A ∩ Q) : u p ∉ axisSegment n ∪ F := by
    obtain ⟨h₁, h₂, -⟩ := mem_boxPatch.mp (h hp)
    exact fun ht ↦ ht.elim h₁ h₂
  obtain ⟨v, hv, heq, hv'⟩ := square_axis_avoidance hn hf ha hq hu h'
  let K := u '' (A ∩ Q)
  have hk : IsCompact K := (ha.inter hq).isCompact.image hu
  have hdist (x) (hx : x ∈ F ∪ K) : r < dist x (0, 0, 0) ∧ r < dist x (1, 0, 0) := by
    rcases hx with hx | ⟨p, hp, rfl⟩
    · exact hF x hx
    exact (mem_boxPatch.mp (h hp)).2.2
  have hd : dist ((0, 0, 0) : Space n) (1, 0, 0) = 1 := by
    simp [Prod.dist_eq, Real.dist_eq]
  obtain ⟨φ, hφ, hfix, hmap⟩ := push_boxes (axisSegment_convex n)
    (left_mem_axisSegment n) (right_mem_axisSegment n) hd hr (by linarith) hf.isCompact hk hdist
  let w (p) := if p ∈ A then φ (v p) else u p
  have ha' : EqOn w (φ ∘ v) A := fun _ hp ↦ ite_eq_left hp
  have hq' : EqOn w u Q := by
    intro p hp
    by_cases hA : p ∈ A
    · rw [ha' hA, Function.comp_apply, heq hp]
      exact hfix (mem_image_of_mem u (show p ∈ A ∩ Q from ⟨hA, hp⟩))
    exact ite_eq_right hA
  have hwa : ContinuousOn w A :=
    (hφ.comp hv.continuousOn (fun p hp ↦ hv' p hp)).congr ha'
  have hwq : ContinuousOn w Q := hu.continuousOn.congr hq'
  refine ⟨w, continuousOn_univ.mp (hcover ▸ hwa.union_of_isClosed hwq ha hq),
    hq', fun p hp ↦ ?_⟩
  rw [ha' hp]
  exact hmap (hv' p hp)

end TopologyByExample.FixedPointIndex.ChartStrip
