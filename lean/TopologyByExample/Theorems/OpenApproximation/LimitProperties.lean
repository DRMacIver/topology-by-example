/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenApproximation.Tubes

/-!
# Single-valuedness and lower semicontinuity at the limit

A spatial point determines its quotient parameter uniquely. Conversely, all exact
witnesses at one parameter are approached from every sufficiently close parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

namespace Scheme

variable {X Y Z : Type} [MetricSpace X] [MetricSpace Y] [MetricSpace Z] (D : Scheme X Y Z)

private theorem tail {n m : ℕ} (hnm : n ≤ m) {x : X} (hx : x ∈ D.A m) :
    dist (D.f n x) (D.f m x) ≤ 2 * scale n - 2 * scale m := by
  induction m, hnm using Nat.le_induction with
  | base => simp
  | succ m _ ih =>
    have h := ih (D.anti_A m.le_succ hx)
    refine (dist_triangle _ (D.f m x) _).trans ?_
    rw [scale_succ]
    linarith [D.move m x hx]

/-- The forward maps converge at every exact witness to the corresponding
quotient parameter. -/
theorem tends {y : Y} {x : X} (h : (y, x) ∈ D.limit) :
    Tendsto (fun n ↦ D.f n x) atTop (𝓝 (D.q y)) := by
  choose z hz hd using fun m ↦ (D.at_level m h).2.2
  have ht : Tendsto z atTop (𝓝 x) := by
    apply tendsto_iff_dist_tendsto_zero.mpr
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds radius_zero
      (fun _ ↦ dist_nonneg) fun m ↦ (dist_comm _ _).trans_le (hd m)
  have hB (m) := (D.at_level m h).1
  have hA (m) := (D.R m).subset y (hB m) (hz m)
  have bound (n) : dist (D.f n x) (D.q y) ≤ 2 * scale n := by
    have h' : Tendsto z atTop (𝓝[D.A n] x) :=
      tendsto_nhdsWithin_iff.mpr ⟨ht, (eventually_ge_atTop n).mono
        fun m hm ↦ D.anti_A hm (hA m)⟩
    have ht' := ((D.continuous_f n x (D.at_level n h).2.1).tendsto.comp h').dist
      (tendsto_const_nhds (x := D.q y))
    refine le_of_tendsto ht' ((eventually_ge_atTop n).mono fun m hm ↦ ?_)
    exact (dist_triangle _ (D.f m (z m)) _).trans (by
      dsimp
      linarith [D.tail hm (hA m), D.error m y (hB m) _ (hz m), scale_pos m])
  have h₂ : Tendsto (fun n ↦ 2 * scale n) atTop (𝓝 0) := by
    simpa using scale_zero.const_mul 2
  exact tendsto_iff_dist_tendsto_zero.mpr
    (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h₂
      (fun _ ↦ dist_nonneg) bound)

/-- The spatial point determines a unique parameter in the quotient. -/
theorem unique {y z : Y} {x : X} (h : (y, x) ∈ D.limit) (h' : (z, x) ∈ D.limit) :
    D.q y = D.q z := tendsto_nhds_unique (D.tends h) (D.tends h')

/-- The exact relation is saturated on quotient fibres. -/
theorem saturation {y z : Y} {x : X} (h : (y, x) ∈ D.limit) (hz : z ∈ D.parameters)
    (he : D.q y = D.q z) : (z, x) ∈ D.limit := by
  apply mem_iInter.mpr
  intro n
  obtain ⟨hy, hx, w, hw, hd⟩ := D.at_level n h
  have hz' := D.parameters_subset n hz
  exact ⟨hz', hx, w, (D.saturated n y hy z hz' he) ▸ hw, hd⟩

/-- Lower semicontinuity of the exact inverse relation. -/
theorem lower {y : Y} {x : X} (h : (y, x) ∈ D.limit)
    (U : Set X) (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ ∀ z ∈ V, z ∈ D.parameters →
      ∃ w ∈ U, (z, w) ∈ D.limit := by
  obtain ⟨ε, hε, he⟩ := Metric.isOpen_iff.mp ho x hx
  obtain ⟨n, hn⟩ := (radius_zero.eventually
    (gt_mem_nhds (half_pos hε))).exists
  obtain ⟨hy, _, t, ht, hd⟩ := D.at_level n h
  have ht' : t ∈ Metric.ball x (ε / 2) :=
    Metric.mem_ball.mpr ((dist_comm _ _).trans_lt (hd.trans_lt hn))
  obtain ⟨V, hV, hyV, hV'⟩ := (D.R n).lower y hy _ Metric.isOpen_ball ⟨t, ht, ht'⟩
  refine ⟨V, hV, hyV, ?_⟩
  intro z hz hz'
  obtain ⟨a, ha, ha'⟩ := hV' z hz (D.parameters_subset _ hz')
  obtain ⟨w, hw, hw'⟩ := D.extend hz' ha
  refine ⟨w, he (Metric.mem_ball.mpr ?_), hw⟩
  refine (dist_triangle _ a _).trans_lt ?_
  exact (add_lt_add ((dist_comm _ _).trans_lt (hw'.trans_lt hn))
    (Metric.mem_ball.mp ha')).trans_eq (add_halves ε)

/-- Initial witnesses far enough apart give different limiting witnesses. -/
theorem nontrivial {y : Y} (hy : y ∈ D.parameters) {u v : X}
    (hu : u ∈ (D.R 0).value y) (hv : v ∈ (D.R 0).value y) (hd : 1 / 8 < dist u v) :
    {x | (y, x) ∈ D.limit}.Nontrivial := by
  obtain ⟨x, hx, hdx⟩ := D.extend hy hu
  obtain ⟨z, hz, hdz⟩ := D.extend hy hv
  refine ⟨x, hx, z, hz, ?_⟩
  intro he
  subst z
  norm_num [radius, scale] at hdx hdz
  linarith [dist_triangle u x v, dist_comm x v]

end Scheme

end TopologyByExample.OpenApproximation
