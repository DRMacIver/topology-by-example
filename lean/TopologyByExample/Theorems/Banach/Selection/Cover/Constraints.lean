/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Semicontinuity.Defs
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Analysis.Convex.PartitionOfUnity
import TopologyByExample.Theorems.Banach.Frechet.Limit
import Mathlib.Tactic.Linarith

/-!
# Simultaneous open constraints on continuous selections

Whenever each of a countable family of open graphs can be entered
by an arbitrarily fine perturbation, a single continuous selection
can attain all the constraints. Continuous radii of closed tubes
ensure that the uniform limit retains the earlier constraints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [MetricSpace E]

/-- A continuous positive radius of a tube in an open graph
around a specified continuous selection. -/
theorem exists_continuous_radius_of_open_graph {U : X → Set E} (ho : HasOpenCGraph U)
    {f : X → E} (hf : Continuous f) (hm : ∀ x, f x ∈ U x) :
    ∃ d : X → ℝ, Continuous d ∧ (∀ x, 0 < d x) ∧ ∀ x, closedBall (f x) (d x) ⊆ U x := by
  let T (x : X) := {r : ℝ | 0 < r ∧ closedBall (f x) r ⊆ U x}
  have hcv (x : X) : Convex ℝ (T x) := by
    rw [convex_iff_ordConnected]
    exact ⟨fun _ ha _ hb _ ht ↦
      ⟨ha.1.trans_le ht.1, (closedBall_subset_closedBall ht.2).trans hb.2⟩⟩
  have hloc (x : X) : ∃ r : ℝ, ∀ᶠ y in 𝓝 x, r ∈ T y := by
    obtain ⟨V, W, hv, hw, hx, hf', hs⟩ :=
      isOpen_prod_iff.mp ho x (f x) (hm x)
    obtain ⟨r, hr, hsub⟩ := nhds_basis_closedBall.mem_iff.mp (hw.mem_nhds hf')
    refine ⟨r / 2, ?_⟩
    filter_upwards [hv.mem_nhds hx,
      hf.continuousAt.preimage_mem_nhds (ball_mem_nhds (f x) (half_pos hr))] with y hy hy'
    refine ⟨half_pos hr, fun z hz ↦ hs (show (y, z) ∈ V ×ˢ W from ⟨hy, hsub ?_⟩)⟩
    exact mem_closedBall.mpr ((dist_triangle z (f y) _).trans
      ((add_le_add (mem_closedBall.mp hz) (mem_ball.mp hy').le).trans (add_halves _).le))
  obtain ⟨d, hd⟩ := exists_continuous_forall_mem_convex_of_local_const hcv hloc
  exact ⟨d, d.continuous, fun x ↦ (hd x).1, fun x ↦ (hd x).2⟩

private structure ConstraintBall (H : X → Set E) where
  f : X → E
  r : X → ℝ
  continuous : Continuous f
  mem : ∀ x, f x ∈ H x
  continuous_r : Continuous r
  pos : ∀ x, 0 < r x

/-- Countable simultaneous constraints on selections of a closed-valued
field. The hypotheses allow each constraint individually to be met
within any specified positive continuous tolerance. -/
theorem exists_near_selection_of_open_constraints [CompleteSpace E] {H : X → Set E}
    (hcl : ∀ x, IsClosed (H x)) {U : ℕ → X → Set E} (ho : ∀ n, HasOpenCGraph (U n))
    (h : ∀ n : ℕ, ∀ f : X → E, Continuous f → (∀ x, f x ∈ H x) →
      ∀ d : X → ℝ, Continuous d → (∀ x, 0 < d x) →
      ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ H x ∩ U n x) ∧ ∀ x, dist (f x) (g x) < d x)
    {f : X → E} (hf : Continuous f) (hm : ∀ x, f x ∈ H x)
    {d : X → ℝ} (hd : Continuous d) (hp : ∀ x, 0 < d x) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ H x) ∧
      (∀ n x, g x ∈ U n x) ∧ ∀ x, dist (f x) (g x) < d x := by
  have refineBall (n : ℕ) (b : ConstraintBall H) :
      ∃ t : ConstraintBall H, (∀ x, dist (b.f x) (t.f x) ≤ b.r x / 2) ∧
        (∀ x, t.r x ≤ b.r x / 2) ∧ ∀ x, closedBall (t.f x) (t.r x) ⊆ U n x := by
    obtain ⟨g, hg, hmem, hdist⟩ := h n _ b.continuous b.mem _
      (b.continuous_r.div_const 2) (fun x ↦ half_pos (b.pos x))
    obtain ⟨r, hr, hpos, hs⟩ := exists_continuous_radius_of_open_graph (ho n) hg
      (fun x ↦ (hmem x).2)
    exact ⟨⟨g, fun x ↦ min (b.r x / 2) (r x), hg, fun x ↦ (hmem x).1,
      (b.continuous_r.div_const 2).min hr, fun x ↦ lt_min (half_pos (b.pos x)) (hpos x)⟩,
      fun x ↦ (hdist x).le, fun _ ↦ min_le_left _ _,
      fun x ↦ (closedBall_subset_closedBall (min_le_right _ _)).trans (hs x)⟩
  choose step hstep hr hs using refineBall
  let a : ℕ → ConstraintBall H := Nat.rec
    ⟨f, fun x ↦ min (d x / 2) 1, hf, hm, (hd.div_const 2).min continuous_const,
      fun x ↦ lt_min (half_pos (hp x)) zero_lt_one⟩ step
  have hrad (n : ℕ) (x : X) : (a (n + 1)).r x ≤ (a n).r x / 2 := hr n (a n) x
  have hdiff (n : ℕ) (x : X) : dist ((a n).f x) ((a (n + 1)).f x) ≤ (a n).r x / 2 :=
    hstep n (a n) x
  have hb (n : ℕ) (x : X) : (a n).r x ≤ 1 / (2 : ℝ) ^ n := by
    induction n with
    | zero =>
      rw [pow_zero, div_one]
      exact min_le_right (d x / 2) 1
    | succ n ih =>
      rw [pow_succ, ← div_div]
      exact (hrad n x).trans (div_le_div_of_nonneg_right ih (by norm_num))
  obtain ⟨g, hg, ht⟩ := Frechet.geometric_limit (fun n ↦ (a n).f) (fun n ↦ (a n).continuous)
    (fun n x ↦ (hdiff n x).trans ((half_le_self ((a n).pos x).le).trans (hb n x)))
  have hball (n : ℕ) (x : X) : dist ((a n).f x) (g x) ≤ (a n).r x := by
    apply le_of_tendsto (tendsto_const_nhds.dist (ht.tendsto_at x))
    filter_upwards [eventually_ge_atTop n] with m hnm
    suffices dist ((a n).f x) ((a m).f x) + (a m).r x ≤ (a n).r x from
      (le_add_of_nonneg_right ((a m).pos x).le).trans this
    induction m, hnm using Nat.le_induction with
    | base => simp
    | succ m _ ih =>
      linarith [hdiff m x, hrad m x, dist_triangle ((a n).f x) ((a m).f x) ((a (m + 1)).f x)]
  exact ⟨g, hg, fun x ↦ (hcl x).mem_of_tendsto (ht.tendsto_at x)
    (.of_forall fun i ↦ (a i).mem x),
    fun n x ↦ hs n (a n) x (mem_closedBall.mpr ((dist_comm _ _).trans_le (hball (n + 1) x))),
    fun x ↦ ((hball 0 x).trans (min_le_left _ _)).trans_lt (half_lt_self (hp x))⟩

end TopologyByExample.Banach
