/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.HybridCharts.Montel

@[expose] public section

/-! # HybridCharts, Limits

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
namespace HC

section
open Set Filter Topology Metric Asymptotics Polynomial

/-! ## Taylor coefficients -/

/-- Taylor coefficient of a point of the slice. -/
noncomputable def tc {U : Set ℂ} (h : Tan U) (k : ℕ) : ℂ := iteratedDeriv k (fn h) 0 / k.factorial

lemma tc_sub_le {U : Set ℂ} (hU : IsOpen U) {ρ : ℝ} (hρ : 0 < ρ) (hρU : closedBall 0 ρ ⊆ U) (h h' : Tan U) (k : ℕ) :
    ‖tc h k - tc h' k‖ ≤ ‖h - h'‖ / ρ ^ k := by
  have h0U : (0 : ℂ) ∈ U := hρU (mem_closedBall_self hρ.le)
  have hd : ∀ h : Tan U, ContDiffAt ℂ k (fn h) 0 := fun h => ((fn_diff h).1.analyticAt (hU.mem_nhds h0U)).contDiffAt
  have h1 : tc h k - tc h' k = iteratedDeriv k (fn h - fn h') 0 / k.factorial := by
    rw [tc, tc, iteratedDeriv_sub (hd h) (hd h'), sub_div]
  have h2 := Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le (c := (0 : ℂ)) (C := ‖h - h'‖) (f := fn h - fn h') k hρ
    (((fn_diff h).1.sub (fn_diff h').1).mono (closure_ball (0 : ℂ) hρ.ne' ▸ hρU)).diffContOnCl
    fun z hz => fn_sub_le h h' (subset_closure (hρU (sphere_subset_closedBall hz)))
  have h3 : (0 : ℝ) < k.factorial := by exact_mod_cast k.factorial_pos
  rw [h1, norm_div, Complex.norm_natCast, div_le_iff₀ h3]
  exact h2.trans (le_of_eq (by ring))

lemma tc_hR {p : ℕ} (hp : 1 ≤ p) {U : Set ℂ} (hU : IsOpen U) (hb : Bornology.IsBounded U) (h0 : (0 : ℂ) ∈ U) {c : ℂ}
    (hA : A p c ≠ 0) (k : ℕ) : tc (hR p U c) k = rc p k c := by
  have h1 : fn (hR p U c) =ᶠ[𝓝 0] fun z => (RP p c).eval z := by
    filter_upwards [hU.mem_nhds h0] with z hz
    rw [fn_hR hp hb hA (subset_closure hz), eval_RP]
  have h2 : iteratedDeriv k (fun z => (RP p c).eval z) 0 = (derivative^[k] (RP p c)).eval 0 := by
    rw [iteratedDeriv_eq_iterate]
    have : ∀ (k : ℕ) (P : ℂ[X]), deriv^[k] (fun z => P.eval z) = fun z => (derivative^[k] P).eval z := by
      intro k
      induction k with
      | zero => intro P; rfl
      | succ k ih =>
        intro P
        rw [Function.iterate_succ_apply, Function.iterate_succ_apply, ← ih]
        congr 1; funext z; exact P.deriv
    rw [this]
  have h3 : (k.factorial : ℂ) ≠ 0 := by exact_mod_cast k.factorial_ne_zero
  rw [tc, h1.iteratedDeriv_eq, h2, ← coeff_zero_eq_eval_zero, coeff_iterate_derivative, zero_add, Nat.descFactorial_self,
    nsmul_eq_mul, coeff_RP, mul_div_cancel_left₀ _ h3]

lemma tc_bound {p : ℕ} (hp : 1 ≤ p) {U : Set ℂ} (hU : IsOpen U) (hb : Bornology.IsBounded U) {ρ : ℝ} (hρ : 0 < ρ)
    (hρU : closedBall 0 ρ ⊆ U) {c : ℂ} (hA : A p c ≠ 0) {B : ℝ} (hB : ∀ z ∈ U, ‖Ret p c z‖ ≤ B) (k : ℕ) :
    ‖rc p k c‖ ≤ B / ρ ^ k := by
  have h0U : (0 : ℂ) ∈ U := hρU (mem_closedBall_self hρ.le)
  rw [← tc_hR hp hU hb h0U hA, tc, norm_div, Complex.norm_natCast]
  have h2 := Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le (c := (0 : ℂ)) (C := B) (f := fn (hR p U c)) k hρ
    ((fn_diff _).1.mono (closure_ball (0 : ℂ) hρ.ne' ▸ hρU)).diffContOnCl
    fun z hz => by
      have hz' := hρU (sphere_subset_closedBall hz)
      rw [fn_hR hp hb hA (subset_closure hz')]; exact hB z hz'
  have h3 : (0 : ℝ) < k.factorial := by exact_mod_cast k.factorial_pos
  rw [div_le_iff₀ h3]
  exact h2.trans (le_of_eq (by ring))

/-- Two points of the slice with the same Taylor coefficients agree. -/
lemma eq_of_tc {U : Set ℂ} (hU : IsOpen U) (hc : IsPreconnected U) (h0 : (0 : ℂ) ∈ U) {h h' : Tan U}
    (he : ∀ k, tc h k = tc h' k) : h = h' := by
  have ha : ∀ h : Tan U, AnalyticOnNhd ℂ (fn h) U := fun h => (fn_diff h).1.analyticOnNhd hU
  have hd : ∀ k, iteratedDeriv k (fn h) 0 = iteratedDeriv k (fn h') 0 := fun k => by
    have h3 : (k.factorial : ℂ) ≠ 0 := by exact_mod_cast k.factorial_ne_zero
    have := he k
    rwa [tc, tc, div_left_inj₀ h3] at this
  have h1 : fn h =ᶠ[𝓝 0] fn h' := by
    have e1 := (ha h 0 h0).hasFPowerSeriesAt
    have e2 := (ha h' 0 h0).hasFPowerSeriesAt
    have : FormalMultilinearSeries.ofScalars ℂ (fun n => iteratedDeriv n (fn h) 0 / n.factorial) =
        FormalMultilinearSeries.ofScalars ℂ (fun n => iteratedDeriv n (fn h') 0 / n.factorial) := by
      congr 1; funext n; rw [hd]
    rw [this] at e1
    have h4 := e1.sub e2
    rw [sub_self] at h4
    filter_upwards [h4.eventually_eq_zero] with z hz using sub_eq_zero.1 hz
  have h2 := (ha h).eqOn_of_preconnected_of_eventuallyEq (ha h') hc h0 h1
  have h3 : EqOn (fn h) (fn h') (closure U) :=
    h2.of_subset_closure (fn_diff h).2 (fn_diff h').2 subset_closure subset_rfl
  have h4 : ‖h - h'‖ ≤ 0 := tan_dist_le le_rfl fun z hz => by rw [h3 hz, sub_self, norm_zero]
  exact sub_eq_zero.1 (norm_le_zero_iff.1 h4)

/-! ## Limits of pairs -/

lemma tendsto_G_seq {M' δ θ : ℝ} (hδ : 0 < δ) {S : ℕ → Co} {s : Co} (hs : s ∈ Box M' δ θ)
    (hSl : Tendsto S atTop (𝓝[Box M' δ θ] s)) {x : ℕ → ℂ} {z : ℂ} (hz : z ∈ src s) (hx : Tendsto x atTop (𝓝 z)) :
    Tendsto (fun n => G (S n) (x n)) atTop (𝓝 (G s z)) := by
  have h1 : Tendsto (fun n => (S n, x n)) atTop (𝓝[Box M' δ θ] s ×ˢ 𝓝 z) := hSl.prodMk hx
  have h2 := tendsto_G hδ hs hz
  generalize G = H at h2 ⊢
  exact h2.comp h1

/-- **[Jas26a, Lemma 8.1]**, second part: classes pass to the limit in the compact set of pairs. -/
lemma limclass (L3 : Lyu413) {M' δ θ : ℝ} (hδ : 0 < δ) (hθ : θ < 1) {S : ℕ → Co} {s : Co} (hS : ∀ n, S n ∈ Box M' δ θ)
    (hs : s ∈ Box M' δ θ) (hlim : Tendsto S atTop (𝓝 s)) {y : ℕ → M} {y₀ : M} (hy : Tendsto y atTop (𝓝 y₀))
    (hc : ∀ n, Cls (y n) (G (S n)) (src (S n))) : Cls y₀ (G s) (src s) := by
  have hSl : Tendsto S atTop (𝓝[Box M' δ θ] s) := tendsto_nhdsWithin_iff.2 ⟨hlim, Eventually.of_forall hS⟩
  have hθ' : Real.sqrt θ < 1 := by
    rw [Real.sqrt_lt' one_pos]; simpa using hθ
  -- non-escaping points of `G (S n)` are well inside the source
  have hin : ∀ n, ∀ z ∈ Kf (G (S n)) (src (S n)), ∃ t ∈ closedBall (0 : ℂ) (Real.sqrt θ), ev (S n).1 t = z := by
    intro n z hz
    obtain ⟨t, ht, rfl⟩ := Kf_subset hz
    have h1 := Kf_subset (Kf_maps hz)
    rw [G_ev (hS n) ht] at h1
    obtain ⟨u, hu, hue⟩ := src_subset (hS n) h1
    have hu' : ‖u‖ ≤ θ := mem_closedBall_zero_iff.1 hu
    have h2 : u = t ^ 2 := (hS n).2.2.2.2.2.1 (mem_ball_zero_iff.2 (hu'.trans_lt hθ)) (sq_mem_ball ht) hue
    refine ⟨t, mem_closedBall_zero_iff.2 (Real.le_sqrt_of_sq_le ?_), rfl⟩
    rw [← norm_pow, ← h2]; exact hu'
  have horb : ∀ k, (G s)^[k] 0 ∈ src s ∧ Tendsto (fun n => (G (S n))^[k] 0) atTop (𝓝 ((G s)^[k] 0)) := by
    intro k
    induction k with
    | zero => exact ⟨zero_mem_src hs, tendsto_const_nhds⟩
    | succ k ih =>
      have h1 : Tendsto (fun n => (G (S n))^[k + 1] 0) atTop (𝓝 ((G s)^[k + 1] 0)) := by
        simp only [Function.iterate_succ_apply']
        exact tendsto_G_seq hδ hs hSl ih.1 ih.2
      refine ⟨?_, h1⟩
      have h2 : ∀ n, ∃ t ∈ closedBall (0 : ℂ) (Real.sqrt θ), ev (S n).1 t = (G (S n))^[k + 1] 0 := fun n => by
        refine hin n _ ?_
        have : ∀ m, (G (S n))^[m] 0 ∈ Kf (G (S n)) (src (S n)) := fun m => by
          induction m with
          | zero => exact (hc n).1
          | succ m ih => rw [Function.iterate_succ_apply']; exact Kf_maps ih
        exact this _
      choose t ht hte using h2
      obtain ⟨t₀, ht₀, φ, hφ, htl⟩ := (isCompact_closedBall (0 : ℂ) (Real.sqrt θ)).tendsto_subseq ht
      have ht1 : ‖t₀‖ < 1 := (mem_closedBall_zero_iff.1 ht₀).trans_lt hθ'
      have h3 : Tendsto (fun n => ev (S (φ n)).1 (t (φ n))) atTop (𝓝 (ev s.1 t₀)) := by
        refine ev_tendsto (M := M') (Eventually.of_forall fun n m => ((hS _).1 m).1) (fun m => ?_) htl ht1
        have h4 : Continuous fun s : Co => s.1 m := (continuous_apply m).comp continuous_fst
        exact (h4.tendsto s).comp (hlim.comp hφ.tendsto_atTop)
      have h5 := tendsto_nhds_unique (h3.congr fun n => hte _) (h1.comp hφ.tendsto_atTop)
      rw [← h5]; exact mem_image_of_mem _ (mem_ball_zero_iff.2 ht1)
  refine L3 y y₀ (fun n => G (S n)) (G s) (fun n => src (S n)) (fun n => tgt (S n)) (src s) (tgt s) hy
    (fun n => ql_G hθ (hS n)) (fun n => nrm_G hδ (hS n)) hc (ql_G hθ hs) (nrm_G hδ hs) (fun k => (horb k).1)
    fun C hC hCc => ⟨?_, ?_⟩
  · exact (hSl.eventually (near_compact hδ hs hCc hC one_pos)).mono fun n h => h.1
  · rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    filter_upwards [hSl.eventually (near_compact hδ hs hCc hC hε)] with n hn z hz
    rw [dist_comm, dist_eq_norm]; exact hn.2 z hz

/-- The set of pairs of class `y` is compact. -/
lemma compact_cls (L3 : Lyu413) {M' δ θ : ℝ} (hδ : 0 < δ) (hθ : θ < 1) (y : M) :
    IsCompact {s | s ∈ Box M' δ θ ∧ Cls y (G s) (src s)} := by
  refine (box_compact (M := M') hδ hθ).of_isClosed_subset (IsSeqClosed.isClosed ?_) fun s hs => hs.1
  intro S s hS hlim
  have hs := (box_closed (M := M') hδ hθ).mem_of_tendsto hlim (Eventually.of_forall fun n => (hS n).1)
  exact ⟨hs, limclass L3 hδ hθ (fun n => (hS n).1) hs hlim tendsto_const_nhds fun n => (hS n).2⟩

section
variable {T : TuningData} {b D θ L : ℝ} {y : M}

/-- **"Limits in a chart", [Jas26a, Section 8.4]**: if representatives converge to `s`, and `s` is close to the center of the
chart, then the parameters lie in the open set of the chart and the returns converge in the slice. -/
lemma catch_limit (hb : 0 < b) (hD : 0 < D) (hθ : θ < 1) (hL : 2 * (D ^ 2 / b ^ 2) < L)
    (X : Chart y b (D ^ 2 / b ^ 2) (b ^ 2 / D ^ 2) θ) {ε : ℝ} (hεr : ε ≤ X.r) {p : ℕ → ℕ} (hp : ∀ n, 1 ≤ p n)
    {c a : ℕ → ℂ} (hc : ∀ n, ‖c n‖ < 4) {S : ℕ → Co} {s : Co} (hS : ∀ n, S n ∈ BoxD b D θ) (hs : s ∈ BoxD b D θ)
    (hlim : Tendsto S atTop (𝓝 s)) (hRep : ∀ n, Rep (p n) (c n) (a n) (S n)) (h1 : closure X.Up ⊆ src s) {ε' : ℝ}
    (hε' : ε' < ε) (h2 : ∀ z ∈ closure X.U, ‖G s z - fn X.h₀ z‖ ≤ ε') (hε0 : 0 ≤ ε') :
    ∃ g : Tan X.U, g ∈ closedBall X.h₀ X.r ∧ (∀ z ∈ closure X.U, fn g z = G s z) ∧
      Tendsto (fun n => hR (p n) X.U (c n)) atTop (𝓝 g) ∧
      ∀ᶠ n in atTop, c n ∈ OO X L (p n) (a n) ∧ ‖hR (p n) X.U (c n) - X.h₀‖ < ε := by
  have hδ : 0 < b ^ 2 / D ^ 2 := by positivity
  have hSl : Tendsto S atTop (𝓝[BoxD b D θ] s) := tendsto_nhdsWithin_iff.2 ⟨hlim, Eventually.of_forall hS⟩
  have hUs : closure X.U ⊆ src s := (X.UUp.trans subset_closure).trans h1
  have hso := (ql_G hθ hs).isOpen
  obtain ⟨g₀, hg₀⟩ := exists_tan (U := X.U) X.E.bdd (F := fun z => G s z - z ^ 2)
    (((G_diff hs).mono hUs).diffContOnCl.sub (differentiable_pow 2).diffContOnCl) (by
      refine (nrm_G hδ hs).congr_left fun z => ?_
      ring)
  have hg : ∀ z ∈ closure X.U, fn g₀ z = G s z := fun z hz => by
    rw [fn_of _ hz, hg₀ ⟨z, hz⟩]; ring
  have hgn : ‖g₀ - X.h₀‖ ≤ ε' := tan_dist_le hε0 fun z hz => by rw [hg z hz]; exact h2 z hz
  have hfn : ∀ n, closure X.Up ⊆ src (S n) → ∀ z ∈ closure X.U, fn (hR (p n) X.U (c n)) z = G (S n) z := by
    intro n hn z hz
    obtain ⟨-, -, -, -, hA, -, h5⟩ := hRep n
    rw [fn_hR (hp n) X.E.bdd hA hz, h5 (hn (subset_closure (X.UUp hz)))]
  have hl : Tendsto (fun n => hR (p n) X.U (c n)) atTop (𝓝 g₀) := by
    rw [Metric.tendsto_nhds]
    intro η hη
    filter_upwards [hSl.eventually (near_compact hδ hs X.compUp h1 (half_pos hη))] with n hn
    rw [dist_eq_norm]
    refine (tan_dist_le (half_pos hη).le fun z hz => ?_).trans_lt (half_lt_self hη)
    rw [hfn n hn.1 z hz, hg z hz]; exact (hn.2 z (subset_closure (X.UUp hz))).le
  refine ⟨g₀, mem_closedBall_iff_norm.2 (hgn.trans (hε'.le.trans hεr)), hg, hl, ?_⟩
  have h6 : ∀ᶠ n in atTop, ‖hR (p n) X.U (c n) - X.h₀‖ < ε :=
    (hl.sub_const _).norm.eventually_lt_const (hgn.trans_lt hε')
  filter_upwards [h6, hSl.eventually (near_compact hδ hs X.compUp h1 one_pos)] with n h7 h8
  refine ⟨?_, h7⟩
  obtain ⟨E, V, h9, h10, hA, h11, h12⟩ := hRep n
  refine mem_OO X (hp n) h9 h10 (hc n) hA (h11 ▸ h8.1) (h7.trans_le hεr) fun z hz => ?_
  rw [← h12 (h8.1 hz)]
  exact (G_norm_le (hS n) (h8.1 hz)).trans_lt (by linarith)

/-! ## Lemma 8.4 -/

lemma word_eq {w w' : List T.P} {i i' : T.P} (hp : per T w i = per T w' i') (hc : cen T w i = cen T w' i') :
    w ++ [i] = w' ++ [i'] := by
  have key : ∀ {v v' : List T.P}, T.wordPeriod v = T.wordPeriod v' → v <+: v' → v = v' := by
    rintro v _ h ⟨t, rfl⟩
    cases t with
    | nil => simp
    | cons j t =>
      exfalso
      have h1 : T.wordPeriod (v ++ j :: t) = T.wordPeriod v * (T.period j * T.wordPeriod t) := by
        simp [TuningData.wordPeriod]
      have h2 := T.two_le_period j
      have h3 := T.one_le_wordPeriod t
      have h4 := T.one_le_wordPeriod v
      have h5 : 2 ≤ T.period j * T.wordPeriod t := by nlinarith
      rw [h1] at h; nlinarith
  rcases T.prefix_or_prefix (v := w ++ [i]) (w := w' ++ [i']) ⟨_, rfl⟩ ⟨_, (Subtype.ext hc).symm⟩ with h | h
  · exact key hp h
  · exact (key hp.symm h).symm

end

end

end HC
end MLC
