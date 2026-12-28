/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Bounded
public import Mathlib.Topology.Connected.Basic
import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Tactic.Linarith

/-!
# Large disjoint subcontinua

Boundary bumping in a closed ball supplies a continuum of controlled
size containing a specified point. Applying this at two sufficiently
distant points gives two disjoint subcontinua with a common lower
bound on their diameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {S : Set X} {x : X} {r : ℝ}

/-- A continuum leaving a closed ball has a large component in the
ball through each point in its intersection with the ball. -/
theorem le_diam_connectedComponentIn_closedBall (hk : IsCompact S)
    (hc : IsPreconnected S) (h : ¬ S ⊆ closedBall x r)
    {y : X} (hy : y ∈ S ∩ closedBall x r) :
    r - dist y x ≤ diam (connectedComponentIn (S ∩ closedBall x r) y) := by
  let T := S ∩ closedBall x r
  have ht : IsCompact T := hk.inter_right isClosed_closedBall
  have he : T = S \ (closedBall x r)ᶜ := by rw [sdiff_compl]
  have hb : (connectedComponentIn T y ∩ closure (closedBall x r)ᶜ).Nonempty := by
    obtain ⟨w, hw, hw'⟩ := not_subset.mp h
    change y ∈ T at hy
    rw [he] at ht hy ⊢
    exact MillerTheory.connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff
      hc ht ⟨w, hw, hw'⟩ hy
  obtain ⟨z, hz, hz'⟩ := hb
  have ho : z ∉ ball x r :=
    closure_minimal (compl_subset_compl.mpr ball_subset_closedBall) isOpen_ball.isClosed_compl hz'
  have hd := dist_le_diam_of_mem (ht.isBounded.subset (connectedComponentIn_subset T y))
    hz (mem_connectedComponentIn hy)
  change r - dist y x ≤ diam (connectedComponentIn T y)
  linarith [not_lt.mp (mt mem_ball.mpr ho), dist_triangle z y x]

/-- Inside a continuum of diameter greater than twice a positive
radius there are two disjoint subcontinua of diameter at least the radius. -/
theorem exists_disjoint_subcontinua_of_lt_diam (hk : IsCompact S) (hc : IsPreconnected S)
    (hr : 0 < r) (hd : r + r < diam S) :
    ∃ A ⊆ S, ∃ B ⊆ S, Disjoint A B ∧ IsCompact A ∧ IsConnected A ∧ r ≤ diam A ∧
      IsCompact B ∧ IsConnected B ∧ r ≤ diam B := by
  have hex : ∃ x ∈ S, ∃ y ∈ S, r + r < dist x y := by
    by_contra! h
    exact hd.not_ge (diam_le_of_forall_dist_le (by linarith) h)
  obtain ⟨x, hx, y, hy, hxy⟩ := hex
  let C (x : X) := connectedComponentIn (S ∩ closedBall x r) x
  have hsub (z : X) : C z ⊆ S ∩ closedBall z r := connectedComponentIn_subset _ _
  have h {z w : X} (hz : z ∈ S) (hw : w ∈ S) (hl : r < dist w z) :
      IsCompact (C z) ∧ IsConnected (C z) ∧ r ≤ diam (C z) := by
    have hm : z ∈ S ∩ closedBall z r := ⟨hz, mem_closedBall_self hr.le⟩
    refine ⟨hk.of_isClosed_subset
      (isClosed_connectedComponentIn_of_isClosed (hk.isClosed.inter isClosed_closedBall) z)
      ((hsub z).trans inter_subset_left), isConnected_connectedComponentIn_iff.mpr hm, ?_⟩
    have hn : ¬ S ⊆ closedBall z r := fun h ↦ hl.not_ge (mem_closedBall.mp (h hw))
    simpa [C] using le_diam_connectedComponentIn_closedBall hk hc hn hm
  obtain ⟨ha, ha', ha''⟩ := h hx hy (by rw [dist_comm]; linarith)
  exact ⟨C x, (hsub x).trans inter_subset_left, C y, (hsub y).trans inter_subset_left,
    (closedBall_disjoint_closedBall hxy).mono ((hsub x).trans inter_subset_right)
      ((hsub y).trans inter_subset_right), ha, ha', ha'', h hy hx (by linarith)⟩

end TopologyByExample
