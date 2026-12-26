/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Theorems.Banach.Frechet.Limit
import Mathlib.Tactic.Linarith

/-!
# Countable avoidance with continuous error bounds

Suppose selections of a closed-valued field can be perturbed within
any positive continuous tolerance to miss one closed obstacle. For a
Gδ target, iterate over the closed pieces of its complement. Nested
error bounds preserve all previously attained conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [MetricSpace E] {F : X → Set E} {Y : Set E}

private structure SelectionBall (F : X → Set E) where
  f : X → E
  r : X → ℝ
  continuous : Continuous f
  mem : ∀ x, f x ∈ F x
  continuous_r : Continuous r
  pos : ∀ x, 0 < r x

/-- Fine approximation by selections avoiding individual closed sets
disjoint from the target. -/
def CanAvoidClosed (F : X → Set E) (Y : Set E) : Prop :=
  ∀ A : Set E, IsClosed A → Disjoint Y A →
    ∀ f : X → E, Continuous f → (∀ x, f x ∈ F x) →
      ∀ d : X → ℝ, Continuous d → (∀ x, 0 < d x) →
        ∃ z : X → E, Continuous z ∧ (∀ x, z x ∈ F x) ∧
          (∀ x, dist (z x) (f x) ≤ d x) ∧ ∀ x, z x ∉ A

private theorem refine_selection_ball (h : CanAvoidClosed F Y) (b : SelectionBall F)
    {U : Set E} (ho : IsOpen U) (hs : Y ⊆ U) :
    ∃ t : SelectionBall F, (∀ x, dist (b.f x) (t.f x) ≤ b.r x / 2) ∧
      (∀ x, t.r x ≤ b.r x / 2) ∧ ∀ x, closedBall (t.f x) (t.r x) ⊆ U := by
  obtain ⟨f, hf, hm, hd, he⟩ := h _ ho.isClosed_compl (disjoint_compl_right.mono_left hs)
    b.f b.continuous b.mem _ (b.continuous_r.div_const 2) (fun x ↦ half_pos (b.pos x))
  have hdist (x : X) : dist (b.f x) (f x) ≤ b.r x / 2 := (dist_comm _ _).trans_le (hd x)
  rcases eq_empty_or_nonempty Uᶜ with hu | hu
  · exact ⟨⟨f, _, hf, hm, b.continuous_r.div_const 2, fun x ↦ half_pos (b.pos x)⟩,
      hdist, fun _ ↦ le_rfl, fun x ↦ by rw [compl_empty_iff.mp hu]; exact subset_univ _⟩
  have hp (x) : 0 < infDist (f x) Uᶜ :=
    (ho.isClosed_compl.notMem_iff_infDist_pos hu).mp (he x)
  let r (x : X) := min (b.r x / 2) (infDist (f x) Uᶜ / 2)
  refine ⟨⟨f, r, hf, hm, (b.continuous_r.div_const _).min
    (((continuous_infDist_pt _).comp hf).div_const _),
    fun x ↦ lt_min (half_pos (b.pos x)) (half_pos (hp x))⟩,
    hdist, fun _ ↦ min_le_left _ _, fun x z hz ↦ ?_⟩
  have hle : dist z (f x) ≤ infDist (f x) Uᶜ / 2 :=
    (mem_closedBall.mp hz).trans (min_le_right _ _)
  exact not_not.mp (notMem_of_dist_lt_infDist ((dist_comm _ _).trans_lt
    (hle.trans_lt (half_lt_self (hp x)))))

/-- Achieve countably many simultaneous avoidance conditions using an
arbitrarily small continuous error bound. -/
theorem CanAvoidClosed.exists_selection [CompleteSpace E] (h : CanAvoidClosed F Y)
    (hcl : ∀ x, IsClosed (F x)) (hY : IsGδ Y)
    {f : X → E} (hf : Continuous f) (hm : ∀ x, f x ∈ F x)
    {d : X → ℝ} (hd : Continuous d) (hp : ∀ x, 0 < d x) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ F x ∩ Y) ∧ ∀ x, dist (f x) (g x) ≤ d x := by
  obtain ⟨U, ho, hu⟩ := hY.eq_iInter_nat
  choose step hstep hr hs using fun n (a : SelectionBall F) ↦
    refine_selection_ball h a (ho n) (hu.le.trans (iInter_subset U n))
  let a : ℕ → SelectionBall F := Nat.rec
    ⟨f, fun x ↦ min (d x) 1, hf, hm, hd.min continuous_const, fun x ↦ lt_min (hp x) zero_lt_one⟩
    step
  have hrad (n : ℕ) (x : X) : (a (n + 1)).r x ≤ (a n).r x / 2 := hr n (a n) x
  have hdiff (n : ℕ) (x : X) : dist ((a n).f x) ((a (n + 1)).f x) ≤ (a n).r x / 2 :=
    hstep n (a n) x
  have hb (n : ℕ) (x : X) : (a n).r x ≤ 1 / (2 : ℝ) ^ n := by
    induction n with
    | zero =>
      rw [pow_zero, div_one]
      exact min_le_right (d x) 1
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
  refine ⟨g, hg, fun x ↦ ⟨(hcl x).mem_of_tendsto (ht.tendsto_at x)
    (.of_forall fun i ↦ (a i).mem x), hu.ge (mem_iInter.mpr fun n ↦ ?_)⟩,
    fun x ↦ (hball 0 x).trans (min_le_left _ _)⟩
  exact hs n (a n) x (mem_closedBall.mpr ((dist_comm _ _).trans_le (hball (n + 1) x)))

end TopologyByExample.Banach
