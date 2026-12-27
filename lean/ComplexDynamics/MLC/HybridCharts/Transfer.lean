/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.HybridCharts.Limits

@[expose] public section

/-! # HybridCharts, Transfer

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
namespace HC

section
open Set Filter Topology Metric Asymptotics Polynomial

/-- A holomorphic function bounded by a multiple of another one with simple zeros is a continuous multiple of it. -/
lemma ratio {F H : ℂ → ℂ} {c : ℂ} {K : ℝ} (hF : ∀ᶠ z in 𝓝 c, DifferentiableAt ℂ F z)
    (hH : ∀ᶠ z in 𝓝 c, DifferentiableAt ℂ H z) (hb : ∀ᶠ z in 𝓝 c, ‖H z‖ ≤ K * ‖F z‖) (h0 : F c = 0 → deriv F c ≠ 0) :
    ∃ q : ℂ → ℂ, ContinuousAt q c ∧ ‖q c‖ ≤ K ∧ ∀ᶠ z in 𝓝 c, H z = q z * F z := by
  by_cases hc : F c = 0
  · have hHc : H c = 0 := by
      have := hb.self_of_nhds
      rw [hc, norm_zero, mul_zero] at this
      exact norm_le_zero_iff.1 this
    have h1 := h0 hc
    have hFs := hasDerivAt_iff_tendsto_slope.1 hF.self_of_nhds.hasDerivAt
    have hcF : ContinuousAt (dslope F c) c := continuousAt_dslope_same.2 hF.self_of_nhds
    have hcH : ContinuousAt (dslope H c) c := continuousAt_dslope_same.2 hH.self_of_nhds
    have hne : dslope F c c ≠ 0 := by rwa [dslope_same]
    have hq : ContinuousAt (fun z => dslope H c z / dslope F c z) c := hcH.div hcF hne
    have hF0 : ∀ᶠ z in 𝓝 c, dslope F c z ≠ 0 := hcF.eventually_ne hne
    have hFe : ∀ z, F z = (z - c) * dslope F c z := fun z => by
      have := sub_smul_dslope F c z; rw [smul_eq_mul, hc, sub_zero] at this; exact this.symm
    have hHe : ∀ z, H z = (z - c) * dslope H c z := fun z => by
      have := sub_smul_dslope H c z; rw [smul_eq_mul, hHc, sub_zero] at this; exact this.symm
    refine ⟨_, hq, ?_, ?_⟩
    · refine le_of_tendsto ((hq.norm.tendsto).mono_left (nhdsWithin_le_nhds (s := {c}ᶜ))) ?_
      filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hb, nhdsWithin_le_nhds hF0] with z h2 h3 h4
      have h5 : 0 < ‖z - c‖ := norm_pos_iff.2 (sub_ne_zero.2 h2)
      rw [hFe, hHe, norm_mul, norm_mul] at h3
      rw [norm_div, div_le_iff₀ (norm_pos_iff.2 h4)]
      refine le_of_mul_le_mul_left (h3.trans_eq (by ring)) h5
    · filter_upwards [hF0] with z hz
      rw [hFe, hHe]; field_simp
  · refine ⟨fun z => H z / F z, hH.self_of_nhds.continuousAt.div hF.self_of_nhds.continuousAt hc, ?_, ?_⟩
    · rw [norm_div, div_le_iff₀ (norm_pos_iff.2 hc)]; exact hb.self_of_nhds
    · filter_upwards [hF.self_of_nhds.continuousAt.eventually_ne hc] with z hz
      rw [div_mul_cancel₀ _ hz]

section
variable {T : TuningData} {b D θ L : ℝ} {y : M}

/-- The scale of the coefficients in a chart with `m` of them. -/
noncomputable def lam (m : ℕ) : ℂ := ((2 * (m + 1) : ℝ) : ℂ)

lemma norm_lam (m : ℕ) : ‖lam m‖ = 2 * (m + 1) := by
  rw [lam, Complex.norm_real, Real.norm_of_nonneg (by positivity)]

/-- The limit of the maps `G (S n)` and the limit in the slice agree on the common domain. -/
lemma agree (hb : 0 < b) (hD : 0 < D) {U : Set ℂ} (hU : Bornology.IsBounded U) {p : ℕ → ℕ} (hp : ∀ n, 1 ≤ p n) {c a : ℕ → ℂ}
    {S : ℕ → Co} {s : Co} (hS : ∀ n, S n ∈ BoxD b D θ) (hs : s ∈ BoxD b D θ) (hlim : Tendsto S atTop (𝓝 s))
    (hRep : ∀ n, Rep (p n) (c n) (a n) (S n)) {g : Tan U} (hg : Tendsto (fun n => hR (p n) U (c n)) atTop (𝓝 g)) {z : ℂ}
    (hz : z ∈ closure U) (hzs : z ∈ src s) : G s z = fn g z := by
  have hδ : 0 < b ^ 2 / D ^ 2 := by positivity
  have hSl : Tendsto S atTop (𝓝[BoxD b D θ] s) := tendsto_nhdsWithin_iff.2 ⟨hlim, Eventually.of_forall hS⟩
  refine tendsto_nhds_unique (tendsto_G_seq hδ hs hSl hzs tendsto_const_nhds) ((tendsto_fn hg hz).congr' ?_)
  filter_upwards [hSl.eventually (near_compact hδ hs (isCompact_singleton (x := z)) (singleton_subset_iff.2 hzs) one_pos)]
    with n hn
  obtain ⟨-, -, -, -, hA, -, h5⟩ := hRep n
  rw [h5 (hn.1 rfl), fn_hR (hp n) hU hA hz]

lemma Chart.Ψ_zero (M5 : McM511) (hθ : θ < 1) (X : Chart y b (D ^ 2 / b ^ 2) (b ^ 2 / D ^ 2) θ) : X.Ψ X.h₀ = 0 :=
  (X.E.zero_iff M5 X.h₀W (ql_G hθ X.box) (X.UUp'.trans X.Upsrc) fun z hz => X.center z (subset_closure hz)).2 X.cls

lemma OO_diff (X : Chart y b (D ^ 2 / b ^ 2) (b ^ 2 / D ^ 2) θ) {p : ℕ} {c : ℂ} (hA : A p c ≠ 0) (hW : hR p X.U c ∈ X.W) :
    ∀ᶠ c' in 𝓝 c, DifferentiableAt ℂ (fun c => X.Ψ (hR p X.U c)) c' := by
  filter_upwards [(continuous_A p).continuousAt.eventually_ne hA,
    (hR_diff p X.U hA).continuousAt.eventually_mem (X.E.openW.mem_nhds hW)] with c' h1 h2
  exact (X.E.an _ h2).differentiableAt.comp c' (hR_diff p X.U h1)

/-- A closed set on which `|P| ≤ L/2` meets a component of `{|P| < L}` in a closed set. -/
lemma closed_inter {P : ℂ → ℂ} {L : ℝ} (hL : 0 < L) {C : Set ℂ} (hC : IsClosed C)
    (hCP : ∀ z ∈ C, ‖P z‖ ≤ L / 2) (x : ℂ) : IsClosed (C ∩ connectedComponentIn {c | ‖P c‖ < L} x) := by
  by_cases hx : x ∈ {c | ‖P c‖ < L}
  · refine isClosed_of_closure_subset fun z hz => ?_
    have h1 : z ∈ C := hC.closure_subset_iff.2 inter_subset_left hz
    have h2 : z ∈ closure (connectedComponentIn {c | ‖P c‖ < L} x) := closure_mono inter_subset_right hz
    refine ⟨h1, ?_⟩
    have h3 := isPreconnected_connectedComponentIn.subset_closure (subset_insert z (connectedComponentIn {c | ‖P c‖ < L} x))
      (insert_subset h2 subset_closure)
    refine h3.subset_connectedComponentIn (mem_insert_of_mem _ (mem_connectedComponentIn hx)) ?_ (mem_insert _ _)
    exact insert_subset (show ‖P z‖ < L by linarith [hCP z h1]) (connectedComponentIn_subset _ _)
  · rw [connectedComponentIn_eq_empty hx, inter_empty]; exact isClosed_empty

end

end

/-- The definitions are not vacuous: `z ↦ z²` is an admissible pair of period one from the disk of radius `2` to the disk of
radius `4`. -/
example : Adm 1 0 (Metric.ball 0 2) (Metric.ball 0 4) := by
  have hu : ∀ r : ℝ, 0 < r → Unif (fun t : ℂ => (r : ℂ) * t) (Metric.ball 0 r) 0 := fun r hr => by
    have hr' : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
    refine ⟨(differentiable_id.const_mul _).differentiableOn, fun a _ b _ h => mul_left_cancel₀ hr' h, ?_, by simp⟩
    ext z
    constructor
    · rintro ⟨t, ht, rfl⟩
      rw [mem_ball_zero_iff] at ht ⊢
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.le]; nlinarith
    · intro hz
      rw [mem_ball_zero_iff] at hz
      refine ⟨z / r, ?_, mul_div_cancel₀ _ hr'⟩
      rw [mem_ball_zero_iff, norm_div, Complex.norm_real, Real.norm_of_nonneg hr.le, div_lt_one hr]; exact hz
  refine ⟨⟨⟨_, fun t => ((4 : ℝ) : ℂ) * t, hu 2 two_pos, ?_, fun t _ => ?_⟩, ?_, ?_⟩, Metric.ball_subset_ball (by norm_num), by simp [f], by simp,
    by simp, by simp⟩
  · have : (f 0)^[1] 0 = 0 := by simp [f]
    rw [this]; exact hu 4 (by norm_num)
  · simp only [Function.iterate_one, f]; push_cast; ring
  · exact Metric.isBounded_ball.isCompact_closure
  · rw [closure_ball _ two_ne_zero]; exact Metric.closedBall_subset_ball (by norm_num)

end HC
end MLC
