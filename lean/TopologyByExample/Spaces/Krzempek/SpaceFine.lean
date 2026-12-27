/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Space
public import TopologyByExample.Spaces.Krzempek.Averages

/-!
# The tripled space is arc-like

Use the `n`-th average as the initial value and read position `n` of the
resulting thread. Away from the ends equality of readings forces equality
of the branch choices up to this position. At an end compare both threads
with the one starting at the corresponding endpoint of the row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

theorem Fine.image {X Y : Type*} [MetricSpace X] [MetricSpace Y] [CompactSpace X]
    {p : ℕ → C(X, I)} (h : Fine p) {f : X → Y} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ n ≥ N, ∀ x y, p n x = p n y → dist (f x) (f y) < ε := by
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hf) ε hε
  obtain ⟨N, hN⟩ := h δ hδ
  exact ⟨N, fun n hn x y he ↦ hu (hN n hn x y he)⟩

theorem run_estimate {A : C(Row, I)} (ha : Fixed A) {ε : ℝ} (hp : 0 < ε)
    (hb : ∀ x y, A x = A y → dist (parameter x) (parameter y) < ε / 2)
    {x y : Row} {c d : Code} {n k : ℕ} (h : run c (A x) n = run d (A y) n) (hk : k ≤ n) :
    dist (run c (parameter x) k) (run d (parameter y) k) ≤ ε := by
  have he := run_start h
  by_cases h' : A x = 0 ∨ A x = 1
  · obtain ⟨u, hu, ht⟩ : ∃ u, A x = A u ∧ parameter u = A x := by
      rcases h' with hl | hr
      · exact ⟨left, hl.trans ha.1.symm, parameter_left.trans hl.symm⟩
      · exact ⟨right, hr.trans ha.2.symm, parameter_right.trans hr.symm⟩
    have hw : run c (parameter u) k = run d (parameter u) k := by
      rw [ht]
      exact (run_back h hk).trans (congrArg (fun v ↦ run d v k) he.symm)
    apply (dist_triangle _ (run c (parameter u) k) _).trans
    refine (add_le_add ((run_dist _ _ _ _).trans (hb x u hu).le) ?_).trans (add_halves ε).le
    rw [hw]
    exact (run_dist _ _ _ _).trans (hb u y (hu.symm.trans he)).le
  · rw [run_congr (c := c) (d := d) (n := k) (fun j hj ↦
      code_eq h (not_or.mp h').1 (not_or.mp h').2 (hj.trans_le hk)) (parameter x)]
    exact (run_dist _ _ _ _).trans ((hb x y he).le.trans (half_le_self hp.le))

theorem fixed_avg (n : ℕ) : Fixed (avg n) := ⟨avg_left n, avg_right n⟩

/-- Diagonal sequence of interval charts on the tripled space. -/
def diagonal (n : ℕ) : C(Space, I) := stage (fixed_avg n) n

theorem diagonal_surjective (n : ℕ) : Surjective (diagonal n) :=
  stage_surjective (fixed_avg n) (avg_surjective n) n

theorem diagonal_fine : letI := spaceMetric
    Fine diagonal := by
  let := spaceMetric
  let := rowMetric
  intro ε hε
  let p (k : ℕ) : C(Space, Row × I) := base.prodMk (thread k)
  have he : ∀ x y, (∀ k, p k x = p k y) → x = y :=
    fun _ _ h ↦ space_ext (congrArg (fun v : Row × I ↦ v.1) (h 0))
      (fun k ↦ congrArg (fun v : Row × I ↦ v.2) (h k))
  obtain ⟨m, hm⟩ := finite_control p he hε
  obtain ⟨N, hN⟩ := avg_fine (error m) (error_pos m)
  obtain ⟨M, hM⟩ := Fine.image avg_fine parameter.continuous (half_pos (error_pos m))
  refine ⟨max m (max N M), fun n hn z w hw ↦ hm z w fun k hk ↦ ?_⟩
  obtain ⟨⟨x, c⟩, rfl⟩ := pack_surjective z
  obtain ⟨⟨y, d⟩, rfl⟩ := pack_surjective w
  simp only [diagonal, stage_pack] at hw
  rw [Prod.dist_eq]
  exact max_le (hN n (by omega) x y (run_start hw)).le
    (run_estimate (fixed_avg n) (error_pos m) (hM n (by omega)) hw (by omega))

end TopologyByExample.Krzempek
