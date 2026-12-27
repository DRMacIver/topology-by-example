/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.LocalMaps
public import MLC.AreaMap.Repelling

@[expose] public section

/-! # AreaMap, Vertex

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 9. Appendix B.4: the vertices are on the boundaries of the basins -/

/-- Zeros of a holomorphic function can be divided out. -/
lemma divide {ι : Type*} [DecidableEq ι] {U : Set ℂ} (hU : IsOpen U) (s : Finset ι) (z : ι → ℂ) (hz : ∀ i ∈ s, z i ∈ U)
    (hi : ∀ i ∈ s, ∀ j ∈ s, z i = z j → i = j) {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g U) (h0 : ∀ i ∈ s, g (z i) = 0) :
    ∃ Q : ℂ → ℂ, DifferentiableOn ℂ Q U ∧ ∀ w, g w = (∏ i ∈ s, (w - z i)) * Q w := by
  induction s using Finset.induction_on with
  | empty => exact ⟨g, hg, fun w => by simp⟩
  | insert a s ha ih =>
    obtain ⟨Q, hQ, hQe⟩ := ih (fun i hi' => hz i (Finset.mem_insert_of_mem hi'))
      (fun i hi' j hj => hi i (Finset.mem_insert_of_mem hi') j (Finset.mem_insert_of_mem hj))
      (fun i hi' => h0 i (Finset.mem_insert_of_mem hi'))
    have ha' := Finset.mem_insert_self a s
    have hQa : Q (z a) = 0 := by
      have h1 := hQe (z a)
      rw [h0 a ha'] at h1
      refine (mul_eq_zero.1 h1.symm).resolve_left (Finset.prod_ne_zero_iff.2 fun i hi' h2 => ha ?_)
      rw [hi a ha' i (Finset.mem_insert_of_mem hi') (sub_eq_zero.1 h2)]; exact hi'
    refine ⟨dslope Q (z a), (Complex.differentiableOn_dslope (hU.mem_nhds (hz a ha'))).2 hQ, fun w => ?_⟩
    have h2 := sub_smul_dslope Q (z a) w
    rw [hQa, sub_zero, smul_eq_mul] at h2
    rw [Finset.prod_insert ha, hQe w, ← h2]; ring

/-- the bound that follows from the maximum principle -/
lemma prod_bound {ι : Type*} [DecidableEq ι] {α : ℂ} {r M : ℝ} (hr : 0 < r) (s : Finset ι) (z : ι → ℂ) (hz : ∀ i ∈ s, z i ∈ ball α (r / 2))
    (hi : ∀ i ∈ s, ∀ j ∈ s, z i = z j → i = j) {g : ℂ → ℂ} (hg : Differentiable ℂ g) (h0 : ∀ i ∈ s, g (z i) = 0)
    (hM : ∀ w ∈ closedBall α r, ‖g w‖ ≤ M) {w : ℂ} (hw : w ∈ closedBall α r) :
    ‖g w‖ ≤ M / (r / 2) ^ s.card * ∏ i ∈ s, ‖w - z i‖ := by
  obtain ⟨Q, hQ, hQe⟩ := divide isOpen_univ s z (fun _ _ => mem_univ _) hi hg.differentiableOn h0
  have hQd : Differentiable ℂ Q := differentiableOn_univ.1 hQ
  have h1 : ‖Q w‖ ≤ M / (r / 2) ^ s.card := by
    refine Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball hQd.diffContOnCl (fun x hx => ?_)
      (by rwa [closure_ball _ hr.ne'])
    rw [frontier_ball _ hr.ne', mem_sphere_iff_norm] at hx
    have h2 : (r / 2) ^ s.card ≤ ‖∏ i ∈ s, (x - z i)‖ := by
      rw [norm_prod, ← Finset.prod_const]
      refine Finset.prod_le_prod₀ (fun i _ => by positivity) fun i hi' => ?_
      have h3 := mem_ball_iff_norm.1 (hz i hi')
      have h4 := norm_sub_le_norm_sub_add_norm_sub x (z i) α
      linarith
    have h3 := hM x (by rw [mem_closedBall_iff_norm]; exact hx.le)
    rw [hQe x, norm_mul] at h3
    rw [le_div_iff₀ (by positivity), mul_comm]
    exact (mul_le_mul_of_nonneg_right h2 (norm_nonneg _)).trans h3
  rw [hQe w, norm_mul, norm_prod, mul_comm]
  gcongr

/-- **Counting zeros** (the part of Hurwitz' theorem that is used): if `N` distinct zeros of `H_x` tend to `α`, the limit has a zero of
order at least `N` at `α`. -/
lemma order_ge {ι X : Type*} [DecidableEq ι] {l : Filter X} [l.NeBot] {H : X → ℂ → ℂ} {H₀ : ℂ → ℂ} {α : ℂ} (hd : ∀ x, Differentiable ℂ (H x))
    (hH₀ : AnalyticAt ℂ H₀ α) (hlim : ∀ w, Tendsto (fun x => H x w) l (𝓝 (H₀ w)))
    {M : ℝ} (hM : ∀ᶠ x in l, ∀ w ∈ closedBall α 1, ‖H x w‖ ≤ M) (s : Finset ι) {z : ι → X → ℂ}
    (hz : ∀ i ∈ s, Tendsto (z i) l (𝓝 α)) (hi : ∀ᶠ x in l, ∀ i ∈ s, ∀ j ∈ s, z i x = z j x → i = j)
    (h0 : ∀ᶠ x in l, ∀ i ∈ s, H x (z i x) = 0) : (s.card : ℕ∞) ≤ analyticOrderAt H₀ α := by
  have hb : ∀ w ∈ closedBall α 1, ‖H₀ w‖ ≤ M / (1 / 2) ^ s.card * ‖w - α‖ ^ s.card := fun w hw => by
    have h1 : Tendsto (fun x => M / (1 / 2) ^ s.card * ∏ i ∈ s, ‖w - z i x‖) l (𝓝 (M / (1 / 2) ^ s.card * ∏ i ∈ s, ‖w - α‖)) :=
      (tendsto_finsetProd s fun i hi' => (tendsto_const_nhds.sub (hz i hi')).norm).const_mul _
    rw [Finset.prod_const] at h1
    refine le_of_tendsto_of_tendsto (hlim w).norm h1 ?_
    have h2 : ∀ᶠ x in l, ∀ i ∈ s, z i x ∈ ball α (1 / 2) :=
      (Finset.eventually_all s).2 fun i hi' => (hz i hi').eventually (ball_mem_nhds _ (half_pos one_pos))
    filter_upwards [hM, hi, h0, h2] with x a1 a2 a3 a4
    exact prod_bound one_pos s (fun i => z i x) a4 a2 (hd x) a3 a1 hw
  by_contra! hlt
  obtain ⟨p, hp⟩ := ENat.ne_top_iff_exists.1 (ne_top_of_lt hlt)
  rw [← hp] at hlt
  have hlt' : p < s.card := by exact_mod_cast hlt
  obtain ⟨g, hg, hg0, hge⟩ := hH₀.analyticOrderAt_eq_natCast.1 hp.symm
  refine hg0 (norm_le_zero_iff.1 ?_)
  have h1 : Tendsto (fun w => M / (1 / 2) ^ s.card * ‖w - α‖ ^ (s.card - p)) (𝓝[≠] α) (𝓝 0) := by
    have : Tendsto (fun w => M / (1 / 2) ^ s.card * ‖w - α‖ ^ (s.card - p)) (𝓝 α) (𝓝 (M / (1 / 2) ^ s.card * ‖α - α‖ ^ (s.card - p))) :=
      (by fun_prop : Continuous fun w => M / (1 / 2) ^ s.card * ‖w - α‖ ^ (s.card - p)).tendsto α
    rw [sub_self, norm_zero, zero_pow (by omega), mul_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  refine le_of_tendsto_of_tendsto (hg.continuousAt.norm.tendsto.mono_left nhdsWithin_le_nhds) h1 ?_
  filter_upwards [nhdsWithin_le_nhds hge, nhdsWithin_le_nhds (closedBall_mem_nhds α one_pos), self_mem_nhdsWithin] with w a1 a2 a3
  have h2 := hb w a2
  have h3 : 0 < ‖w - α‖ := norm_pos_iff.2 (sub_ne_zero.2 a3)
  rw [a1, norm_smul, norm_pow, ← Nat.sub_add_cancel hlt'.le, pow_add _ (s.card - p), pow_add ‖w - α‖] at h2
  rw [← Nat.sub_add_cancel hlt'.le, pow_add _ (s.card - p), Nat.add_sub_cancel]
  have h4 : ‖w - α‖ ^ p * ‖g w‖ ≤ ‖w - α‖ ^ p * (M / ((1 / 2) ^ (s.card - p) * (1 / 2) ^ p) * ‖w - α‖ ^ (s.card - p)) := by
    refine h2.trans (le_of_eq ?_); ring
  exact le_of_mul_le_mul_left h4 (by positivity)

/-- PROVED (`PlaneRest.parabolicFact`; Fatou, Leau): the parabolic cycle of `z² + c`. If a point `α` of exact period `q` has a primitive `k`-th root of unity as its
multiplier, then every fixed point of `f^{kq}` with multiplier `1` is on the cycle of `α` ("at the root every cycle other than the parabolic one is
repelling"), and `f^{kq} - id` vanishes at `α` to the order `k + 1`: there is one cycle of petals, since every such cycle attracts the critical
orbit. [Milnor, Dynamics in one complex variable (1990), Theorems 7.6 and 7.10]; the same facts are fields of `RootData` in RootCycle.lean. -/
def ParabolicFact : Prop := ∀ (c α : ℂ) (q k : ℕ), 0 < q → 0 < k → minimalPeriod (f c) α = q → IsPrimitiveRoot (m q c α) k →
  (∀ z, (f c)^[k * q] z = z → m (k * q) c z = 1 → ∃ i : ℕ, (f c)^[i] α = z) ∧
    analyticOrderAt (fun z => (f c)^[k * q] z - z) α = (k + 1 : ℕ)

lemma differentiableOn_iter {ψ y : ℂ → ℂ} {U : Set ℂ} (hψ : DifferentiableOn ℂ ψ U) (hy : DifferentiableOn ℂ y U) (l : ℕ) :
    DifferentiableOn ℂ (fun μ => (f (ψ μ))^[l] (y μ)) U := fun μ hμ =>
  (differentiable_J l (ψ μ, y μ)).comp_differentiableWithinAt (f := fun μ => (ψ μ, y μ)) (s := U) μ ((hψ μ hμ).prodMk (hy μ hμ))

/-- the period of the attracting cycle is exactly `n` -/
lemma NB.period {c μ : ℂ} {n : ℕ} {φ : ℂ → ℂ} (h : NB c n μ φ) (hn : 0 < n) : minimalPeriod (f c) (φ 0) = n := by
  have hp : IsPeriodicPt (f c) n (φ 0) := h.fix
  refine le_antisymm (hp.minimalPeriod_le hn) ?_
  by_contra! hlt
  exact h.disj _ (hp.minimalPeriod_pos hn) hlt 0 NB.zmem ⟨0, NB.zmem, iterate_minimalPeriod.symm⟩

/-- The landing points of the arms of `D_0`, as a holomorphic function on the component. -/
theorem exists_vertex {ψ : ℂ → ℂ} {φ : ℂ → ℂ → ℂ} {n : ℕ} (hn : 0 < n) (hψ : DifferentiableOn ℂ ψ (ball 0 1))
    (h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) n μ (φ μ)) : ∃ y : ℂ → ℂ, DifferentiableOn ℂ y (ball 0 1) ∧ ∀ μ ∈ ball (0 : ℂ) 1,
      (f (ψ μ))^[n] (y μ) = y μ ∧ Land (φ μ) (y μ) ∧ y μ ∈ frontier (φ μ '' ball 0 1) ∧ 1 < ‖m n (ψ μ) (y μ)‖ := by
  have hex : ∀ μ, ∃ y, μ ∈ ball (0 : ℂ) 1 → (f (ψ μ))^[n] y = y ∧ Land (φ μ) y ∧ y ∈ frontier (φ μ '' ball 0 1) ∧ 1 < ‖m n (ψ μ) y‖ :=
    fun μ => by
      by_cases hμ : μ ∈ ball (0 : ℂ) 1
      · have hμn : ‖μ‖ < 1 := by simpa using hμ
        obtain ⟨y, h1, h2, h3⟩ := (h μ hμ).exists_land hn hμn
        exact ⟨y, fun _ => ⟨h1, h3, h2, (h μ hμ).land_rep hn hμn h1 h2⟩⟩
      · exact ⟨0, fun h' => absurd h' hμ⟩
  choose y hy using hex
  exact ⟨y, land_analytic hn hψ h (fun μ hμ => (hy μ hμ).1) (fun μ hμ => (hy μ hμ).2.1) (fun μ hμ => (hy μ hμ).2.2.2), hy⟩

/-- `|ν| ≤ 2 log β`, so the multiplier of the landing point tends to `1` as `μ → 1` along the radius. -/
lemma mult_to_one {ψ y : ℂ → ℂ} {φ : ℂ → ℂ → ℂ} {n : ℕ} (hn : 0 < n) (hψ : DifferentiableOn ℂ ψ (ball 0 1))
    (h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) n μ (φ μ)) (hyd : DifferentiableOn ℂ y (ball 0 1)) (hy : ∀ μ ∈ ball (0 : ℂ) 1,
      (f (ψ μ))^[n] (y μ) = y μ ∧ Land (φ μ) (y μ) ∧ y μ ∈ frontier (φ μ '' ball 0 1) ∧ 1 < ‖m n (ψ μ) (y μ)‖) :
    Tendsto (fun x : ℝ => m n (ψ x) (y x)) (𝓝[<] 1) (𝓝 1) := by
  obtain ⟨E, hE, -⟩ := exists_areaMap hn (mul_one n) hψ h hyd (fun μ hμ => (hy μ hμ).1) (fun μ hμ => (hy μ hμ).2.1)
    (fun μ hμ => (hy μ hμ).2.2.1) (fun μ hμ => (hy μ hμ).2.2.2)
  obtain ⟨ν, -, hν⟩ := hE.exists_nu (fun μ hμ => (hy μ hμ).2.2.2)
  have hev : ∀ᶠ x : ℝ in 𝓝[<] 1, x ∈ Ico (0 : ℝ) 1 := Ico_mem_nhdsLT zero_lt_one
  have hb : ∀ x ∈ Ico (0 : ℝ) 1, (x : ℂ) ∈ ball (0 : ℂ) 1 := fun x hx => by
    rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg hx.1]; exact hx.2
  have h1 : Tendsto (fun x : ℝ => ν x) (𝓝[<] 1) (𝓝 0) := by
    have h2 : Tendsto (fun x : ℝ => 2 * (1 - x)) (𝓝[<] 1) (𝓝 0) := by
      have : Tendsto (fun x : ℝ => 2 * (1 - x)) (𝓝 1) (𝓝 (2 * (1 - 1))) := (by fun_prop : Continuous fun x : ℝ => 2 * (1 - x)).tendsto 1
      rw [sub_self, mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    refine squeeze_zero_norm' ?_ h2
    filter_upwards [hev] with x hx
    obtain ⟨h3, h4⟩ := hν x (hb x hx)
    rw [pow_one] at h3
    have h5 : Real.log ‖m n (ψ x) (y x)‖ ≤ ‖ν x‖ := by
      rw [← h3, Complex.norm_exp, Real.log_exp]; exact (le_abs_self _).trans (abs_re_le_norm _)
    have h6 := lb_real hx.1 hx.2
    have h7 := (lb_pos (μ := (x : ℂ)) (by simpa using hb x hx)).le
    have h8 : ‖ν x‖ ^ 2 ≤ 2 * ‖ν x‖ * (1 - x) := h4.trans (by gcongr)
    by_contra! h9
    nlinarith [hx.2]
  have h2 := (Complex.continuous_exp.tendsto 0).comp h1
  rw [exp_zero] at h2
  refine h2.congr' ?_
  filter_upwards [hev] with x hx
  simp only [comp_apply]
  rw [(hν x (hb x hx)).1, pow_one]

lemma ultra_lim {X : Type*} (𝒰 : Ultrafilter X) {g : X → ℂ} {R : ℝ} (h : ∀ᶠ x in 𝒰, ‖g x‖ ≤ R) : ∃ a, Tendsto g 𝒰 (𝓝 a) := by
  obtain ⟨a, -, ha⟩ := (isCompact_closedBall (0 : ℂ) R).ultrafilter_le_nhds' (𝒰.map g) (by
    change ∀ᶠ x in 𝒰, g x ∈ closedBall 0 R
    exact h.mono fun x hx => by rwa [mem_closedBall_zero_iff])
  exact ⟨a, ha⟩

/-- **[Jas26b, Appendix B.4]**: the landing point of the arm of `D_0` is a vertex: `y = f^j ∘ V` on `𝔻`. -/
theorem vertex_eq (hP : ParabolicFact) {ψ V y : ℂ → ℂ} {φ : ℂ → ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} (hnm : 0 < nm) (hk : 2 ≤ k)
    (hξ : IsPrimitiveRoot ξ k) (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (hψ1 : AnalyticAt ℂ ψ 1)
    (h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) (k * nm) μ (φ μ)) (hV : Branch ψ nm (ball 0 1) V)
    (hVl : Tendsto (fun μ => m nm (ψ μ) (V μ)) (𝓝[ball 0 1] 1) (𝓝 ξ))
    (hyd : DifferentiableOn ℂ y (ball 0 1)) (hy : ∀ μ ∈ ball (0 : ℂ) 1,
      (f (ψ μ))^[k * nm] (y μ) = y μ ∧ Land (φ μ) (y μ) ∧ y μ ∈ frontier (φ μ '' ball 0 1) ∧ 1 < ‖m (k * nm) (ψ μ) (y μ)‖) :
    ∃ j : ℕ, ∀ μ ∈ ball (0 : ℂ) 1, y μ = (f (ψ μ))^[j] (V μ) := by
  set n := k * nm
  have hn : 0 < n := by positivity
  have hnmn : nm < n := by simp only [n]; nlinarith
  have hVn : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[n] (V μ) = V μ := fun μ hμ => by
    simp only [n]; rw [mul_comm, iterate_mul, iterate_fixed (fix_of_period (hV.per μ hμ))]
  have hξ1 : ξ ≠ 1 := hξ.ne_one (by omega)
  -- limits along an ultrafilter
  set 𝒰 := Ultrafilter.of (𝓝[<] (1 : ℝ))
  have h𝒰 : (𝒰 : Filter ℝ) ≤ 𝓝[<] 1 := Ultrafilter.of_le _
  have hrad : Tendsto (fun x : ℝ => (x : ℂ)) 𝒰 (𝓝[ball 0 1] 1) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := (Complex.continuous_ofReal.tendsto (1 : ℝ)).mono_left (h𝒰.trans nhdsWithin_le_nhds)
      simpa using this
    · refine h𝒰 ?_
      filter_upwards [Ico_mem_nhdsLT (zero_lt_one' ℝ)] with x hx
      rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg hx.1]; exact hx.2
  have hev : ∀ᶠ x : ℝ in 𝒰, (x : ℂ) ∈ ball (0 : ℂ) 1 := (tendsto_nhdsWithin_iff.1 hrad).2
  have hψl : Tendsto (fun x : ℝ => ψ x) 𝒰 (𝓝 (ψ 1)) := hψ1.continuousAt.tendsto.comp (tendsto_nhdsWithin_iff.1 hrad).1
  have hbd : ∀ {g : ℝ → ℂ}, (∀ᶠ x : ℝ in 𝒰, (f (ψ x))^[n] (g x) = g x) → ∃ a, Tendsto g 𝒰 (𝓝 a) := fun {g} hg => by
    refine ultra_lim 𝒰 (R := max 3 (‖ψ 1‖ + 1)) ?_
    filter_upwards [hg, hψl.norm.eventually (gt_mem_nhds (lt_add_one _))] with x h1 h2
    exact periodic_le hn h1 (le_max_left _ _) (h2.le.trans (le_max_right _ _))
  obtain ⟨α, hα⟩ := hbd (g := fun x : ℝ => V x) (hev.mono fun x hx => hVn x hx)
  obtain ⟨w, hw⟩ := hbd (g := fun x : ℝ => φ x 0) (hev.mono fun x hx => (h x hx).fix)
  obtain ⟨y₁, hy₁⟩ := hbd (g := fun x : ℝ => y x) (hev.mono fun x hx => (hy x hx).1)
  have hfixl : ∀ {g : ℝ → ℂ} {a : ℂ} {p : ℕ}, Tendsto g 𝒰 (𝓝 a) → (∀ᶠ x : ℝ in 𝒰, (f (ψ x))^[p] (g x) = g x) → (f (ψ 1))^[p] a = a :=
    fun {g a p} h1 h2 => tendsto_nhds_unique (tendsto_iter' hψl h1 p) (h1.congr' (h2.mono fun x hx => hx.symm))
  have hαm : m nm (ψ 1) α = ξ := tendsto_nhds_unique (tendsto_m hψl hα nm) (hVl.comp hrad)
  have hαf : (f (ψ 1))^[nm] α = α := hfixl hα (hev.mono fun x hx => fix_of_period (hV.per x hx))
  have hαp : minimalPeriod (f (ψ 1)) α = nm := by
    refine period_of_closure hnm (E := {p : ℂ × ℂ | p.1 ∈ ball (0 : ℂ) 1 ∧ p.2 = V p.1}) ?_ ?_ hψ1 hαf (by rw [hαm]; exact hξ1)
    · rintro ⟨μ, z⟩ ⟨h1, h2⟩
      simp only at h1 h2 ⊢
      rw [h2]; exact hV.per μ h1
    · exact mem_closure_of_tendsto ((tendsto_nhdsWithin_iff.1 hrad).1.prodMk_nhds hα) (hev.mono fun x hx => ⟨hx, rfl⟩)
  obtain ⟨hP1, hP2⟩ := hP (ψ 1) α nm k hnm (by omega) hαp (by rw [hαm]; exact hξ)
  have hαn : (f (ψ 1))^[n] α = α := hfixl hα (hev.mono fun x hx => hVn x hx)
  -- the limits of the attracting cycle and of `y` are on the parabolic cycle
  have hback : ∀ {z : ℂ}, (∃ i : ℕ, (f (ψ 1))^[i] α = z) → ∃ i : ℕ, (f (ψ 1))^[i] z = α := by
    rintro z ⟨i, rfl⟩
    refine ⟨(n - 1) * i, ?_⟩
    rw [← iterate_add_apply, show (n - 1) * i + i = n * i by
      obtain ⟨p, hp⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'; rw [hp]; simp; ring, iterate_mul, iterate_fixed hαn]
  have hwm : m n (ψ 1) w = 1 := tendsto_nhds_unique (tendsto_m hψl hw n)
    ((tendsto_nhdsWithin_iff.1 hrad).1.congr' (hev.mono fun x hx => ((h x hx).mult (by simpa using hx)).symm))
  obtain ⟨i₀, hi₀⟩ := hback (hP1 w (hfixl hw (hev.mono fun x hx => (h x hx).fix)) hwm)
  have hym : m n (ψ 1) y₁ = 1 := tendsto_nhds_unique (tendsto_m hψl hy₁ n) ((mult_to_one hn hψ h hyd hy).mono_left h𝒰)
  obtain ⟨j₀, hj₀⟩ := hback (hP1 y₁ (hfixl hy₁ (hev.mono fun x hx => (hy x hx).1)) hym)
  -- at one parameter `f^{j₀} y = V`
  have hone : ∃ x : ℝ, (x : ℂ) ∈ ball (0 : ℂ) 1 ∧ (f (ψ x))^[j₀] (y x) = V x := by
    by_contra! hcon
    set z : ℕ → ℝ → ℂ := fun i x => if i < k then (f (ψ x))^[i₀ + i * nm] (φ x 0) else if i = k then V x else (f (ψ x))^[j₀] (y x)
    have hz1 : ∀ i < k, z i = fun x : ℝ => (f (ψ x))^[i₀ + i * nm] (φ x 0) := fun i hi => by funext x; exact ite_eq_left hi
    have hz2 : z k = fun x : ℝ => V x := by funext x; simp [z]
    have hz3 : z (k + 1) = fun x : ℝ => (f (ψ x))^[j₀] (y x) := by
      funext x; simp [z]
    have hcases : ∀ i ∈ Finset.range (k + 2), i < k ∨ i = k ∨ i = k + 1 := fun i hi => by rw [Finset.mem_range] at hi; omega
    have hfixz : ∀ x : ℝ, (x : ℂ) ∈ ball (0 : ℂ) 1 → ∀ i ∈ Finset.range (k + 2), (f (ψ x))^[n] (z i x) = z i x := fun x hx i hi => by
      rcases hcases i hi with h1 | rfl | rfl
      · rw [hz1 i h1]; exact iter_fix (h x hx).fix _
      · rw [hz2]; exact hVn x hx
      · rw [hz3]; exact iter_fix (hy x hx).1 _
    have hmain := order_ge (l := (𝒰 : Filter ℝ)) (H := fun x w => (f (ψ x))^[n] w - w) (H₀ := fun w => (f (ψ 1))^[n] w - w) (α := α)
      (M := sSup ((fun p : ℂ × ℂ => ‖(f p.1)^[n] p.2 - p.2‖) '' (closedBall (ψ 1) 1 ×ˢ closedBall α 1))) (z := z)
      (fun x w => ((hasDerivAt_iter n (ψ x) w).differentiableAt.sub differentiableAt_id))
      (by
        have : Differentiable ℂ fun w => (f (ψ 1))^[n] w - w := fun w => (hasDerivAt_iter n (ψ 1) w).differentiableAt.sub differentiableAt_id
        exact this.analyticAt α)
      (fun w => (tendsto_iter' hψl tendsto_const_nhds n).sub tendsto_const_nhds)
      (by
        have hc : Continuous fun p : ℂ × ℂ => ‖(f p.1)^[n] p.2 - p.2‖ := ((contDiff_J n).continuous.sub continuous_snd).norm
        have hK : IsCompact (closedBall (ψ 1) 1 ×ˢ closedBall α 1) := (isCompact_closedBall _ _).prod (isCompact_closedBall _ _)
        filter_upwards [hψl.eventually (closedBall_mem_nhds _ one_pos)] with x hx w hw
        exact le_csSup (hK.image hc).bddAbove ⟨(ψ x, w), ⟨hx, hw⟩, rfl⟩)
      (Finset.range (k + 2))
      (fun i hi => by
        rcases hcases i hi with h1 | rfl | rfl
        · rw [hz1 i h1]
          have h2 := tendsto_iter' hψl hw (i₀ + i * nm)
          rwa [add_comm i₀, iterate_add_apply, hi₀, mul_comm i, iterate_mul, iterate_fixed hαf, add_comm, mul_comm nm] at h2
        · rw [hz2]; exact hα
        · rw [hz3]
          have h2 := tendsto_iter' hψl hy₁ j₀
          rwa [hj₀] at h2)
      (by
        filter_upwards [hev] with x hx
        have hx1 : ‖(x : ℂ)‖ < 1 := by simpa using hx
        have hN := h x hx
        have hNp := hN.period hn
        have hNper : φ x 0 ∈ periodicPts (f (ψ x)) := mk_mem_periodicPts hn hN.fix
        have a1 : ∀ i < k, ∀ j < k, z i x = z j x → i = j := fun i hi j hj e => by
          rw [hz1 i hi, hz1 j hj] at e
          have e0 : ∀ l : ℕ, (f (ψ x))^[(n - 1) * i₀] ((f (ψ x))^[i₀ + l * nm] (φ x 0)) = (f (ψ x))^[l * nm] (φ x 0) := fun l => by
            rw [← iterate_add_apply, show (n - 1) * i₀ + (i₀ + l * nm) = l * nm + n * i₀ by
              obtain ⟨p, hp⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'; rw [hp]; simp; ring, iterate_add_apply, iterate_mul (f (ψ x)) n,
              iterate_fixed hN.fix]
          have e1 := congrArg (f (ψ x))^[(n - 1) * i₀] e
          simp only [e0] at e1
          have e2 := iterate_injOn_Iio_minimalPeriod (f := f (ψ x)) (x := φ x 0)
            (by rw [mem_Iio, hNp]; exact Nat.mul_lt_mul_of_pos_right hi hnm)
            (by rw [mem_Iio, hNp]; exact Nat.mul_lt_mul_of_pos_right hj hnm) e1
          exact Nat.eq_of_mul_eq_mul_right hnm e2
        have b1 : ∀ i < k, m n (ψ x) (z i x) = x := fun i hi => by
          rw [hz1 i hi]; exact (m_iter hN.fix _).trans (hN.mult hx1)
        have hrepV : 1 < ‖m n (ψ x) (V x)‖ := by
          refine repelling hn hn hN.fix (by rw [hN.mult hx1]; exact hx1) (hVn x hx) fun i e => ?_
          have := hV.per x hx
          rw [← e, minimalPeriod_apply_iterate hNper, hNp] at this
          omega
        have hrepy : 1 < ‖m n (ψ x) ((f (ψ x))^[j₀] (y x))‖ := by rw [m_iter (hy x hx).1]; exact (hy x hx).2.2.2
        have a2 : ∀ i < k, z i x ≠ z k x := fun i hi e => by
          have := b1 i hi
          rw [e, hz2] at this
          simp only at this
          rw [this] at hrepV; linarith
        have a3 : ∀ i < k, z i x ≠ z (k + 1) x := fun i hi e => by
          have := b1 i hi
          rw [e, hz3] at this
          simp only at this
          rw [this] at hrepy; linarith
        have a4 : z k x ≠ z (k + 1) x := fun e => by
          rw [hz2, hz3] at e; exact hcon x hx e.symm
        intro i hi j hj e
        rcases hcases i hi with h1 | rfl | rfl <;> rcases hcases j hj with h2 | rfl | rfl
        · exact a1 i h1 j h2 e
        · exact absurd e (a2 i h1)
        · exact absurd e (a3 i h1)
        · exact absurd e.symm (a2 j h2)
        · rfl
        · exact absurd e a4
        · exact absurd e.symm (a3 j h2)
        · exact absurd e.symm a4
        · rfl)
      (by
        filter_upwards [hev] with x hx i hi
        rw [hfixz x hx i hi, sub_self])
    rw [hP2, Finset.card_range] at hmain
    have : k + 2 ≤ k + 1 := by exact_mod_cast hmain
    omega
  obtain ⟨x, hx, hxe⟩ := hone
  have hψa := hψ.analyticOnNhd isOpen_ball
  have hR1 : Root ψ n (ball 0 1) fun μ => (f (ψ μ))^[j₀] (y μ) :=
    ⟨differentiableOn_iter hψ hyd j₀, fun μ hμ => iter_fix (hy μ hμ).1 _⟩
  have hR2 : Root ψ n (ball 0 1) V := ⟨hV.diff, hVn⟩
  have heq := Root.unique isOpen_ball (convex_ball (0 : ℂ) 1).isPreconnected hψ hR1 hR2 hx hxe (by
    rw [m_iter (hy x hx).1]
    intro e; have := (hy x hx).2.2.2; rw [e, norm_one] at this; exact lt_irrefl _ this)
  refine ⟨(n - 1) * j₀, fun μ hμ => ?_⟩
  have e1 := heq hμ
  rw [← e1, ← iterate_add_apply, show (n - 1) * j₀ + j₀ = n * j₀ by
      obtain ⟨p, hp⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'; rw [hp]; simp; ring, iterate_mul, iterate_fixed (hy μ hμ).1]


/-! ## 10. Lemma 5.3 without the hypothesis `AreaMap` -/

/-- **`AreaMap` for a satellite component**: Appendices B.3 and B.4 together. -/
theorem exists_areaMap_sat (hB : BasinFact) (hP : ParabolicFact) {ψ V : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} (hnm : 0 < nm) (hk : 2 ≤ k)
    (hξ : IsPrimitiveRoot ξ k) (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (hψ1 : AnalyticAt ℂ ψ 1)
    (hcyc : ∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ μ)) z = k * nm ∧ m (k * nm) (ψ μ) z = μ) (hV : Branch ψ nm (ball 0 1) V)
    (hVl : Tendsto (fun μ => m nm (ψ μ) (V μ)) (𝓝[ball 0 1] 1) (𝓝 ξ)) : ∃ E, AreaMap k (fun μ => m nm (ψ μ) (V μ)) E := by
  have hn : 0 < k * nm := by positivity
  obtain ⟨φ, h⟩ := exists_NB hB hn hψ.continuousOn hcyc
  obtain ⟨y, hyd, hy⟩ := exists_vertex hn hψ h
  obtain ⟨j, hj⟩ := vertex_eq hP hnm hk hξ hψ hψ1 h hV hVl hyd hy
  have hVf : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[nm] (V μ) = V μ := fun μ hμ => fix_of_period (hV.per μ hμ)
  have hyf : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[nm] (y μ) = y μ := fun μ hμ => by rw [hj μ hμ]; exact iter_fix (hVf μ hμ) j
  have hym : ∀ μ ∈ ball (0 : ℂ) 1, m nm (ψ μ) (y μ) = m nm (ψ μ) (V μ) := fun μ hμ => by rw [hj μ hμ]; exact m_iter (hVf μ hμ) j
  have hrep : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖m nm (ψ μ) (y μ)‖ := fun μ hμ => by
    have h1 := (hy μ hμ).2.2.2
    rw [mul_comm, m_mul (hyf μ hμ), norm_pow] at h1
    by_contra! h2
    exact absurd h1 (not_lt.2 (pow_le_one₀ (norm_nonneg _) h2))
  obtain ⟨E, hE, -⟩ := exists_areaMap hn (mul_comm nm k) hψ h hyd hyf (fun μ hμ => (hy μ hμ).2.1) (fun μ hμ => (hy μ hμ).2.2.1) hrep
  refine ⟨E, hE.diff, hE.ne, fun μ hμ w hw => ?_, fun μ hμ w hw w' hw' i hi => hE.inj μ hμ w hw w' hw' i ?_, hE.cont⟩
  · rw [hE.scale μ hμ w hw, hym μ hμ]
  · rw [hi, hym μ hμ]

/-- `SatData` without the field `area`. The labels are those of `SatData`. -/
structure SatCore (κ εF : ℝ) (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (V : ℂ → ℂ) : Prop where
  /-- [Jas26b, Theorem 2.1] for the parent, or the parent is the main cardioid. NEW -/
  parent : Chart.IsChart' κ ψp
  /-- [Jas26b, Theorem 2.1] for `H`. NEW -/
  chart : Chart.IsChart κ ψ
  nm_pos : 0 < nm
  two_le : 2 ≤ k
  prim : IsPrimitiveRoot ξ k
  /-- definition of "attached" -/
  root : ψ 1 = ψp ξ
  /-- (2.1), [Jas26b, Proposition A.9]. NEW there, classical (Guckenheimer, McGehee; [Mil00b]) -/
  der : deriv ψ 1 = -(ξ * deriv ψp ξ) / k ^ 2
  /-- `ψ` is the inverse of the multiplier of the attracting cycle of `H`. ACCEPTED (Douady-Hubbard) -/
  cyc : ∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ μ)) z = k * nm ∧ m (k * nm) (ψ μ) z = μ
  /-- [Jas26b, Lemma 4.1(b)] with `j = 2`. NEW -/
  dist : ∀ μ : ℂ, ‖μ‖ < 1 + εF → μ ≠ 0 → ∀ i j : ℕ, i < j → j ≤ 2 * (k * nm) → (f (ψ μ))^[i] 0 ≠ (f (ψ μ))^[j] 0
  /-- the vertices move holomorphically over `H`, Lemma 5.1(c). ACCEPTED (implicit function theorem) -/
  V_branch : Branch ψ nm (ball 0 1) V
  /-- at the root of `H` the vertices become the parabolic cycle, of multiplier `ξ`. ACCEPTED [Mil00b] -/
  V_lim : Tendsto (fun μ => m nm (ψ μ) (V μ)) (𝓝[ball 0 1] 1) (𝓝 ξ)
  /-- near the root the extended chart of the parent is the inverse of the multiplier of the vertices. ACCEPTED -/
  V_chart : ∀ᶠ μ in 𝓝[ball 0 1] 1, ψp (m nm (ψ μ) (V μ)) = ψ μ
  /-- at every root of unity `η ≠ 1` a component is attached to `H`; it has a chart (Theorem 2.1), (2.1) holds for it, and its
  chart is the inverse of the multiplier of its attracting cycle. NEW / ACCEPTED as for `H` -/
  sat : ∀ (r : ℕ) (η : ℂ), 2 ≤ r → IsPrimitiveRoot η r → ∃ ψ' : ℂ → ℂ, Chart.IsChart κ ψ' ∧ ψ' 1 = ψ η ∧
    deriv ψ' 1 = -(η * deriv ψ η) / r ^ 2 ∧
    ∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ' μ)) z = r * (k * nm) ∧ m (r * (k * nm)) (ψ' μ) z = μ

/-- The hypothesis `area` of `SatData` follows from its other fields and accepted facts. -/
theorem SatCore.satData (hB : BasinFact) (hP : ParabolicFact) {κ εF : ℝ} (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) {ψp ψ : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ}
    {V : ℂ → ℂ} (D : SatCore κ εF ψp ψ nm k ξ V) : ∃ E, SatData κ εF ψp ψ nm k ξ V E := by
  have h1 : (1 : ℂ) ∈ ball (0 : ℂ) (1 + κ) := by rw [mem_ball_zero_iff, norm_one]; linarith [hκ.1]
  obtain ⟨E, hE⟩ := exists_areaMap_sat hB hP D.nm_pos D.two_le D.prim (D.chart.diff.mono (ball_subset_ball (by linarith [hκ.1])))
    (D.chart.diff.analyticAt (isOpen_ball.mem_nhds h1)) D.cyc D.V_branch D.V_lim
  exact ⟨E, D.parent, D.chart, D.nm_pos, D.two_le, D.prim, D.root, D.der, D.cyc, D.dist, D.V_branch, D.V_lim, D.V_chart, hE, D.sat⟩

/-- **[Jas26b, Lemma 5.3]**, with the map `E` of Appendix B.3 constructed. The statement is that of `Vertex.lemma_5_3`. -/
theorem lemma_5_3 (hS : Near.Schottky) (hB : BasinFact) (hP : ParabolicFact) {κ εF : ℝ} (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (hεF : 0 < εF)
    (hFκ : εF ≤ κ) : ∃ cV C : ℝ, 0 < cV ∧ cV < 1 / 2 ∧ 1 ≤ C ∧ ∀ (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (V : ℂ → ℂ),
      SatCore κ εF ψp ψ nm k ξ V → ∃ G Z : ℂ → ℂ,
        -- (a)
        (Branch ψ nm (ball 0 (1 + cV)) G ∧ EqOn G V (ball 0 1) ∧
          (∀ μ ∈ ball (0 : ℂ) (1 + cV), m nm (ψ μ) (G μ) ≠ 0 ∧ m nm (ψ μ) (G μ) ≠ 1) ∧
          DifferentiableOn ℂ Z (ball 0 (1 + cV)) ∧
          (∀ μ ∈ ball (0 : ℂ) (1 + cV), m nm (ψ μ) (G μ) = ξ * exp (Z μ / k ^ 2)) ∧
          (∀ μ ∈ ball (0 : ℂ) (1 + cV), ‖Z μ‖ ≤ C) ∧ Z 1 = 0 ∧ deriv Z 1 = -1 ∧
          ∀ μ : ℂ, ‖μ‖ ≤ 1 → cV * (1 - μ.re) ≤ (Z μ).re) ∧
        -- (b)
        (∀ μ : ℂ, ‖μ - 1‖ < cV → ‖Z μ - (1 - μ)‖ ≤ C * ‖1 - μ‖ ^ 2) ∧
        -- (c)
        (‖(m nm (ψ 0) (G 0))⁻¹ - starRingEnd ℂ ξ‖ ≤ C / k ^ 2 ∧
          1 / (C * k) ≤ 1 - (‖m nm (ψ 0) (G 0)‖ ^ k)⁻¹ ∧ 1 - (‖m nm (ψ 0) (G 0)‖ ^ k)⁻¹ ≤ C / k) := by
  obtain ⟨cV, C, h1, h2, h3, H⟩ := Vertex.lemma_5_3 hS hB hκ hεF hFκ
  refine ⟨cV, C, h1, h2, h3, fun ψp ψ nm k ξ V D => ?_⟩
  obtain ⟨E, hE⟩ := D.satData hB hP hκ
  exact H ψp ψ nm k ξ V E hE

/-- `Vertex.attached_fields` without the hypothesis `area`. -/
theorem attached_fields (hS : Near.Schottky) (hB : BasinFact) (hP : ParabolicFact) {κ εF : ℝ} (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (hεF : 0 < εF)
    (hFκ : εF ≤ κ) : ∃ C₁ : ℝ, 1 ≤ C₁ ∧ ∀ (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (V : ℂ → ℂ),
      SatCore κ εF ψp ψ nm k ξ V → ∃ Z : ℂ → ℂ, DifferentiableOn ℂ Z (ball 0 (1 + 1 / C₁)) ∧ Z 1 = 0 ∧
        (∀ μ : ℂ, ‖μ - 1‖ < 1 / C₁ → ‖Z μ - (1 - μ)‖ ≤ C₁ * ‖1 - μ‖ ^ 2) ∧
        (∀ μ : ℂ, ‖μ‖ < 1 + 1 / C₁ → ‖Z μ‖ ≤ C₁) ∧
        ∀ mm : ℂ → ℂ, AnalyticAt ℂ mm (ψ 1) → (∀ᶠ μ in 𝓝[ball 0 1] 1, mm (ψ μ) = m nm (ψ μ) (V μ)) →
          ∀ᶠ μ in 𝓝 (1 : ℂ), mm (ψ μ) = ξ * exp (Z μ / k ^ 2) := by
  obtain ⟨C₁, h1, H⟩ := Vertex.attached_fields hS hB hκ hεF hFκ
  refine ⟨C₁, h1, fun ψp ψ nm k ξ V D => ?_⟩
  obtain ⟨E, hE⟩ := D.satData hB hP hκ
  exact H ψp ψ nm k ξ V E hE

end MLC.AMap
