/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Return
public import Mathlib.Analysis.Complex.LocallyUniformLimit
public import Mathlib.Analysis.Complex.OpenMapping
public import Mathlib.Analysis.Complex.TaylorSeries
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Topology.ContinuousMap.Bounded.ArzelaAscoli
public import Mathlib.Topology.MetricSpace.Contracting

@[expose] public section

/-! # HybridCharts, Coefficients

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
namespace HC

section
open Set Filter Topology Metric

/-- The function with Taylor coefficients `a`. -/
noncomputable def ev (a : ℕ → ℂ) (t : ℂ) : ℂ := ∑' n, a n * t ^ n

lemma ev_summable {a : ℕ → ℂ} {M : ℝ} (ha : ∀ n, ‖a n‖ ≤ M) {t : ℂ} (ht : ‖t‖ < 1) :
    Summable fun n => a n * t ^ n := by
  refine Summable.of_norm_bounded ((summable_geometric_of_lt_one (norm_nonneg t) ht).mul_left M) fun n => ?_
  rw [norm_mul, norm_pow]
  exact mul_le_mul_of_nonneg_right (ha n) (by positivity)

lemma ev_tendsto {ι : Type*} {l : Filter ι} {a : ι → ℕ → ℂ} {a₀ : ℕ → ℂ} {τ : ι → ℂ} {t : ℂ} {M : ℝ}
    (hb : ∀ᶠ i in l, ∀ n, ‖a i n‖ ≤ M) (ha : ∀ n, Tendsto (fun i => a i n) l (𝓝 (a₀ n)))
    (hτ : Tendsto τ l (𝓝 t)) (ht : ‖t‖ < 1) :
    Tendsto (fun i => ev (a i) (τ i)) l (𝓝 (ev a₀ t)) := by
  obtain ⟨ρ, h1, h2⟩ := exists_between ht
  have hρ : 0 ≤ ρ := (norm_nonneg t).trans h1.le
  refine tendsto_tsum_of_dominated_convergence (bound := fun n => M * ρ ^ n)
    ((summable_geometric_of_lt_one hρ h2).mul_left M) (fun n => (ha n).mul (hτ.pow n)) ?_
  filter_upwards [hb, hτ.norm.eventually_lt_const h1] with i hi h3 n
  rw [norm_mul, norm_pow]
  have : 0 ≤ M := (norm_nonneg _).trans (hi 0)
  gcongr
  exact hi n

lemma ev_diff {a : ℕ → ℂ} {M : ℝ} (ha : ∀ n, ‖a n‖ ≤ M) : DifferentiableOn ℂ (ev a) (ball 0 1) := by
  intro t ht
  rw [mem_ball_zero_iff] at ht
  obtain ⟨ρ, h1, h2⟩ := exists_between ht
  have hρ : 0 ≤ ρ := (norm_nonneg t).trans h1.le
  have h := Complex.differentiableOn_tsum_of_summable_norm (F := fun n t => a n * t ^ n) (U := ball 0 ρ)
    ((summable_geometric_of_lt_one hρ h2).mul_left M) (fun n => by fun_prop) isOpen_ball (fun n w hw => by
      rw [norm_mul, norm_pow]
      have : 0 ≤ M := (norm_nonneg _).trans (ha 0)
      rw [mem_ball_zero_iff] at hw
      gcongr
      exact ha n)
  exact (h.differentiableAt (isOpen_ball.mem_nhds (mem_ball_zero_iff.2 h1))).differentiableWithinAt

lemma ev_split {a : ℕ → ℂ} {M : ℝ} (ha : ∀ n, ‖a n‖ ≤ M) {t : ℂ} (ht : ‖t‖ < 1) :
    ev a t = a 0 + a 1 * t + t ^ 2 * ev (fun n => a (n + 2)) t := by
  have h := (ev_summable ha ht).sum_add_tsum_nat_add 2
  rw [ev, ← h, ev, ← tsum_mul_left]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, pow_zero, pow_one, mul_one, zero_add]
  congr 1
  exact tsum_congr fun n => by ring

lemma ev_zero (a : ℕ → ℂ) : ev a 0 = a 0 := by
  rw [ev, tsum_eq_single 0 fun n hn => by simp [hn]]; simp

lemma ev_deriv {a : ℕ → ℂ} {M : ℝ} (ha : ∀ n, ‖a n‖ ≤ M) : HasDerivAt (ev a) (a 1) 0 := by
  have h1 : HasDerivAt (fun t => a 0 + a 1 * t + t ^ 2 * ev (fun n => a (n + 2)) t) (a 1) 0 := by
    have h2 : DifferentiableAt ℂ (ev fun n => a (n + 2)) 0 :=
      (ev_diff fun n => ha (n + 2)).differentiableAt (ball_mem_nhds 0 one_pos)
    have := (((hasDerivAt_id (0 : ℂ)).const_mul (a 1)).const_add (a 0)).add
      ((hasDerivAt_pow 2 (0 : ℂ)).mul h2.hasDerivAt)
    refine this.congr_deriv ?_
    simp
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [ball_mem_nhds (0 : ℂ) one_pos] with t ht using ev_split ha (mem_ball_zero_iff.1 ht)

/-- Taylor coefficients of a bounded function on the disk. -/
lemma exists_ev {ψ : ℂ → ℂ} {M : ℝ} (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (hM : ∀ t ∈ ball (0 : ℂ) 1, ‖ψ t‖ ≤ M) :
    ∃ a : ℕ → ℂ, (∀ n, ‖a n‖ ≤ M) ∧ ∀ t ∈ ball (0 : ℂ) 1, ψ t = ev a t := by
  refine ⟨fun n => (n.factorial : ℂ)⁻¹ * iteratedDeriv n ψ 0, fun n => ?_, fun t ht => ?_⟩
  · have h1 : ∀ r ∈ Ioo (0 : ℝ) 1, ‖(n.factorial : ℂ)⁻¹ * iteratedDeriv n ψ 0‖ * r ^ n ≤ M := by
      intro r hr
      have := Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le (c := 0) n hr.1
        ((hψ.mono (closedBall_subset_ball hr.2)).diffContOnCl_ball Subset.rfl)
        (fun z hz => hM z (closedBall_subset_ball hr.2 (sphere_subset_closedBall hz)))
      rw [norm_mul, norm_inv, Complex.norm_natCast]
      have hf : (0 : ℝ) < n.factorial := by positivity
      have hr' := pow_pos hr.1 n
      rw [le_div_iff₀ hr'] at this
      calc _ = (n.factorial : ℝ)⁻¹ * (‖iteratedDeriv n ψ 0‖ * r ^ n) := by ring
        _ ≤ (n.factorial : ℝ)⁻¹ * (n.factorial * M) := by gcongr
        _ = M := by field_simp
    have h2 : Tendsto (fun r : ℝ => ‖(n.factorial : ℂ)⁻¹ * iteratedDeriv n ψ 0‖ * r ^ n) (𝓝[<] 1)
        (𝓝 (‖(n.factorial : ℂ)⁻¹ * iteratedDeriv n ψ 0‖ * 1 ^ n)) :=
      (Continuous.tendsto (by fun_prop) 1).mono_left nhdsWithin_le_nhds
    rw [one_pow, mul_one] at h2
    refine le_of_tendsto h2 ?_
    filter_upwards [Ioo_mem_nhdsLT (zero_lt_one' ℝ)] with r hr using h1 r hr
  · have := (Complex.hasSum_taylorSeries_on_ball hψ ht).tsum_eq
    rw [← this, ev]
    exact tsum_congr fun n => by simp only [sub_zero, smul_eq_mul]; ring

/-- Hurwitz's theorem, for a filter: zeros of a non-constant limit persist. -/
lemma hurwitz {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {g : ℂ → ℂ} {t₀ : ℂ} {r : ℝ} (hr : 0 < r)
    (hF : ∀ᶠ i in l, DifferentiableOn ℂ (F i) (ball t₀ r))
    (hc : ∀ t ∈ ball t₀ r, Tendsto (fun q : ι × ℂ => F q.1 q.2) (l ×ˢ 𝓝 t) (𝓝 (g t)))
    (hg : DifferentiableOn ℂ g (ball t₀ r)) (h0 : g t₀ = 0) (hne : ¬ ∀ᶠ t in 𝓝 t₀, g t = 0)
    {ε : ℝ} (hε : 0 < ε) : ∀ᶠ i in l, ∃ t ∈ ball t₀ ε, F i t = 0 := by
  have han : AnalyticAt ℂ g t₀ := hg.analyticAt (ball_mem_nhds t₀ hr)
  have h1 := han.eventually_eq_zero_or_eventually_ne_zero.resolve_left hne
  obtain ⟨ρ, hρ, h2⟩ := Metric.mem_nhdsWithin_iff.1 h1
  set s := min (min ε r) ρ / 2 with hs
  have hs0 : 0 < s := by positivity
  have hsε : s < ε := by
    have : min (min ε r) ρ ≤ ε := (min_le_left _ _).trans (min_le_left _ _); linarith
  have hsr : s < r := by
    have : min (min ε r) ρ ≤ r := (min_le_left _ _).trans (min_le_right _ _); linarith
  have hsρ : s < ρ := by
    have : min (min ε r) ρ ≤ ρ := min_le_right _ _; linarith
  have hsub : closedBall t₀ s ⊆ ball t₀ r := closedBall_subset_ball hsr
  have hne' : ∀ z ∈ sphere t₀ s, g z ≠ 0 := fun z hz =>
    h2 ⟨mem_ball.2 (by rw [mem_sphere.1 hz]; exact hsρ), fun h => by
      rw [mem_singleton_iff] at h; subst h; rw [mem_sphere, dist_self] at hz; exact hs0.ne hz⟩
  obtain ⟨m, hm, hmg⟩ : ∃ m > 0, ∀ z ∈ sphere t₀ s, m < ‖g z‖ := by
    have hcont : ContinuousOn (fun z => ‖g z‖) (sphere t₀ s) :=
      (hg.continuousOn.mono (sphere_subset_closedBall.trans hsub)).norm
    obtain ⟨z, hz, hzm⟩ := (isCompact_sphere t₀ s).exists_isMinOn (NormedSpace.sphere_nonempty.2 hs0.le) hcont
    have := norm_pos_iff.2 (hne' z hz)
    exact ⟨‖g z‖ / 2, by positivity, fun w hw => by have := isMinOn_iff.1 hzm w hw; linarith⟩
  have h3 : ∀ᶠ i in l, ∀ z ∈ sphere t₀ s, m < ‖F i z‖ := by
    have : ∀ z ∈ sphere t₀ s, ∃ t ∈ 𝓝 z, ∀ᶠ i in l, ∀ w ∈ t, m < ‖F i w‖ := by
      intro z hz
      have h4 := ((hc z (hsub (sphere_subset_closedBall hz))).norm).eventually_const_lt (hmg z hz)
      obtain ⟨p, hp, q, hq, hpq⟩ := eventually_prod_iff.1 h4
      exact ⟨{w | q w}, hq, hp.mono fun i hi w hw => hpq hi hw⟩
    choose! t ht1 ht2 using this
    obtain ⟨u, hu, hcov⟩ := (isCompact_sphere t₀ s).elim_nhds_subcover t ht1
    filter_upwards [(eventually_all_finset u).2 fun z hz => ht2 z (hu z hz)] with i hi z hz
    obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.1 (hcov hz)
    exact hi w hw z hzw
  have h4 : ∀ᶠ i in l, ‖F i t₀‖ < m := by
    have h5 : Tendsto (fun i => F i t₀) l (𝓝 (g t₀)) :=
      (hc t₀ (mem_ball_self hr)).comp (tendsto_id.prodMk tendsto_const_nhds)
    rw [h0] at h5
    simpa using h5.norm.eventually_lt_const (by simpa using hm)
  filter_upwards [hF, h3, h4] with i hi h3 h4
  by_contra hcon
  push Not at hcon
  have hnz : ∀ z ∈ closedBall t₀ s, F i z ≠ 0 := fun z hz => hcon z (closedBall_subset_ball hsε hz)
  have hd : DiffContOnCl ℂ (fun z => (F i z)⁻¹) (ball t₀ s) := by
    refine DifferentiableOn.diffContOnCl_ball (U := closedBall t₀ s) ?_ Subset.rfl
    exact fun z hz => ((hi z (hsub hz)).mono hsub).inv (hnz z hz)
  have := Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball hd (C := m⁻¹) (fun z hz => by
    rw [frontier_ball _ hs0.ne'] at hz
    rw [norm_inv]; exact inv_anti₀ hm (h3 z hz).le) (subset_closure (mem_ball_self hs0))
  rw [norm_inv] at this
  exact absurd ((inv_le_inv₀ (norm_pos_iff.2 (hnz _ (mem_closedBall_self hs0.le))) hm).1 this) (not_le.2 h4)

end

section
open Set Filter Topology Metric Asymptotics

/-- A quadratic-like map `g : U' → U` with critical point `0`: `U'` and `U` are disks (images of univalent maps of the
unit disk), `U'` is relatively compact in `U`, and `g` is proper of degree two and ramified over `g 0`. The last is
stated as `g (ψ t) = φ (t²)` for Riemann maps `ψ, φ` of `U', U`; this is equivalent, see (8.1) of [Jas26a]. -/
def QL (g : ℂ → ℂ) (U' U : Set ℂ) : Prop :=
  (∃ ψ φ, Unif ψ U' 0 ∧ Unif φ U (g 0) ∧ ∀ t ∈ ball (0 : ℂ) 1, g (ψ t) = φ (t ^ 2)) ∧
    IsCompact (closure U') ∧ closure U' ⊆ U

/-- The filled Julia set of `g : U' → U`. -/
def Kf (g : ℂ → ℂ) (U' : Set ℂ) : Set ℂ := {z | ∀ n : ℕ, g^[n] z ∈ U'}

/-- `g(z) = g(0) + z² + O(z³)`. -/
def Nrm (g : ℂ → ℂ) : Prop := (fun z => g z - g 0 - z ^ 2) =O[𝓝 0] fun z : ℂ => z ^ 3

lemma sq_mem_ball {t : ℂ} (ht : t ∈ ball (0 : ℂ) 1) : t ^ 2 ∈ ball (0 : ℂ) 1 := by
  rw [mem_ball_zero_iff] at *
  rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg t) ht two_ne_zero

lemma tube {ι : Type*} {l : Filter ι} {C : Set ℂ} (hC : IsCompact C) {P : ι → ℂ → Prop}
    (h : ∀ z ∈ C, ∀ᶠ q : ι × ℂ in l ×ˢ 𝓝 z, P q.1 q.2) : ∀ᶠ i in l, ∀ z ∈ C, P i z := by
  have : ∀ z ∈ C, ∃ t ∈ 𝓝 z, ∀ᶠ i in l, ∀ w ∈ t, P i w := by
    intro z hz
    obtain ⟨p, hp, q, hq, hpq⟩ := eventually_prod_iff.1 (h z hz)
    exact ⟨{w | q w}, hq, hp.mono fun i hi w hw => hpq hi hw⟩
  choose! t ht1 ht2 using this
  obtain ⟨u, hu, hcov⟩ := hC.elim_nhds_subcover t ht1
  filter_upwards [(eventually_all_finset u).2 fun z hz => ht2 z (hu z hz)] with i hi z hz
  obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.1 (hcov hz)
  exact hi w hw z hzw

abbrev Co := (ℕ → ℂ) × (ℕ → ℂ)

/-- The pairs of Riemann maps `(ψ, φ)` of [Jas26a, Section 8.1], given by their Taylor coefficients, with the bounds that
Proposition 6.1 gives. -/
def Box (M δ θ : ℝ) : Set Co :=
  {s | (∀ n, ‖s.1 n‖ ≤ M ∧ ‖s.2 n‖ ≤ M) ∧ s.1 0 = 0 ∧ δ ≤ ‖s.1 1‖ ∧ s.2 1 = s.1 1 ^ 2 ∧
    InjOn (ev s.1) (ball 0 1) ∧ InjOn (ev s.2) (ball 0 1) ∧
    (∀ t ∈ ball (0 : ℂ) 1, ∃ u ∈ closedBall (0 : ℂ) θ, ev s.1 t = ev s.2 u) ∧
    ∀ t ∈ ball (0 : ℂ) 1, ‖ev s.2 t‖ ≤ M}

/-- source, target and map of a pair -/
noncomputable def src (s : Co) : Set ℂ := ev s.1 '' ball 0 1
noncomputable def tgt (s : Co) : Set ℂ := ev s.2 '' ball 0 1
noncomputable def inv (s : Co) (z : ℂ) : ℂ := Function.invFunOn (ev s.1) (ball 0 1) z
noncomputable def G (s : Co) (z : ℂ) : ℂ := ev s.2 (inv s z ^ 2)

lemma inv_mem {s : Co} {z : ℂ} (hz : z ∈ src s) : inv s z ∈ ball (0 : ℂ) 1 := Function.invFunOn_mem hz
lemma ev_inv {s : Co} {z : ℂ} (hz : z ∈ src s) : ev s.1 (inv s z) = z := Function.invFunOn_eq hz

section
variable {M δ θ : ℝ} {s : Co}

lemma inv_ev (hs : s ∈ Box M δ θ) {t : ℂ} (ht : t ∈ ball (0 : ℂ) 1) : inv s (ev s.1 t) = t :=
  hs.2.2.2.2.1 (inv_mem (mem_image_of_mem _ ht)) ht (ev_inv (mem_image_of_mem _ ht))

lemma G_ev (hs : s ∈ Box M δ θ) {t : ℂ} (ht : t ∈ ball (0 : ℂ) 1) : G s (ev s.1 t) = ev s.2 (t ^ 2) := by
  rw [G, inv_ev hs ht]

lemma nonconst {a : ℕ → ℂ} (ha : ∀ n, ‖a n‖ ≤ M) (h1 : a 1 ≠ 0) {t₀ : ℂ} (ht : t₀ ∈ ball (0 : ℂ) 1) (c : ℂ) :
    ¬ ∀ᶠ t in 𝓝 t₀, ev a t - c = 0 := by
  intro h
  have han : AnalyticOnNhd ℂ (ev a) (ball 0 1) := (ev_diff ha).analyticOnNhd isOpen_ball
  have h2 := han.eqOn_of_preconnected_of_eventuallyEq (g := fun _ => c) analyticOnNhd_const
    (convex_ball _ _).isPreconnected ht (h.mono fun t ht => sub_eq_zero.1 ht)
  have h3 : HasDerivAt (ev a) 0 0 := (hasDerivAt_const (0 : ℂ) c).congr_of_eventuallyEq
    (h2.eventuallyEq_of_mem (ball_mem_nhds 0 one_pos))
  exact h1 ((ev_deriv ha).unique h3)

lemma inj_limit {ι : Type*} {l : Filter ι} [l.NeBot] {a : ι → ℕ → ℂ} {a₀ : ℕ → ℂ}
    (hb : ∀ᶠ i in l, ∀ n, ‖a i n‖ ≤ M) (ha : ∀ n, Tendsto (fun i => a i n) l (𝓝 (a₀ n)))
    (hb0 : ∀ n, ‖a₀ n‖ ≤ M) (h1 : a₀ 1 ≠ 0) (hi : ∀ᶠ i in l, InjOn (ev (a i)) (ball 0 1)) :
    InjOn (ev a₀) (ball 0 1) := by
  intro t₁ ht₁ t₂ ht₂ he
  by_contra hne
  obtain ⟨r, hr, hrs⟩ := Metric.isOpen_iff.1 isOpen_ball t₂ ht₂
  have h := hurwitz (l := l) (F := fun i t => ev (a i) t - ev (a i) t₁) (g := fun t => ev a₀ t - ev a₀ t₁) hr
    (hb.mono fun i hi => ((ev_diff hi).mono hrs).sub_const _)
    (fun t ht => ((ev_tendsto (l := l ×ˢ 𝓝 t) (a := fun q => a q.1) (τ := fun q => q.2)
        (tendsto_fst.eventually hb) (fun n => (ha n).comp tendsto_fst) tendsto_snd (mem_ball_zero_iff.1 (hrs ht))).sub
      (ev_tendsto (l := l ×ˢ 𝓝 t) (a := fun q => a q.1) (τ := fun _ => t₁)
        (tendsto_fst.eventually hb) (fun n => (ha n).comp tendsto_fst) tendsto_const_nhds
        (mem_ball_zero_iff.1 ht₁))))
    (((ev_diff hb0).mono hrs).sub_const _) (by simp [he]) (nonconst hb0 h1 ht₂ _)
    (ε := min r (dist t₁ t₂)) (lt_min hr (dist_pos.2 hne))
  obtain ⟨i, ⟨t, ht, h0⟩, h2⟩ := (h.and hi).exists
  have h3 := h2 (hrs (ball_subset_ball (min_le_left _ _) ht)) ht₁ (sub_eq_zero.1 h0)
  subst h3
  exact absurd (mem_ball.1 ht) (not_lt.2 (min_le_right _ _))

lemma box_closed (hδ : 0 < δ) (hθ : θ < 1) : IsClosed (Box M δ θ) := by
  refine isClosed_of_closure_subset fun s hs => ?_
  have : (𝓝[Box M δ θ] s).NeBot := mem_closure_iff_nhdsWithin_neBot.1 hs
  have hmem : ∀ᶠ s' in 𝓝[Box M δ θ] s, s' ∈ Box M δ θ := self_mem_nhdsWithin
  have hid : Tendsto (fun s' : Co => s') (𝓝[Box M δ θ] s) (𝓝 s) := nhdsWithin_le_nhds
  have hc1 : ∀ n, Tendsto (fun s' : Co => s'.1 n) (𝓝[Box M δ θ] s) (𝓝 (s.1 n)) := fun n =>
    ((continuous_apply n).comp continuous_fst).tendsto s |>.comp hid
  have hc2 : ∀ n, Tendsto (fun s' : Co => s'.2 n) (𝓝[Box M δ θ] s) (𝓝 (s.2 n)) := fun n =>
    ((continuous_apply n).comp continuous_snd).tendsto s |>.comp hid
  have hb : ∀ n, ‖s.1 n‖ ≤ M ∧ ‖s.2 n‖ ≤ M := fun n =>
    ⟨le_of_tendsto (hc1 n).norm (hmem.mono fun s' h => (h.1 n).1),
      le_of_tendsto (hc2 n).norm (hmem.mono fun s' h => (h.1 n).2)⟩
  have h10 : s.1 0 = 0 := tendsto_nhds_unique (hc1 0) (tendsto_const_nhds.congr' (hmem.mono fun s' h => h.2.1.symm))
  have h11 : δ ≤ ‖s.1 1‖ := ge_of_tendsto (hc1 1).norm (hmem.mono fun s' h => h.2.2.1)
  have h12 : s.2 1 = s.1 1 ^ 2 :=
    tendsto_nhds_unique (hc2 1) (((hc1 1).pow 2).congr' (hmem.mono fun s' h => h.2.2.2.1.symm))
  have hne1 : s.1 1 ≠ 0 := norm_pos_iff.1 (hδ.trans_le h11)
  have hb1 : ∀ᶠ s' : Co in 𝓝[Box M δ θ] s, ∀ n, ‖s'.1 n‖ ≤ M := hmem.mono fun s' h n => (h.1 n).1
  have hb2 : ∀ᶠ s' : Co in 𝓝[Box M δ θ] s, ∀ n, ‖s'.2 n‖ ≤ M := hmem.mono fun s' h n => (h.1 n).2
  have hi1 := inj_limit hb1 hc1 (fun n => (hb n).1) hne1 (hmem.mono fun s' h => h.2.2.2.2.1)
  have hi2 := inj_limit hb2 hc2 (fun n => (hb n).2) (by rw [h12]; exact pow_ne_zero 2 hne1)
    (hmem.mono fun s' h => h.2.2.2.2.2.1)
  refine ⟨hb, h10, h11, h12, hi1, hi2, fun t ht => ?_, fun t ht => ?_⟩
  · -- compactness of the closed disk
    have h1 : ∀ᶠ s' : Co in 𝓝[Box M δ θ] s, ∃ u ∈ closedBall (0 : ℂ) θ, ev s'.1 t = ev s'.2 u :=
      hmem.mono fun s' h => h.2.2.2.2.2.2.1 t ht
    by_contra hcon
    push Not at hcon
    have h2 := tube (l := 𝓝[Box M δ θ] s) (isCompact_closedBall (0 : ℂ) θ) (P := fun s' u => ev s'.1 t ≠ ev s'.2 u)
      (fun u hu => ((ev_tendsto (l := 𝓝[Box M δ θ] s ×ˢ 𝓝 u) (a := fun q => q.1.1) (τ := fun _ => t)
          (tendsto_fst.eventually hb1) (fun n => (hc1 n).comp tendsto_fst) tendsto_const_nhds
          (mem_ball_zero_iff.1 ht)).prodMk_nhds
        (ev_tendsto (l := 𝓝[Box M δ θ] s ×ˢ 𝓝 u) (a := fun q => q.1.2) (τ := fun q => q.2)
          (tendsto_fst.eventually hb2) (fun n => (hc2 n).comp tendsto_fst) tendsto_snd
          ((mem_closedBall_zero_iff.1 hu).trans_lt hθ))).eventually
        ((isOpen_ne_fun continuous_fst continuous_snd).mem_nhds (hcon u hu)))
    obtain ⟨s', ⟨u, hu, h3⟩, h4⟩ := (h1.and h2).exists
    exact h4 u hu h3
  · exact le_of_tendsto (ev_tendsto (l := 𝓝[Box M δ θ] s) (a := fun s' => s'.2) (τ := fun _ => t) hb2 hc2
      tendsto_const_nhds (mem_ball_zero_iff.1 ht)).norm (hmem.mono fun s' h => h.2.2.2.2.2.2.2 t ht)

lemma box_compact (hδ : 0 < δ) (hθ : θ < 1) : IsCompact (Box M δ θ) := by
  have h : IsCompact ((univ.pi fun _ : ℕ => closedBall (0 : ℂ) M) ×ˢ (univ.pi fun _ : ℕ => closedBall (0 : ℂ) M)) :=
    (isCompact_univ_pi fun _ => isCompact_closedBall _ _).prod (isCompact_univ_pi fun _ => isCompact_closedBall _ _)
  refine h.of_isClosed_subset (box_closed hδ hθ) fun s hs => ⟨fun n _ => ?_, fun n _ => ?_⟩
  · exact mem_closedBall_zero_iff.2 (hs.1 n).1
  · exact mem_closedBall_zero_iff.2 (hs.1 n).2

lemma unif_src (hs : s ∈ Box M δ θ) : Unif (ev s.1) (src s) 0 :=
  ⟨ev_diff fun n => (hs.1 n).1, hs.2.2.2.2.1, rfl, by rw [ev_zero]; exact hs.2.1⟩

lemma unif_tgt (hs : s ∈ Box M δ θ) : Unif (ev s.2) (tgt s) (s.2 0) :=
  ⟨ev_diff fun n => (hs.1 n).2, hs.2.2.2.2.2.1, rfl, ev_zero _⟩

lemma zero_mem_src (hs : s ∈ Box M δ θ) : (0 : ℂ) ∈ src s :=
  ⟨0, mem_ball_self one_pos, (unif_src hs).zero⟩

lemma G_zero (hs : s ∈ Box M δ θ) : G s 0 = s.2 0 := by
  have := G_ev hs (mem_ball_self one_pos : (0 : ℂ) ∈ ball (0 : ℂ) 1)
  rw [(unif_src hs).zero] at this
  rw [this]; norm_num [ev_zero]

lemma inv_diff (hs : s ∈ Box M δ θ) : DifferentiableOn ℂ (inv s) (src s) := by
  obtain ⟨g, hg, hm, hl, hr⟩ := (unif_src hs).exists_inv
  refine hg.congr fun z hz => ?_
  obtain ⟨t, ht, rfl⟩ := hz
  rw [inv_ev hs ht, hl t ht]

lemma isOpen_unif {ψ : ℂ → ℂ} {U : Set ℂ} {a : ℂ} (h : Unif ψ U a) : IsOpen U := by
  rw [← h.image, isOpen_iff_mem_nhds]
  rintro _ ⟨t, ht, rfl⟩
  have h1 := Koebe.deriv_ne_zero_of_injOn isOpen_ball h.diff h.inj ht
  have h2 := (h.diff.analyticAt (isOpen_ball.mem_nhds ht)).hasStrictDerivAt.map_nhds_eq h1
  rw [← h2]
  exact image_mem_map (isOpen_ball.mem_nhds ht)

lemma isPreconnected_unif {ψ : ℂ → ℂ} {U : Set ℂ} {a : ℂ} (h : Unif ψ U a) : IsPreconnected U := by
  rw [← h.image]
  exact (convex_ball _ _).isPreconnected.image _ h.diff.continuousOn

lemma mem_unif {ψ : ℂ → ℂ} {U : Set ℂ} {a : ℂ} (h : Unif ψ U a) : a ∈ U := by
  rw [← h.image, ← h.zero]; exact mem_image_of_mem _ (mem_ball_self one_pos)

lemma G_diff (hs : s ∈ Box M δ θ) : DifferentiableOn ℂ (G s) (src s) :=
  (ev_diff fun n => (hs.1 n).2).comp ((inv_diff hs).pow 2) fun _ hz => sq_mem_ball (inv_mem hz)

lemma G_norm_le (hs : s ∈ Box M δ θ) {z : ℂ} (hz : z ∈ src s) : ‖G s z‖ ≤ M :=
  hs.2.2.2.2.2.2.2 _ (sq_mem_ball (inv_mem hz))

lemma src_subset (hs : s ∈ Box M δ θ) : src s ⊆ ev s.2 '' closedBall 0 θ := by
  rintro _ ⟨t, ht, rfl⟩
  obtain ⟨u, hu, h⟩ := hs.2.2.2.2.2.2.1 t ht
  exact ⟨u, hu, h.symm⟩

lemma isCompact_ev {a : ℕ → ℂ} (ha : ∀ n, ‖a n‖ ≤ M) (hθ : θ < 1) : IsCompact (ev a '' closedBall 0 θ) :=
  (isCompact_closedBall _ _).image_of_continuousOn
    ((ev_diff ha).continuousOn.mono (closedBall_subset_ball hθ))

lemma ql_G (hθ : θ < 1) (hs : s ∈ Box M δ θ) : QL (G s) (src s) (tgt s) := by
  have hC := isCompact_ev (fun n => (hs.1 n).2) hθ
  have hcl : closure (src s) ⊆ ev s.2 '' closedBall 0 θ := closure_minimal (src_subset hs) hC.isClosed
  exact ⟨⟨ev s.1, ev s.2, unif_src hs, by rw [G_zero hs]; exact unif_tgt hs, fun t ht => G_ev hs ht⟩,
    hC.of_isClosed_subset isClosed_closure hcl, hcl.trans (image_mono (closedBall_subset_ball hθ))⟩

/-- Convergence of pairs gives convergence of the inverse Riemann maps ([Jas26a, Lemma 8.1]). -/
lemma kern (hδ : 0 < δ) (hs : s ∈ Box M δ θ) {z : ℂ} (hz : z ∈ src s) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ q : Co × ℂ in 𝓝[Box M δ θ] s ×ˢ 𝓝 z, q.1 ∈ Box M δ θ ∧ q.2 ∈ src q.1 ∧ dist (inv q.1 q.2) (inv s z) < ε := by
  have hmem : ∀ᶠ s' in 𝓝[Box M δ θ] s, s' ∈ Box M δ θ := self_mem_nhdsWithin
  have hid : Tendsto (fun s' : Co => s') (𝓝[Box M δ θ] s) (𝓝 s) := nhdsWithin_le_nhds
  have hc1 : ∀ n, Tendsto (fun s' : Co => s'.1 n) (𝓝[Box M δ θ] s) (𝓝 (s.1 n)) := fun n =>
    ((continuous_apply n).comp continuous_fst).tendsto s |>.comp hid
  have hb1 : ∀ᶠ s' : Co in 𝓝[Box M δ θ] s, ∀ n, ‖s'.1 n‖ ≤ M := hmem.mono fun s' h n => (h.1 n).1
  have hne1 : s.1 1 ≠ 0 := norm_pos_iff.1 (hδ.trans_le hs.2.2.1)
  obtain ⟨r, hr, hrs⟩ := Metric.isOpen_iff.1 isOpen_ball _ (inv_mem hz)
  have h := hurwitz (l := 𝓝[Box M δ θ] s ×ˢ 𝓝 z) (F := fun q t => ev q.1.1 t - q.2) (g := fun t => ev s.1 t - z) hr
    ((tendsto_fst.eventually hb1).mono fun q hq => ((ev_diff hq).mono hrs).sub_const _)
    (fun t ht => (ev_tendsto (l := (𝓝[Box M δ θ] s ×ˢ 𝓝 z) ×ˢ 𝓝 t) (a := fun q => q.1.1.1) (τ := fun q => q.2)
        ((tendsto_fst.comp tendsto_fst).eventually hb1) (fun n => (hc1 n).comp (tendsto_fst.comp tendsto_fst))
        tendsto_snd (mem_ball_zero_iff.1 (hrs ht))).sub (tendsto_snd.comp tendsto_fst))
    (((ev_diff fun n => (hs.1 n).1).mono hrs).sub_const _) (by simp [ev_inv hz])
    (nonconst (fun n => (hs.1 n).1) hne1 (inv_mem hz) _) (ε := min r ε) (lt_min hr hε)
  filter_upwards [h, tendsto_fst.eventually hmem] with q ⟨t, ht, h0⟩ hq
  have ht' := hrs (ball_subset_ball (min_le_left _ _) ht)
  have h1 : ev q.1.1 t = q.2 := sub_eq_zero.1 h0
  refine ⟨hq, ⟨t, ht', h1⟩, ?_⟩
  rw [← h1, inv_ev hq ht']
  exact mem_ball.1 (ball_subset_ball (min_le_right _ _) ht)

lemma tendsto_G (hδ : 0 < δ) (hs : s ∈ Box M δ θ) {z : ℂ} (hz : z ∈ src s) :
    Tendsto (fun q : Co × ℂ => G q.1 q.2) (𝓝[Box M δ θ] s ×ˢ 𝓝 z) (𝓝 (G s z)) := by
  have h1 : Tendsto (fun q : Co × ℂ => inv q.1 q.2) (𝓝[Box M δ θ] s ×ˢ 𝓝 z) (𝓝 (inv s z)) :=
    Metric.tendsto_nhds.2 fun ε hε => (kern hδ hs hz hε).mono fun q h => h.2.2
  have hid : Tendsto (fun s' : Co => s') (𝓝[Box M δ θ] s) (𝓝 s) := nhdsWithin_le_nhds
  have hmem : ∀ᶠ s' in 𝓝[Box M δ θ] s, s' ∈ Box M δ θ := self_mem_nhdsWithin
  exact ev_tendsto (l := 𝓝[Box M δ θ] s ×ˢ 𝓝 z) (a := fun q => q.1.2) (τ := fun q => inv q.1 q.2 ^ 2)
    (tendsto_fst.eventually (hmem.mono fun s' h n => (h.1 n).2))
    (fun n => (((continuous_apply n).comp continuous_snd).tendsto s |>.comp hid).comp tendsto_fst) (h1.pow 2)
    (mem_ball_zero_iff.1 (sq_mem_ball (inv_mem hz)))

/-- Convergence of pairs gives uniform convergence of the maps on compact subsets of the source ([Jas26a, Lemma 8.1]). -/
lemma near_compact (hδ : 0 < δ) (hs : s ∈ Box M δ θ) {C : Set ℂ} (hC : IsCompact C) (hCs : C ⊆ src s) {ε : ℝ}
    (hε : 0 < ε) : ∀ᶠ s' in 𝓝[Box M δ θ] s, C ⊆ src s' ∧ ∀ z ∈ C, ‖G s' z - G s z‖ < ε := by
  have h := tube (l := 𝓝[Box M δ θ] s) hC (P := fun s' z => z ∈ src s' ∧ ‖G s' z - G s z‖ < ε) fun z hz => by
    have h1 := (tendsto_G hδ hs (hCs hz)).sub
      ((((G_diff hs).differentiableAt ((isOpen_unif (unif_src hs)).mem_nhds (hCs hz))).continuousAt.tendsto).comp
        (tendsto_snd (f := 𝓝[Box M δ θ] s)))
    rw [sub_self] at h1
    filter_upwards [kern hδ hs (hCs hz) one_pos, h1.norm.eventually_lt_const (by simpa using hε)] with q h2 h3
    exact ⟨h2.2.1, h3⟩
  exact h.mono fun s' h => ⟨fun z hz => (h z hz).1, fun z hz => (h z hz).2⟩

lemma nrm_G (hδ : 0 < δ) (hs : s ∈ Box M δ θ) : Nrm (G s) := by
  have hne1 : s.1 1 ≠ 0 := norm_pos_iff.1 (hδ.trans_le hs.2.2.1)
  have h0 := zero_mem_src hs
  have hopen := (isOpen_unif (unif_src hs)).mem_nhds h0
  have hi0 : inv s 0 = 0 := by
    have := inv_ev hs (mem_ball_self one_pos : (0 : ℂ) ∈ ball (0 : ℂ) 1)
    rwa [(unif_src hs).zero] at this
  have hχd : DifferentiableAt ℂ (inv s) 0 := (inv_diff hs).differentiableAt hopen
  have hχ : (inv s) =O[𝓝 0] fun z : ℂ => z := by simpa [hi0] using hχd.isBigO_sub
  have hbd : ∀ {a : ℕ → ℂ}, (∀ n, ‖a n‖ ≤ M) → ∀ {τ : ℂ → ℂ}, ContinuousAt τ 0 → τ 0 = 0 →
      (fun z => ev a (τ z)) =O[𝓝 0] fun _ => (1 : ℂ) := by
    intro a ha τ hτ hτ0
    have : ContinuousAt (ev a) (τ 0) := by
      rw [hτ0]; exact ((ev_diff ha).differentiableAt (ball_mem_nhds 0 one_pos)).continuousAt
    exact (this.comp hτ).tendsto.isBigO_one ℂ
  have hH := hbd (a := fun n => s.1 (n + 2)) (fun n => (hs.1 _).1) hχd.continuousAt hi0
  have hE := hbd (a := fun n => s.2 (n + 2)) (fun n => (hs.1 _).2) (hχd.continuousAt.pow 2) (by simp [hi0])
  set H := fun z => ev (fun n => s.1 (n + 2)) (inv s z)
  set E := fun z => ev (fun n => s.2 (n + 2)) (inv s z ^ 2)
  have key : (fun z => G s z - G s 0 - z ^ 2) =ᶠ[𝓝 0] fun z =>
      -2 * (z * inv s z ^ 2 * H z) + inv s z ^ 4 * (H z ^ 2 * 1) + inv s z ^ 4 * E z := by
    filter_upwards [hopen] with z hz
    have h1 := ev_split (fun n => (hs.1 n).1) (mem_ball_zero_iff.1 (inv_mem hz))
    rw [ev_inv hz, hs.2.1, zero_add] at h1
    have h2 := ev_split (fun n => (hs.1 n).2) (mem_ball_zero_iff.1 (sq_mem_ball (inv_mem hz)))
    rw [G_zero hs, G, h2, hs.2.2.2.1]
    change z = s.1 1 * inv s z + inv s z ^ 2 * H z at h1
    change _ + (inv s z ^ 2) ^ 2 * E z - _ - _ = _
    have h3 : s.1 1 * inv s z = z - inv s z ^ 2 * H z := by linear_combination -h1
    linear_combination (s.1 1 * inv s z + z - inv s z ^ 2 * H z) * h3
  have h43 : (fun z : ℂ => z ^ 4) =O[𝓝 0] fun z : ℂ => z ^ 3 := by
    have : (fun z : ℂ => z ^ 3 * z) =O[𝓝 0] fun z : ℂ => z ^ 3 * 1 :=
      (isBigO_refl _ _).mul (continuousAt_id.tendsto.isBigO_one ℂ)
    simpa [pow_succ] using this
  refine key.trans_isBigO (((IsBigO.const_mul_left ?_ _).add ?_).add ?_)
  · have := ((isBigO_refl (fun z : ℂ => z) (𝓝 0)).mul (hχ.pow 2)).mul hH
    exact this.congr_right fun z => by ring
  · have := ((hχ.pow 4).mul ((hH.pow 2).mul (isBigO_refl (fun _ : ℂ => (1 : ℂ)) (𝓝 0))))
    exact (this.congr_right fun z => by ring).trans h43
  · exact ((hχ.pow 4).mul hE |>.congr_right fun z => by ring).trans h43

/-- Kernel convergence: a domain that is locally in the sources lies in the source of the limit. -/
lemma carath (hδ : 0 < δ) (hs : s ∈ Box M δ θ) {S : ℕ → Co} (hS : ∀ n, S n ∈ Box M δ θ) (hlim : Tendsto S atTop (𝓝 s))
    {N : Set ℂ} (hN : IsPreconnected N) (h0 : (0 : ℂ) ∈ N)
    (h : ∀ z ∈ N, ∃ ε > 0, ∀ᶠ n in atTop, ball z ε ⊆ src (S n)) : N ⊆ src s := by
  have hS' : Tendsto S atTop (𝓝[Box M δ θ] s) := tendsto_nhdsWithin_iff.2 ⟨hlim, Eventually.of_forall hS⟩
  have hso := isOpen_unif (unif_src hs)
  have hcl : ∀ z ∈ N, z ∈ closure (src s) → z ∈ src s := by
    intro z hz hzc
    obtain ⟨ε, hε, hev⟩ := h z hz
    obtain ⟨z', hz', hd⟩ := Metric.mem_closure_iff.1 hzc (ε / 4) (by positivity)
    set t := inv s z' with ht
    have ht1 : ‖t‖ < 1 := mem_ball_zero_iff.1 (inv_mem hz')
    obtain ⟨ρ, h1, h2⟩ := exists_between ht1
    have hinv : Tendsto (fun n => inv (S n) z') atTop (𝓝 t) :=
      Metric.tendsto_nhds.2 fun ε hε => by
        have := (hS'.prodMk (tendsto_const_nhds (x := z'))).eventually (kern hδ hs hz' hε)
        exact this.mono fun n h => h.2.2
    -- Schwarz-Pick
    have hbound : ∀ᶠ n in atTop, z ∈ src (S n) ∧ ‖inv (S n) z‖ ≤ 1 - (1 - ρ) / 4 := by
      filter_upwards [hev, hinv.norm.eventually_lt_const h1] with n hn hρ
      have hz's : z' ∈ ball z ε := by rw [mem_ball, dist_comm]; linarith
      set τ := inv (S n) z' with hτ
      have hτ1 : ‖τ‖ < 1 := hρ.trans h2
      have hτ' : ‖-τ‖ < 1 := by rwa [norm_neg]
      have hsub : ball z' (ε / 2) ⊆ ball z ε := ball_subset_ball' (by rw [dist_comm]; linarith)
      have hm : MapsTo (inv (S n)) (ball z' (ε / 2)) (ball 0 1) := fun w hw => inv_mem (hn (hsub hw))
      have hφd : DifferentiableOn ℂ (moeb (-τ) ∘ inv (S n)) (ball z' (ε / 2)) :=
        (moeb_diff hτ').comp ((inv_diff (hS n)).mono (hsub.trans hn)) hm
      have hφ0 : (moeb (-τ) ∘ inv (S n)) z' = 0 := by simp [moeb, ← hτ]
      have hzz : z ∈ ball z' (ε / 2) := by rw [mem_ball]; linarith
      have hSch := Complex.dist_le_div_mul_dist_of_mapsTo_ball (R₂ := 1) hφd (fun w hw => by
        rw [hφ0]; exact ball_subset_closedBall (moeb_maps hτ' (hm hw))) hzz
      rw [hφ0, dist_zero_right] at hSch
      have h3 : ‖moeb (-τ) (inv (S n) z)‖ ≤ 1 / 2 := by
        refine hSch.trans ?_
        rw [div_mul_eq_mul_div, one_mul, div_le_iff₀ (by positivity)]; linarith
      refine ⟨hn (mem_ball_self hε), ?_⟩
      -- invert the disk automorphism
      set v := moeb (-τ) (inv (S n) z) with hv
      set u := inv (S n) z with hu
      have hu1 : ‖u‖ < 1 := mem_ball_zero_iff.1 (inv_mem (hn (mem_ball_self hε)))
      have hvn : ‖-v‖ < 1 := by rw [norm_neg]; linarith
      have hd1 := moeb_den hτ' hu1
      have hd2 : 1 - (starRingEnd ℂ) (-v) * τ ≠ 0 := by
        have := moeb_den (t := v) (z := τ) (by linarith) hτ1
        simpa using this
      have hd3 := moeb_den hτ1 (z := v) (by linarith)
      have h4 : (v + τ) / (1 + (starRingEnd ℂ) τ * v) = u := by
        have hv' : v * (1 + (starRingEnd ℂ) (-τ) * u) = u + -τ := div_mul_cancel₀ _ hd1
        rw [map_neg] at hv'
        rw [div_eq_iff hd3]
        linear_combination hv'
      have h5 := norm_moebius_le (t := -τ) (s := v) hτ' (by linarith) (by simpa using hd3)
      have h6 : (v - -τ) / (1 - (starRingEnd ℂ) (-τ) * v) = u := by rw [← h4]; simp
      rw [h6, norm_neg] at h5
      refine h5.trans ?_
      have h7 : (1 - ρ) * (1 / 2) ≤ (1 - ‖τ‖) * (1 - ‖v‖) :=
        mul_le_mul (by linarith) (by linarith) (by norm_num) (by linarith)
      linarith
    -- extract a limit
    obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 hbound
    obtain ⟨τ, hτ, φ, hφ, hlimφ⟩ := (isCompact_closedBall (0 : ℂ) (1 - (1 - ρ) / 4)).tendsto_subseq
      (x := fun n => inv (S (n + n₀)) z) fun n => mem_closedBall_zero_iff.2 (hn₀ _ (Nat.le_add_left _ _)).2
    have hτ1 : ‖τ‖ < 1 := (mem_closedBall_zero_iff.1 hτ).trans_lt (by linarith)
    have hidx : Tendsto (fun n => φ n + n₀) atTop atTop := tendsto_atTop_mono (fun n => Nat.le_add_right _ _) hφ.tendsto_atTop
    have h8 := ev_tendsto (l := atTop) (a := fun n => (S (φ n + n₀)).1) (τ := fun n => inv (S (φ n + n₀)) z) (M := M)
      (Eventually.of_forall fun n k => ((hS _).1 k).1)
      (fun k => (((continuous_apply k).comp continuous_fst).tendsto s |>.comp hlim).comp hidx) hlimφ hτ1
    have h9 : ev s.1 τ = z := tendsto_nhds_unique h8 (tendsto_const_nhds.congr fun n =>
      (ev_inv (hn₀ _ (Nat.le_add_left _ _)).1).symm)
    exact ⟨τ, mem_ball_zero_iff.2 hτ1, h9⟩
  exact hN.subset_of_closure_inter_subset hso ⟨0, h0, zero_mem_src hs⟩ fun z hz => hcl z hz.2 hz.1

end

end

end HC
end MLC
