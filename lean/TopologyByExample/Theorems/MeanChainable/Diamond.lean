/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Patch
import Mathlib.Tactic.Linarith

/-!
# The diamond around the fold

The region in the square is described by a sum of absolute values. It is
useful to leave room for small errors around the boundary and the marked
point. Only a bound on small jumps of the real coordinate will be needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

/-- A coordinate and a diamond centred at `(0,R)`, with a marked point
`(t,w)` well inside the diamond. -/
structure Diamond (X : Type*) where
  /-- Real coordinate. -/
  p : X → ℝ
  /-- Scale of the fold. -/
  R : ℝ
  /-- First coordinate of the marked point. -/
  t : ℝ
  /-- Second coordinate of the marked point. -/
  w : ℝ
  /-- The marked point lies on the central sheet in both coordinates. -/
  ht : 0 ≤ t
  /-- Upper bound on the second coordinate. -/
  hw : w ≤ R
  /-- Separation of the two coordinates. -/
  gap : t + 98 < w

namespace Diamond

variable {X : Type*} (D : Diamond X)

theorem radius_large : 98 < D.R := by linarith [D.ht, D.hw, D.gap]

/-- Distance in the sum metric from the centre of the diamond. -/
def score (u : X × X) := |D.p u.1| + |D.p u.2 - D.R|

/-- The interior, shrunk slightly to stay away from the extreme values. -/
def inside : Set (X × X) := {u | D.score u < D.R - 20}

/-- A neighbourhood of the boundary. -/
def shell : Set (X × X) := {u | D.R - 24 ≤ D.score u ∧ D.score u ≤ D.R - 16}

/-- A small box around the marked point. -/
def mark : Set (X × X) := {u | |D.p u.1 - D.t| ≤ 2 ∧ |D.p u.2 - D.w| ≤ 2}

/-- The two coordinates of all points in `S` vary by at most two. -/
def small (S : Set (X × X)) : Prop :=
  ∀ u ∈ S, ∀ v ∈ S, |D.p u.1 - D.p v.1| ≤ 2 ∧ |D.p u.2 - D.p v.2| ≤ 2

/-- Crossing the vertical cut. -/
def e (x : X) : Bit := if D.t ≤ D.p x then 1 else 0

/-- Crossing the horizontal cut. -/
def f (x : X) : Bit := if D.w ≤ D.p x then 1 else 0

/-- The parity of a crossing of the ray above the marked point. -/
def edge : X × X → X × X → Bit := crossing (D.e ∘ Prod.fst) (D.f ∘ Prod.snd)

theorem mark_subset : D.mark ⊆ D.inside := by
  rintro u ⟨ha, hb⟩
  have hx : |D.p u.1| ≤ D.t + 2 := by
    rw [abs_le] at ha ⊢
    constructor <;> linarith [D.ht]
  have hy : |D.p u.2 - D.R| ≤ D.R - D.w + 2 := by
    rw [abs_le] at hb ⊢
    constructor <;> linarith [D.hw]
  change |D.p u.1| + |D.p u.2 - D.R| < D.R - 20
  linarith [D.gap]

theorem score_le {u v : X × X} (h : |D.p u.1 - D.p v.1| ≤ 2 ∧ |D.p u.2 - D.p v.2| ≤ 2) :
    D.score u ≤ D.score v + 4 := by
  have ha := abs_sub_abs_le_abs_sub (D.p u.1) (D.p v.1)
  have hb := abs_sub_abs_le_abs_sub (D.p u.2 - D.R) (D.p v.2 - D.R)
  rw [sub_sub_sub_cancel_right] at hb
  unfold score
  linarith

theorem mixed {U : Set (X × X)} (h : D.small U) (hi : ∃ u ∈ U, u ∈ D.inside)
    (ho : ∃ v ∈ U, v ∉ D.inside) : U ⊆ D.shell := by
  obtain ⟨u, hu, h₁⟩ := hi
  obtain ⟨v, hv, h₂⟩ := ho
  change D.score u < D.R - 20 at h₁
  change ¬ D.score v < D.R - 20 at h₂
  intro z hz
  exact ⟨by linarith [D.score_le (h v hv z hz)], by linarith [D.score_le (h z hz u hu)]⟩

private theorem cut_equal {x y t : ℝ} (h : |x - y| ≤ 2) (h' : ¬ |x - t| ≤ 2) :
    (if t ≤ x then (1 : Bit) else 0) = if t ≤ y then 1 else 0 := by
  rw [abs_le] at h h'
  push Not at h'
  split_ifs <;> first | rfl | exfalso; grind

theorem exact_away {U : Set (X × X)} (h : D.small U) (ho : U ⊆ D.markᶜ) :
    ExactOn D.edge U := by
  apply exactOn_crossing
  rcases U.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
  · left
    simp
  rcases not_and_or.mp (ho hz) with hx | hy
  · left
    intro u hu v hv
    exact (cut_equal (h z hz u hu).1 hx).symm.trans (cut_equal (h z hz v hv).1 hx)
  · right
    intro u hu v hv
    exact (cut_equal (h z hz u hu).2 hy).symm.trans (cut_equal (h z hz v hv).2 hy)

theorem exact_outside {U : Set (X × X)} (h : D.small U) (ho : U ⊆ D.insideᶜ) :
    ExactOn D.edge U := D.exact_away h (ho.trans (compl_subset_compl.mpr D.mark_subset))

end Diamond

end TopologyByExample.MeanChainable
