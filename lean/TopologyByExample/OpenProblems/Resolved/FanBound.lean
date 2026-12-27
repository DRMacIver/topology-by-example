/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.UniformConvergence
public import TopologyByExample.OpenProblems.Resolved.FanChains
public import TopologyByExample.OpenProblems.Resolved.FanRank

/-!
# A countable bound on the images and the subspaces of a path connected compact space

Let `M` be a path connected compact metrizable space. There is a countable ordinal `α` such that
no continuous image of `M` carries a continuous real function for which the derivative of order
`α`, taken along the points reachable from a base point in `n` steps of oscillation at most `1/2`,
is nonempty. If any two subcontinua of `M` have a preconnected intersection, the same holds for
the path connected compact spaces that embed in `M`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Ordinal
open TopologyByExample.FanRank TopologyByExample.FanChains

namespace TopologyByExample.FanBound

universe u v

/-- The points reachable from `v` in `n` steps on each of which `q` oscillates by at most `1/2`. -/
def Steps {Y : Type v} [TopologicalSpace Y] (q : Y → ℝ) (v : Y) (n : ℕ) : Set Y :=
  {y | Reach (fun a b ↦ |q a - q b| ≤ 1 / 2) n v y}

theorem half_local {Y : Type v} [TopologicalSpace Y] {q : Y → ℝ} (hq : Continuous q) (x : Y) :
    ∃ W ∈ 𝓝 x, ∀ y ∈ W, ∀ z ∈ W, |q y - q z| ≤ 1 / 2 := by
  refine ⟨q ⁻¹' Metric.ball (q x) (1 / 4),
    hq.continuousAt (Metric.ball_mem_nhds _ (by norm_num)), fun y hy z hz ↦ ?_⟩
  have h1 : dist (q y) (q x) < 1 / 4 := hy
  have h2 : dist (q z) (q x) < 1 / 4 := hz
  have h3 := dist_triangle_right (q y) (q z) (q x)
  rw [← Real.dist_eq]
  linarith

theorem exists_bound (M : Type u) [TopologicalSpace M] [CompactSpace M]
    [TopologicalSpace.MetrizableSpace M] [PathConnectedSpace M] :
    ∃ α < ω₁, ∀ (Y : Type v) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
      [PathConnectedSpace Y] (q : Y → ℝ), Continuous q → ∀ v : Y,
      (derived (Steps q v) α).Nonempty →
        (¬ ∃ f : M → Y, Continuous f ∧ Function.Surjective f) ∧
        ((∀ A B : Set M, IsCompact A ∧ IsConnected A → IsCompact B ∧ IsConnected B →
          IsPreconnected (A ∩ B)) → ¬ ∃ f : Y → M, IsEmbedding f) := by
  let _ : MetricSpace M := TopologicalSpace.metrizableSpaceMetric M
  obtain ⟨p⟩ : Nonempty M := inferInstance
  let r (N : ℕ) (a b : M) : Prop := dist a b ≤ 1 / ((N : ℝ) + 1)
  let R (N n : ℕ) : Set M := {x | Reach (r N) n p x}
  have hRc (N n : ℕ) : IsClosed (R N n) :=
    isClosed_reach (r := r N) (isClosed_le continuous_dist continuous_const) n p
  have hRm (N : ℕ) : Monotone (R N) := fun _ _ h _ hx ↦ Reach.mono hx h
  have hRU (N : ℕ) : ⋃ n, R N n = Set.univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr (exists_reach (fun y ↦ ?_) p x)
    have hpos : (0 : ℝ) < 1 / ((N : ℝ) + 1) := by positivity
    refine ⟨Metric.ball y (1 / ((N : ℝ) + 1) / 2), Metric.ball_mem_nhds _ (by positivity),
      fun a ha b hb ↦ ?_⟩
    have h1 : dist a y < 1 / ((N : ℝ) + 1) / 2 := ha
    have h2 : dist b y < 1 / ((N : ℝ) + 1) / 2 := hb
    have h3 := dist_triangle_right a b y
    change dist a b ≤ 1 / ((N : ℝ) + 1)
    linarith
  choose a ha hae using fun N ↦ exists_derived_eq_empty (R N) (hRc N) (hRU N)
  refine ⟨⨆ N, a N, iSup_lt_omega_one ha, fun Y _ _ _ _ q hq v hne ↦ ?_⟩
  obtain ⟨y, hy⟩ := hne
  have hempty (N : ℕ) (x : M) (hx : x ∈ derived (R N) (⨆ N, a N)) : False := by
    have h := derived_anti (R N) (Ordinal.le_iSup a N) hx
    rw [hae N] at h
    exact h
  constructor
  · rintro ⟨f, hf, hfs⟩
    have huc := CompactSpace.uniformContinuous_of_continuous (hq.comp hf)
    obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.mp huc (1 / 2) (by norm_num)
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
    obtain ⟨k, hk⟩ := exists_reach (half_local hq) v (f p)
    have hrel (a b : M) (hab : r N a b) : |q (f a) - q (f b)| ≤ 1 / 2 := by
      have := h (lt_of_le_of_lt hab hN)
      rw [Real.dist_eq] at this
      exact this.le
    have hstep (n : ℕ) : ∃ m, ∀ x, x ∈ R N n → f x ∈ Steps q v m :=
      ⟨k + n, fun x hx ↦ hk.trans (Reach.map hf hrel hx)⟩
    obtain ⟨x, hx, -⟩ := exists_mem_derived_of_surjective (hRm N) hf hfs hstep _ y hy
    exact hempty N x hx
  · rintro hu ⟨f, hf⟩
    let _ : MetricSpace Y := hf.comapMetricSpace f
    have huc := CompactSpace.uniformContinuous_of_continuous hq
    obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.mp huc (1 / 2) (by norm_num)
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
    obtain ⟨k, hk⟩ : ∃ k, f v ∈ R N k := by
      rw [← mem_iUnion, hRU N]
      exact mem_univ _
    refine hempty N (f y) (map_mem_derived (S := Steps q v) (R := R N) hf.continuous
      (fun n ↦ ⟨k + n, fun x hx ↦ ?_⟩) _ y hy)
    refine Reach.comap hu hf (fun a b hab ↦ ?_) (hk.symm.trans hx)
    have : dist (q a) (q b) < 1 / 2 := h (lt_of_le_of_lt hab hN)
    rw [Real.dist_eq] at this
    exact this.le

end TopologyByExample.FanBound
