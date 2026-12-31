/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFineSquares
public import TopologyByExample.Theorems.FixedPointLines
import TopologyByExample.Theorems.FixedPointGrid
import TopologyByExample.Theorems.FixedPointPlanarAvoidance
import TopologyByExample.Theorems.FixedPointFaceApprox
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Positivity

/-!
# Recognising planar sets with fine square covers

Take the boundaries of a sequence of finite square grids with
mesh tending to zero. Any subset missing all these boundaries is
covered at every scale by the open interiors of the squares.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex

local notation "D" => (Fin 2 → ℝ)

/-- Select compact grid boundaries inside an open neighbourhood of Q.
Any subset of Q missing them all has arbitrarily fine square covers. -/
theorem planar_grid_lines {Q U : Set D} (hq : IsCompact Q)
    (ho : IsOpen U) (hs : Q ⊆ U) :
    ∃ B : ℕ → Set D, (∀ n, IsCompact (B n) ∧ B n ⊆ U ∧ OnLines (B n)) ∧
      ∀ J ⊆ Q, (∀ n, Disjoint J (B n)) → FineSquares J := by
  classical
  choose r hr hr' S hc hu hd using fun n : ℕ ↦
    finite_grid hq ho hs (show 0 < 1 / ((n : ℝ) + 1) by positivity)
  let B (n) := ⋃ p ∈ S n, sphere p (r n)
  refine ⟨B, fun n ↦ ?_, fun J hJ hm ε hε ↦ ?_⟩
  · have hk : IsCompact (B n) :=
      (S n).finite_toSet.isCompact_biUnion fun p _ ↦ isCompact_sphere p _
    refine ⟨hk, iUnion₂_subset fun p hp ↦ sphere_subset_closedBall.trans (hu n p hp), ?_⟩
    apply OnFaces.planar
    choose s h using fun p : D ↦ onFaces_sphere p (r n)
    refine ⟨(S n).biUnion s, fun x hx ↦ ?_⟩
    obtain ⟨p, hp, hx'⟩ := mem_iUnion₂.mp hx
    obtain ⟨q, hq, he⟩ := h p x hx'
    exact ⟨q, Finset.mem_biUnion.mpr ⟨p, hp, hq⟩, he⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨r n, hr n, (hr' n).trans hn, S n, (S n).finite_toSet, hd n,
    fun x hx ↦ ?_⟩
  obtain ⟨p, hp, hx'⟩ := mem_iUnion₂.mp (interior_subset (hc n (hJ hx)))
  refine ⟨p, hp, mem_ball.mpr (lt_of_le_of_ne (mem_closedBall.mp hx') fun h ↦ ?_)⟩
  exact disjoint_left.mp (hm n) hx (mem_iUnion₂.mpr ⟨p, hp, mem_sphere.mpr h⟩)

end TopologyByExample.FixedPointIndex
