/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Wrapped
public import TopologyByExample.Theorems.FixedPointCubical.Sample
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An odd cubical wall in a topological annulus

Use uniform continuity only on a compact shell to choose the
parameter mesh. Descent puts the resulting wall in the original
three-dimensional coordinate space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Rim

open Metric Set Filter
open scoped Topology

variable {n : ℤ} {h t : ℝ} {u v : Site} {a b : Pt}

variable {J : Pt ≃ₜ Pt} {O : Set Pt} {P : Sample n → Block} {i j : Sample n}

/-- Parameter shell containing the grid of samples. -/
def annulus : Set Pt := {a | 1 ≤ ‖a‖ ∧ ‖a‖ ≤ 5}

theorem compact_annulus : IsCompact annulus := by
  refine (isCompact_closedBall (0 : Pt) 5).of_isClosed_subset
    ((isClosed_le continuous_const continuous_norm).inter
      (isClosed_le continuous_norm continuous_const)) ?_
  exact fun _ ha ↦ mem_closedBall_zero_iff.mpr ha.2

theorem wrapped (J : Pt ≃ₜ Pt) (ho : IsOpen O) (hu : J '' annulus ⊆ O) :
    ∃ (n : ℤ) (h : ℝ) (P : Sample n → Block), Wrapped J n h P ∧ Generic P ∧
      ∀ i, (P i).region ⊆ O := by
  obtain ⟨r, hr, hs⟩ := (compact_annulus.image J.continuous).exists_thickening_subset_open
    ho hu
  have hf : IsCompact (frontier (core J)) := (compact_core J).of_isClosed_subset
    isClosed_frontier frontier_subset_closure
  obtain ⟨d, hd, hm⟩ := hf.exists_thickening_subset_open
    (open_middle.preimage J.symm.continuous) (edge_middle J)
  let t := min r d / 8
  have ht : 0 < t := by unfold t; positivity
  have hr' : 2 * t ≤ r := by unfold t; linarith [min_le_left r d]
  have hd' : 2 * t + 2 * t ≤ d := by unfold t; linarith [min_le_right r d]
  obtain ⟨ε, hε, hv⟩ := Metric.uniformContinuousOn_iff.mp
    ((isCompact_closedBall 0 5).uniformContinuousOn_of_continuous J.continuous.continuousOn)
    t ht
  obtain ⟨n, h, s, hh⟩ := scale_exists hε
  obtain ⟨P, hg, hp⟩ := generic_blocks (fun i : Sample n ↦ J (place h i)) ht
  refine ⟨n, h, P, ⟨s, ?_, ?_⟩, hg, ?_⟩
  · intro i z hz hz'
    exact interior_maximal (hp i).1 isOpen_ball (mem_ball.mpr (by
      rw [dist_comm]
      exact hv _ (mem_closedBall_zero_iff.mpr (s.sample_bounds i).2) _
        (mem_closedBall_zero_iff.mpr hz) (hz'.trans_lt hh)))
  · intro i x hx hx' y hy
    exact hm (mem_thickening_iff.mpr ⟨_, hx, (dist_triangle_right y x _).trans_lt
      ((add_lt_add (mem_ball.mp ((hp i).2 hy)) (mem_ball.mp ((hp i).2 hx'))).trans_le hd')⟩)
  intro i x hx
  exact hs (mem_thickening_iff.mpr ⟨_, mem_image_of_mem J
    (show place h i ∈ annulus from s.sample_bounds i), (mem_ball.mp ((hp i).2 hx)).trans_le hr'⟩)

theorem odd_annulus (J : Pt ≃ₜ Pt) (ha : Fresh a) (hai : ‖J.symm a‖ < 3)
    (ho : IsOpen O) (hu : J '' annulus ⊆ O) (hn : a ∉ O) :
    ∃ S, Sphere id S ∧ parity id a S ≠ 0 ∧ S ⊆ O := by
  obtain ⟨n, h, P, w, hg, hs⟩ := wrapped J ho hu
  exact w.collar.descend hg (split w.positive (by have := w.positive; omega)) w.contact_le
    ha (open_core J) (compact_core J) (mem_ball_zero_iff.mpr hai) ho hn hs

assert_standard_axioms odd_annulus

end TopologyByExample.FixedPointIndex.Cubical.Rim
