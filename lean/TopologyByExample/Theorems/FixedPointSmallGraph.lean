/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGraphBaire
import Mathlib.Tactic.Linarith

/-!
# Countably many graph conditions by a small isotopy

Restrict to a ball around the stationary isotopy in the space of
isotopies supported in the prescribed region. In its closure the
support is preserved and the displacements are still small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {X : Type} [MetricSpace X] [CompactSpace X]

/-- Obtain all the graph conditions with arbitrarily small displacement
if each one is achievable by arbitrarily small corrections. -/
theorem small_graph_avoidance {h : X → X} (hh : Continuous h) (O : Set X)
    {R : ℕ → Set (X × X)} (hr : ∀ n, IsClosed (R n))
    (hstep : ∀ F ∈ supportedIn O, ∀ n, ∀ δ : ℝ, 0 < δ →
      ∃ G ∈ supportedIn O, (∀ t x, dist (G.map t x) x < δ) ∧
        ∀ x, (x, G.map 1 (F.map 1 (h x))) ∉ R n)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ n x, (x, H.map 1 (h x)) ∉ R n := by
  let Y := supportedIn O ∩ ball (refl X) (ε / 2)
  have hy : Y.Nonempty := ⟨refl X, refl_mem_supportedIn O, mem_ball_self (half_pos hε)⟩
  have step (F) (hf : F ∈ Y) (n) (r : ℝ) (hr : 0 < r) :
      ∃ G ∈ Y, dist G F < r ∧ ∀ x, (x, G.map 1 (h x)) ∉ R n := by
    have hd : 0 < ε / 2 - dist F (refl X) := sub_pos.mpr (mem_ball.mp hf.2)
    obtain ⟨δ, hδ, hclose⟩ := F.postcompose_small (lt_min hr hd)
    obtain ⟨G, hg, hdist, hmiss⟩ := hstep F hf.1 n δ hδ
    obtain ⟨h₁, h₂⟩ := lt_min_iff.mp (hclose G hdist)
    refine ⟨F.trans G, ⟨trans_mem_supportedIn hf.1 hg, mem_ball.mpr ?_⟩, h₁, hmiss⟩
    linarith only [h₂, dist_triangle (F.trans G) F (refl X)]
  obtain ⟨F, hf, hmiss⟩ := graph_avoids_in_closure hh hy hr step
  have hF : F ∈ supportedIn O :=
    closure_minimal inter_subset_left (isClosed_supportedIn O) hf
  have hD : F ∈ closedBall (refl X) (ε / 2) :=
    closure_minimal (inter_subset_right.trans ball_subset_closedBall) isClosed_closedBall hf
  exact ⟨F, hF, ((dist_lt_iff hε).mp ((mem_closedBall.mp hD).trans_lt (half_lt_self hε))).1,
    hmiss⟩

end TopologyByExample.FixedPointIndex.Isotopy
