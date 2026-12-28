/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Crossing
public import MLC.FirstVariation
public import MLC.Passage
public import Mathlib.Analysis.Complex.LocallyUniformLimit

@[expose] public section

/-! # Visits, Holomorphic Limits

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Visits

open MLC.Near (Cyc Schottky)
open MLC.Near.Cyc (lim lim_k lim_s)
open MLC.Passage (V E X cover ell hq g)

/-! ## Limits along an ultrafilter -/

lemma exists_ulim {ι : Type*} (U : Ultrafilter ι) {x : ι → ℂ} {B : ℝ} (h : ∀ᶠ ν in U, ‖x ν‖ ≤ B) :
    ∃ a : ℂ, ‖a‖ ≤ B ∧ Tendsto x U (𝓝 a) := by
  obtain ⟨a, ha, h1⟩ := (isCompact_closedBall (0 : ℂ) B).ultrafilter_le_nhds (U.map x) (by
    rw [le_principal_iff]
    show ∀ᶠ ν in (U : Filter ι), x ν ∈ closedBall 0 B
    filter_upwards [h] with ν hν using by simpa using hν)
  exact ⟨a, by simpa using ha, h1⟩

lemma exists_ulim_mem {ι Y : Type*} [TopologicalSpace Y] (U : Ultrafilter ι) {x : ι → Y} {K : Set Y}
    (hK : IsCompact K) (h : ∀ᶠ ν in U, x ν ∈ K) : ∃ a ∈ K, Tendsto x U (𝓝 a) := by
  obtain ⟨a, ha, h1⟩ := hK.ultrafilter_le_nhds (U.map x) (by
    rw [le_principal_iff]; exact h)
  exact ⟨a, ha, h1⟩

/-- **The normal family argument**: a locally bounded family of holomorphic functions on a disk has a holomorphic
limit along every ultrafilter, the convergence is continuous, and the derivatives converge. -/
lemma holo_limit' {ι : Type*} (U : Ultrafilter ι) {g : ι → ℂ → ℂ} {a : ℂ} {R : ℝ}
    (hd : ∀ᶠ ν in U, DifferentiableOn ℂ (g ν) (ball a R))
    (hb : ∀ z ∈ ball a R, ∃ r > 0, ball z r ⊆ ball a R ∧ ∃ S : ℝ, ∀ᶠ ν in U, ∀ y ∈ ball z r, ‖g ν y‖ ≤ S) :
    ∃ G : ℂ → ℂ, DifferentiableOn ℂ G (ball a R) ∧ (∀ z ∈ ball a R, Tendsto (fun ν => g ν z) U (𝓝 (G z))) ∧
      (∀ (x : ι → ℂ) (z : ℂ), z ∈ ball a R → Tendsto x U (𝓝 z) → Tendsto (fun ν => g ν (x ν)) U (𝓝 (G z))) ∧
      ∀ z ∈ ball a R, Tendsto (fun ν => deriv (g ν) z) U (𝓝 (deriv G z)) := by
  have h0 : ∀ z : ℂ, ∃ w : ℂ, z ∈ ball a R → Tendsto (fun ν => g ν z) U (𝓝 w) := fun z => by
    by_cases hz : z ∈ ball a R
    · obtain ⟨r, hr, -, S, hS⟩ := hb z hz
      obtain ⟨w, -, hw⟩ := exists_ulim U (x := fun ν => g ν z) (B := S) (hS.mono fun ν h => h z (mem_ball_self hr))
      exact ⟨w, fun _ => hw⟩
    · exact ⟨0, fun h => absurd h hz⟩
  choose G hG using h0
  -- a Lipschitz bound near `z`
  have hL : ∀ z ∈ ball a R, ∃ r > 0, ∃ D : ℝ, 0 ≤ D ∧ ball z r ⊆ ball a R ∧ (∀ᶠ ν in U, ∀ y ∈ ball z r,
      ‖g ν y - g ν z‖ ≤ D * ‖y - z‖) ∧ ∀ y ∈ ball z r, ‖G y - G z‖ ≤ D * ‖y - z‖ := by
    intro z hz
    obtain ⟨r, hr, hsub, S, hb'⟩ := hb z hz
    have hS : 0 ≤ S := by
      obtain ⟨ν, hν⟩ := hb'.exists
      exact (norm_nonneg _).trans (hν z (mem_ball_self hr))
    have h1 : ∀ᶠ ν in U, ∀ y ∈ ball z r, ‖g ν y - g ν z‖ ≤ 2 * S / r * ‖y - z‖ := by
      filter_upwards [hd, hb'] with ν h1 h2 y hy
      exact MLC.Near.osc (h1.mono hsub) h2 hy
    refine ⟨r, hr, 2 * S / r, by positivity, hsub, h1, fun y hy => ?_⟩
    exact le_of_tendsto ((hG y (hsub hy)).sub (hG z hz)).norm (h1.mono fun ν h => h y hy)
  have hloc : TendstoLocallyUniformlyOn g G U (ball a R) := by
    rw [Metric.tendstoLocallyUniformlyOn_iff]
    intro ε hε z hz
    obtain ⟨r, hr, D, hD, hsub, h1, h2⟩ := hL z hz
    have hr' : 0 < min r (ε / (3 * (D + 1))) := by positivity
    refine ⟨ball z (min r (ε / (3 * (D + 1)))), mem_nhdsWithin_of_mem_nhds (ball_mem_nhds z hr'), ?_⟩
    filter_upwards [h1, Metric.tendsto_nhds.1 (hG z hz) (ε / 3) (by positivity)] with ν h3 h4 y hy
    have hy1 : y ∈ ball z r := ball_subset_ball (min_le_left _ _) hy
    have hy2 : D * ‖y - z‖ ≤ ε / 3 := by
      have h5 : ‖y - z‖ < ε / (3 * (D + 1)) := by
        rw [mem_ball_iff_norm] at hy; exact hy.trans_le (min_le_right _ _)
      rw [lt_div_iff₀ (by positivity)] at h5
      nlinarith [norm_nonneg (y - z)]
    rw [dist_eq_norm] at h4
    rw [dist_eq_norm]
    calc ‖G y - g ν y‖ = ‖(G y - G z) - (g ν z - G z) - (g ν y - g ν z)‖ := by congr 1; ring
      _ ≤ ‖G y - G z‖ + ‖g ν z - G z‖ + ‖g ν y - g ν z‖ :=
        (norm_sub_le _ _).trans (add_le_add_left (norm_sub_le _ _) _)
      _ < ε := by linarith [h2 y hy1, h3 y hy1]
  refine ⟨G, hloc.differentiableOn hd isOpen_ball, hG, fun x z hz hx => ?_, fun z hz => ?_⟩
  · obtain ⟨r, hr, D, hD, hsub, h1, -⟩ := hL z hz
    have h3 : Tendsto (fun ν => g ν (x ν) - g ν z) U (𝓝 0) := by
      refine squeeze_zero_norm' (a := fun ν => D * ‖x ν - z‖) ?_ ?_
      · filter_upwards [h1, hx.eventually (ball_mem_nhds z hr)] with ν h3 h4 using h3 _ h4
      · have := ((hx.sub_const z).norm).const_mul D
        simpa using this
    simpa using h3.add (hG z hz)
  · exact (hloc.deriv hd isOpen_ball).tendsto_at hz

lemma holo_limit {ι : Type*} (U : Ultrafilter ι) {g : ι → ℂ → ℂ} {a : ℂ} {R S : ℝ}
    (hd : ∀ᶠ ν in U, DifferentiableOn ℂ (g ν) (ball a R)) (hb : ∀ᶠ ν in U, ∀ z ∈ ball a R, ‖g ν z‖ ≤ S) :
    ∃ G : ℂ → ℂ, DifferentiableOn ℂ G (ball a R) ∧ (∀ z ∈ ball a R, Tendsto (fun ν => g ν z) U (𝓝 (G z))) ∧
      ∀ (x : ι → ℂ) (z : ℂ), z ∈ ball a R → Tendsto x U (𝓝 z) → Tendsto (fun ν => g ν (x ν)) U (𝓝 (G z)) := by
  obtain ⟨G, h1, h2, h3, -⟩ := holo_limit' U hd (fun z hz => by
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.1 isOpen_ball z hz
    exact ⟨r, hr, hsub, S, hb.mono fun ν h y hy => h y (hsub hy)⟩)
  exact ⟨G, h1, h2, h3⟩

end MLC.Visits
