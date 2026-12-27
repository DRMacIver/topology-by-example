/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import MLC.AreaMap.Motion

@[expose] public section

/-! # AreaMap, Order

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 14. Lemma 5.2(b): the cyclic order of the arms -/

/-- **`ν = k log(μ₋/ξ)`** for the branch of the logarithm that vanishes at the root, at every parameter of `H`: here only `exp(ν/k) = μ₋/ξ`. The
argument is that of `Vertex.area_bound`. -/
lemma nu_eq {k : ℕ} (hk : 0 < k) {mm : ℂ → ℂ} {ξ : ℂ} (hξ : ξ ^ k = 1) (hm : DifferentiableOn ℂ mm (ball 0 1))
    (hmm : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖mm μ‖) (hl : Tendsto mm (𝓝[ball 0 1] 1) (𝓝 ξ)) {ν : ℂ → ℂ} (hνc : ContinuousOn ν (ball 0 1))
    (hν : ∀ μ ∈ ball (0 : ℂ) 1, exp (ν μ) = mm μ ^ k ∧ ‖ν μ‖ ^ 2 ≤ 2 * Real.log ‖mm μ‖ * lb μ) :
    ∀ μ ∈ ball (0 : ℂ) 1, mm μ = ξ * exp (ν μ / k) := by
  have hkc : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  have hξn : ‖ξ‖ = 1 := norm_eq_one_of_pow_eq_one hξ hk.ne'
  have hξ0 : ξ ≠ 0 := norm_pos_iff.1 (by rw [hξn]; exact one_pos)
  have hm0 : ∀ μ ∈ ball (0 : ℂ) 1, mm μ ≠ 0 := fun μ hμ => norm_pos_iff.1 (one_pos.trans (hmm μ hμ))
  -- the radius
  have hev : ∀ᶠ x : ℝ in 𝓝[<] 1, x ∈ Ico (0 : ℝ) 1 := Ico_mem_nhdsLT zero_lt_one
  have hb : ∀ x ∈ Ico (0 : ℝ) 1, (x : ℂ) ∈ ball (0 : ℂ) 1 := fun x hx => by
    rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg hx.1]; exact hx.2
  have hrad : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[<] 1) (𝓝[ball 0 1] 1) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, hev.mono hb⟩
    have := (Complex.continuous_ofReal.tendsto (1 : ℝ)).mono_left (nhdsWithin_le_nhds (s := Iio 1))
    simpa using this
  have hmr : Tendsto (fun x : ℝ => mm x) (𝓝[<] 1) (𝓝 ξ) := hl.comp hrad
  have hνr : Tendsto (fun x : ℝ => ν x) (𝓝[<] 1) (𝓝 0) := by
    have h1 : Tendsto (fun x : ℝ => Real.log ‖mm x‖) (𝓝[<] 1) (𝓝 0) := by
      have := (hmr.norm).log (by rw [hξn]; exact one_ne_zero)
      rwa [hξn, Real.log_one] at this
    have h2 : Tendsto (fun x : ℝ => 2 * Real.log ‖mm x‖ * (1 - x)) (𝓝[<] 1) (𝓝 0) := by
      have h3 : Tendsto (fun x : ℝ => 1 - x) (𝓝[<] 1) (𝓝 (1 - 1)) := (tendsto_const_nhds.sub tendsto_id).mono_left nhdsWithin_le_nhds
      have := (h1.const_mul 2).mul h3
      simpa using this
    have h4 : Tendsto (fun x : ℝ => ‖ν x‖ ^ 2) (𝓝[<] 1) (𝓝 0) := by
      refine squeeze_zero' (Eventually.of_forall fun x => by positivity) ?_ h2
      filter_upwards [hev] with x hx
      refine (hν x (hb x hx)).2.trans ?_
      have h5 : 0 ≤ Real.log ‖mm x‖ := (Real.log_pos (hmm x (hb x hx))).le
      have h6 := lb_real hx.1 hx.2
      gcongr
    have h7 := (Real.continuous_sqrt.tendsto 0).comp h4
    rw [Real.sqrt_zero] at h7
    refine tendsto_zero_iff_norm_tendsto_zero.2 (h7.congr fun x => ?_)
    simp [Real.sqrt_sq (norm_nonneg _)]
  -- `u = μ₋ exp(-ν/k)` is a continuous function with values in the `k`-th roots of unity
  set u : ℂ → ℂ := fun μ => mm μ * exp (-(ν μ / k))
  have huc : ContinuousOn u (ball 0 1) := hm.continuousOn.mul (hνc.div_const _).neg.cexp
  have huk : ∀ μ ∈ ball (0 : ℂ) 1, u μ ^ k = 1 := fun μ hμ => by
    simp only [u]
    rw [mul_pow, ← exp_natCast_mul, show (k : ℂ) * -(ν μ / k) = -ν μ by field_simp, exp_neg, (hν μ hμ).1,
      mul_inv_cancel₀ (pow_ne_zero _ (hm0 μ hμ))]
  have hur : Tendsto (fun x : ℝ => u x) (𝓝[<] 1) (𝓝 ξ) := by
    have := hmr.mul ((hνr.div_const (k : ℂ)).neg.cexp)
    simpa using this
  have hfin : ({z : ℂ | z ^ k = 1}).Finite := by
    have := (Polynomial.nthRootsFinset k (1 : ℂ)).finite_toSet
    refine this.subset fun z hz => ?_
    rw [Finset.mem_coe, Polynomial.mem_nthRootsFinset hk]; exact hz
  have hconst : ∀ x ∈ ball (0 : ℂ) 1, ∀ y ∈ ball (0 : ℂ) 1, u x = u y := fun x hx y hy =>
    hfin.countable.isTotallyDisconnected (u '' ball 0 1) (by rintro _ ⟨z, hz, rfl⟩; exact huk z hz)
      ((convex_ball (0 : ℂ) 1).isPreconnected.image u huc) ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  intro μ hμ
  have h1 : u μ = ξ := by
    refine tendsto_nhds_unique ?_ hur
    exact tendsto_const_nhds.congr' (hev.mono fun x hx => hconst μ hμ x (hb x hx))
  have h2 : mm μ * exp (-(ν μ / k)) = ξ := h1
  rw [← h2, mul_assoc, ← exp_add, neg_add_cancel, exp_zero, mul_one]

/-- the arm of the basin with the coordinate `φ⁻¹`: `{b ∈ [0, 1)}` -/
def arm (φ : ℂ → ℂ) : Set ℂ := (fun t : ℝ => φ t) '' Ico 0 1

lemma ofReal_mem {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) : (t : ℂ) ∈ ball (0 : ℂ) 1 := by
  rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg ht.1]; exact ht.2

/-- Near its landing point the arm consists of points with `b` near `1`. -/
lemma arm_germ {φ : ℂ → ℂ} {y : ℂ} (hd : DifferentiableOn ℂ φ (ball 0 1)) (hy : y ∉ φ '' ball 0 1) {T : ℝ} (hT : T < 1) :
    ∀ᶠ u in 𝓝 y, ∀ t ∈ Ico (0 : ℝ) 1, u = φ t → T < t := by
  have h1 : IsCompact ((fun t : ℝ => φ t) '' Icc 0 T) := by
    refine isCompact_Icc.image_of_continuousOn fun t ht => ?_
    have h2 : (t : ℂ) ∈ ball (0 : ℂ) 1 := ofReal_mem ⟨ht.1, ht.2.trans_lt hT⟩
    exact (ContinuousAt.comp (g := φ) (f := fun t : ℝ => (t : ℂ)) (hd.differentiableAt (isOpen_ball.mem_nhds h2)).continuousAt
      continuous_ofReal.continuousAt).continuousWithinAt
  have h2 : y ∉ (fun t : ℝ => φ t) '' Icc 0 T := by
    rintro ⟨t, ht, rfl⟩
    exact hy ⟨t, ofReal_mem ⟨ht.1, ht.2.trans_lt hT⟩, rfl⟩
  filter_upwards [h1.isClosed.isOpen_compl.mem_nhds h2] with u hu t ht e
  by_contra! h3
  exact hu ⟨t, ⟨ht.1, h3⟩, e.symm⟩

lemma Bl_center (b : ℂ) : Bl 0 b = b ^ 2 := by rw [Bl]; simp; ring

lemma bet_center : bet 0 = 2 := by simp [bet]; norm_num

/-- the coordinate `Φ(u) = e^{iu}` at the center -/
lemma PhiG_center : PhiG 0 1 fun u => exp (I * u) := by
  have hd : ∀ u, HasDerivAt (fun u : ℂ => exp (I * u)) (exp (I * u) * I) u := fun u => by
    simpa using ((hasDerivAt_id' u).const_mul I).cexp
  refine ⟨one_pos, fun u _ => (hd u).differentiableAt.differentiableWithinAt, fun u hu v hv e => ?_, by simp, by simpa using hd 0, fun u _ hu => ?_,
    fun u _ _ => ?_⟩
  · obtain ⟨q, hq⟩ := exp_eq_exp_iff_exists_int.1 e
    have h1 : u - v = q * (2 * π) := mul_left_cancel₀ I_ne_zero (by linear_combination hq)
    have h2 : ‖u - v‖ < 2 := by
      rw [mem_ball_zero_iff] at hu hv
      exact (norm_sub_le _ _).trans_lt (by linarith)
    have h3 : ‖u - v‖ = |(q : ℝ)| * (2 * π) := by
      rw [h1, norm_mul, norm_mul, Complex.norm_ofNat, Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le, Complex.norm_intCast]
    have h4 : q = 0 := by
      by_contra h5
      have h6 : (1 : ℝ) ≤ |(q : ℝ)| := by exact_mod_cast Int.one_le_abs h5
      nlinarith [Real.pi_gt_three]
    rw [h4] at h1
    simpa [sub_eq_zero] using h1
  · rw [mem_ball_zero_iff, Complex.norm_exp, Real.exp_lt_one_iff]
    simpa using hu
  · rw [Bl_center, bet_center, ← exp_natCast_mul]; congr 1; push_cast; ring

open MLC.Lin MLC.Bound in
/-- **The rotation number of the arms** at a repelling point `y` of period `n₋` at a center, in abstract form. `A j`, `j` modulo `k`, are the arms at `y`,
`f^{n₋}` takes `A j` to `A (j+1)`, and `ν` is the increment of a branch of `log E`. -/
theorem arms_ccw {c y : ℂ} {nm k : ℕ} (hk : 0 < k) {Φ₀ : ℂ → ℂ} (h0 : CB c (k * nm) 0 Φ₀) (hy : (f c)^[nm] y = y)
    (hrep : 1 < ‖m nm c y‖) (hland : Tendsto (fun t : ℝ => Φ₀ t) (𝓝[<] 1) (𝓝 y)) (hyn : y ∉ Φ₀ '' ball 0 1) {A : ℤ → Set ℂ} (hA0 : A 0 = arm Φ₀)
    (hAd : ∀ i j, ¬ (k : ℤ) ∣ i - j → Disjoint (A i) (A j)) (hAp : ∀ j, ∀ᶠ u in 𝓝 y, (u ∈ A j ↔ (f c)^[nm] u ∈ A (j + 1)))
    {E : ℂ → ℂ} (hE : ELink c Φ₀ nm 0 y (m nm c y) (m nm c y ^ k) E) {l : ℂ → ℂ} {ν : ℂ} (hld : DifferentiableOn ℂ l Cyl.strip)
    (hle : ∀ s ∈ Cyl.strip, exp (l s) = E (exp s)) (hlν : ∀ s ∈ Cyl.strip, l (s + lb 0) = l s + ν) (hν : exp ν = m nm c y ^ k) :
    ∃ a' u : ℤ, IsCoprime a' (k : ℤ) ∧ IsCoprime u (k : ℤ) ∧ (k : ℤ) ∣ u * a' - 1 ∧
      RaysCcw (f c) nm k y (m nm c y) (fun j => A (u * j)) ∧ exp (ν / k) = m nm c y * exp (-(2 * π * I * (a' / k))) := by
  obtain ⟨ρ, ρ', Φ, χ, hΦ, hρ', x1, x2, x3, x4, x5⟩ := hE
  set lam := m nm c y
  have hkc : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  have hl0 : lam ≠ 0 := norm_pos_iff.1 (one_pos.trans hrep)
  have hκ1 : 1 < ‖lam ^ k‖ := by rw [norm_pow]; exact one_lt_pow₀ hrep hk.ne'
  have hκ : ‖(lam ^ k)⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hκ1
  set X : ℂ → ℂ := fun v => y + χ v
  have hX : IsKoenigs (f c) nm y lam X := by
    refine ⟨analyticAt_const.add (x1.analyticAt (ball_mem_nhds _ hρ')), by simp [X, x2], x3.const_add y, ?_⟩
    have h1 : Tendsto (fun v : ℂ => lam * v) (𝓝 0) (𝓝 0) := by simpa using (continuous_const_mul lam).tendsto 0
    filter_upwards [ball_mem_nhds _ hρ', h1.eventually (ball_mem_nhds _ hρ')] with v hv hv' using x4 v hv hv'
  obtain ⟨h1, h2, h3, h4⟩ := id hX
  -- the curves in the linearizing plane
  have d1 : ∀ i j, ¬ (k : ℤ) ∣ i - j → Disjoint (linRay X (lam ^ k) (A i)) (linRay X (lam ^ k) (A j)) := fun i j hij => by
    rw [Set.disjoint_left]
    intro v h5 h6
    obtain ⟨q, h7, h8⟩ := (Filter.Eventually.and h5 h6).exists
    exact Set.disjoint_left.1 (hAd i j hij) h7 h8
  have d2 : ∀ j v, v ∈ linRay X (lam ^ k) (A j) ↔ lam * v ∈ linRay X (lam ^ k) (A (j + 1)) := fun j v => by
    have t0 : Tendsto (fun q : ℕ => ((lam ^ k)⁻¹) ^ q * v) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hκ).mul_const v
    refine eventually_congr ?_
    filter_upwards [t0.eventually h4, ((h1.tendsto h2).comp t0).eventually (hAp j)] with q a1 a2
    simp only [Function.comp] at a2
    rw [a2, a1]; congr! 2; ring
  -- the arm as a parametrized arc
  set τ : ℝ → ℝ := fun t => Real.exp (-(2 : ℝ) ^ (-t))
  have hτ : ∀ t, τ t ∈ Ico (0 : ℝ) 1 := fun t => ⟨(Real.exp_pos _).le, by
    simp only [τ]; rw [Real.exp_lt_one_iff]; have := Real.rpow_pos_of_pos two_pos (-t); linarith⟩
  have hτc : Continuous τ := by
    have : Continuous fun t : ℝ => (2 : ℝ) ^ (-t) := Real.continuous_const_rpow (by norm_num) |>.comp continuous_neg
    exact Real.continuous_exp.comp this.neg
  have hτi : Injective τ := fun a b e => by
    have e1 := neg_injective (Real.exp_injective e)
    have e2 := (Real.rpow_right_inj two_pos (by norm_num)).1 e1
    linarith
  have hτs : ∀ t, τ (t + 1) ^ 2 = τ t := fun t => by
    simp only [τ]
    rw [← Real.exp_natCast_mul]; congr 1
    rw [neg_add, Real.rpow_add two_pos, Real.rpow_neg_one]; push_cast; ring
  have hτl : Tendsto τ atTop (𝓝[<] 1) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, Eventually.of_forall fun t => (hτ t).2⟩
    have h5 : Tendsto (fun t : ℝ => (2 : ℝ) ^ (-t)) atTop (𝓝 0) := by
      have := (tendsto_rpow_atTop_of_base_gt_one 2 one_lt_two).inv_tendsto_atTop
      refine this.congr fun t => ?_
      simp [Real.rpow_neg]
    have := (Real.continuous_exp.tendsto (-0)).comp h5.neg
    rw [neg_zero, Real.exp_zero] at this
    exact this
  have hτsurj : ∀ T r : ℝ, τ T < r → r < 1 → ∃ t ≥ T, τ t = r := fun T r hr hr1 => by
    have h5 := (hτl.mono_right nhdsWithin_le_nhds).eventually (lt_mem_nhds hr1)
    obtain ⟨T', h6, h7⟩ := (h5.and (eventually_ge_atTop T)).exists
    obtain ⟨t, ht, hte⟩ := intermediate_value_Icc h7 hτc.continuousOn ⟨hr.le, h6.le⟩
    exact ⟨t, ht.1, hte⟩
  obtain ⟨ψ, p1, p2, -, p4, p5⟩ := exists_local_inverse h1 h2 h3 one_ne_zero
  have tψ := p1.tendsto p2
  have hLin : LinCoord (f c) nm y lam ψ X := by
    refine ⟨p1, p2, h1, h2, p5, ?_⟩
    have tl : Tendsto (fun u => lam * ψ u) (𝓝 y) (𝓝 0) := by simpa using tψ.const_mul lam
    filter_upwards [p5, tψ.eventually h4, tl.eventually p4] with u a1 a2 a3
    rw [a1] at a2
    rw [a2, a3]
  have hmem : ∀ t, (τ t : ℂ) ∈ ball (0 : ℂ) 1 := fun t => ofReal_mem (hτ t)
  obtain ⟨s, νp, l3, l4, l5, l6⟩ := exists_per (G := (f c)^[nm * k]) hκ1 p1 h2 p5 p4 (h1.tendsto h2)
    (hLin.iterate (by unfold f; fun_prop) hy k) (ρ := fun t => Φ₀ (τ t)) (R := A 0)
    (fun t _ => (ContinuousAt.comp (g := Φ₀) (f := fun t : ℝ => (τ t : ℂ)) (h0.da (hmem t)).continuousAt
      (continuous_ofReal.comp hτc).continuousAt).continuousWithinAt)
    (fun a _ b _ e => hτi (ofReal_injective (h0.inj (hmem a) (hmem b) e)))
    (fun t _ e => hyn (e ▸ ⟨_, hmem t, rfl⟩))
    (fun t _ => by
      rw [mul_comm nm k, h0.eqn _ (hmem _), Bl_center, ← hτs t]; push_cast; rfl)
    (hland.comp hτl) (fun t _ => by rw [hA0]; exact ⟨τ t, hτ t, rfl⟩)
    (fun T => by
      filter_upwards [arm_germ h0.diff hyn (hτ T).2] with u hu hu'
      rw [hA0] at hu'
      obtain ⟨r, hr, rfl⟩ := hu'
      obtain ⟨t, ht, hte⟩ := hτsurj T r (hu r hr rfl) hr.2
      exact ⟨t, ht, by simp only; rw [hte]⟩)
  obtain ⟨a', u, q, c1, c2, c3, c4, c5⟩ := exists_ccw hk (a := 1) isCoprime_one_left (S := fun j => linRay X (lam ^ k) (A j)) d1 hl0 d2 l3 l4 l5 l6
  refine ⟨a', u, c1, c2, c3, ⟨X, hX, c4⟩, ?_⟩
  -- the image of the imaginary half-line under `E` lies on the curve
  have hon : ∀ r : ℝ, 0 < r → E (r * I) ∈ range fun t => exp (s t) := fun r hr => by
    rw [← l5]
    have hw : 0 < ((r : ℂ) * I).im := by rw [im_ofReal_mul, I_im, mul_one]; exact hr
    have h7 := (sc_tendsto (μ := 0) (by simp) ((r : ℂ) * I)).eventually (hΦ.unique (by simp) PhiG_center)
    refine ((x5 _ hw).and h7).mono fun j ⟨⟨a1, a2, a3⟩, a4⟩ => ?_
    have a5 : X (((lam ^ k)⁻¹) ^ j * E (r * I)) = Φ₀ (exp (I * sc 0 j (r * I))) := by rw [← a4]; exact a3
    have a6 : I * sc 0 j ((r : ℂ) * I) = ((-((bet 0)⁻¹ ^ j * r) : ℝ) : ℂ) := by
      simp only [sc]; push_cast; linear_combination (((bet 0 : ℂ))⁻¹ ^ j * r) * I_mul_I
    rw [a5, a6, ← ofReal_exp, hA0]
    refine ⟨_, ⟨(Real.exp_pos _).le, ?_⟩, rfl⟩
    have : 0 < (bet 0)⁻¹ ^ j * r := by rw [bet_center]; positivity
    rw [Real.exp_lt_one_iff]; linarith
  have hs0 : ∀ x : ℝ, (((π / 2 : ℝ) : ℂ) * I + x) ∈ Cyl.strip := fun x => by
    have := Real.pi_pos; constructor <;> simp <;> linarith
  set L : ℝ → ℂ := fun x => l (((π / 2 : ℝ) : ℂ) * I + x)
  have hLc : Continuous L := by
    rw [continuous_iff_continuousAt]
    intro x
    exact ContinuousAt.comp (g := l) (f := fun x : ℝ => ((π / 2 : ℝ) : ℂ) * I + x) (hld.continuousOn.continuousAt (Cyl.isOpen_strip.mem_nhds (hs0 x)))
      (by fun_prop)
  have hLe : ∀ x : ℝ, exp (L x) ∈ range fun t => exp (s t) := fun x => by
    simp only [L]
    rw [hle _ (hs0 x), exp_add, show ((π / 2 : ℝ) : ℂ) * I = (π : ℂ) / 2 * I by push_cast; ring, exp_pi_div_two_mul_I, mul_comm, ← ofReal_exp]
    exact hon _ (Real.exp_pos x)
  have hLper : ∀ j : ℕ, L (j * lb 0) = L 0 + j * ν := fun j => by
    induction j with
    | zero => simp
    | succ j ih =>
      have := hlν _ (hs0 (j * lb 0))
      have e : L ((j + 1 : ℕ) * lb 0) = l (((π / 2 : ℝ) : ℂ) * I + ((j * lb 0 : ℝ) : ℂ) + lb 0) := by
        simp only [L]; congr 1; push_cast; ring
      rw [e, this]
      have ih' : l (((π / 2 : ℝ) : ℂ) * I + ((j * lb 0 : ℝ) : ℂ)) = L 0 + j * ν := ih
      rw [ih']; push_cast; ring
  obtain ⟨t₀, ht₀⟩ := hLe 0
  obtain ⟨g, hg⟩ := exp_eq_exp_iff_exists_int.1 ht₀.symm
  set s' : ℝ → ℂ := fun t => s t + g * (2 * π * I)
  have hs' : Per s' νp := l3.translate _
  have hse : ∀ t, exp (s' t) = exp (s t) := fun t => exp_periodic.int_mul g (s t)
  have hcomp := hs'.component (by simp only [hse]; exact l4) t₀
  simp only [hse] at hcomp
  have hLr : ∀ x, L x ∈ range s' := fun x => by
    rw [← hcomp]
    have h7 : s' t₀ = L 0 := hg.symm
    rw [h7]
    refine (isPreconnected_range hLc).subset_connectedComponentIn ⟨0, rfl⟩ ?_ ⟨x, rfl⟩
    rintro _ ⟨x, rfl⟩; exact hLe x
  -- the periods agree
  have hht : ht νp ν = 0 := by
    obtain ⟨t1, ht1⟩ := hs'.exists_max
    obtain ⟨t2, ht2⟩ := hs'.exists_min
    have h7 : ∀ j : ℕ, ht νp (s' t2) ≤ ht νp (L 0) + j * ht νp ν ∧ ht νp (L 0) + j * ht νp ν ≤ ht νp (s' t1) := fun j => by
      obtain ⟨t, ht'⟩ := hLr (j * lb 0)
      rw [hLper] at ht'
      have h8 : ht νp (s' t) = ht νp (L 0) + j * ht νp ν := by
        rw [ht', ht_add, show ((j : ℕ) : ℂ) * ν = ((j : ℝ) : ℂ) * ν by push_cast; rfl, ht_real_mul]
      rw [← h8]; exact ⟨ht2 t, ht1 t⟩
    by_contra hne
    obtain ⟨j, hj⟩ := exists_nat_gt ((ht νp (s' t1) - ht νp (s' t2)) / |ht νp ν|)
    have h8 : 0 < |ht νp ν| := abs_pos.2 hne
    rw [div_lt_iff₀ h8] at hj
    have h9 := h7 j
    have h10 := h7 0
    simp only [Nat.cast_zero, zero_mul, add_zero] at h10
    rcases abs_cases (ht νp ν) with ⟨e, -⟩ | ⟨e, -⟩ <;> rw [e] at hj <;> nlinarith
  have hνν : ν = νp := by
    obtain ⟨g', hg'⟩ := exp_eq_exp_iff_exists_int.1 (hν.trans l6.symm)
    have h7 := hht
    rw [hg', ht_add, ht_self l3.pos, zero_add, show (g' : ℂ) * (2 * π * I) = ((g' * (2 * π) : ℝ) : ℂ) * I by push_cast; ring, ht_mul_I] at h7
    have h8 : (g' : ℝ) = 0 := (mul_eq_zero.1 h7).resolve_right (by have := Real.pi_pos; positivity)
    have h9 : g' = 0 := by exact_mod_cast h8
    rw [hg', h9]; simp
  rw [hνν, c5]
  have e : ((k : ℂ) * (log lam + 2 * π * I * q) - 2 * π * I * a') / k = log lam + q * (2 * π * I) + -(2 * π * I * (a' / k)) := by
    field_simp; ring
  rw [e, exp_add, exp_periodic.int_mul q (log lam), exp_log hl0]

/-- A map that carries the arm of `φ` to that of `φ'` by `b ↦ b^e` does so near the landing point, if it is injective there. -/
lemma arm_iff {φ φ' G : ℂ → ℂ} {y y' : ℂ} {e : ℕ} (he : 0 < e) (hG : ∀ b ∈ ball (0 : ℂ) 1, G (φ b) = φ' (b ^ e))
    (hl : Tendsto (fun t : ℝ => φ t) (𝓝[<] 1) (𝓝 y)) (hd : DifferentiableOn ℂ φ' (ball 0 1)) (hy' : y' ∉ φ' '' ball 0 1)
    (hGc : ContinuousAt G y) (hGy : G y = y') {U : Set ℂ} (hU : U ∈ 𝓝 y) (hinj : InjOn G U) :
    ∀ᶠ u in 𝓝 y, (u ∈ arm φ ↔ G u ∈ arm φ') := by
  have hpow : ∀ t ∈ Ico (0 : ℝ) 1, t ^ e ∈ Ico (0 : ℝ) 1 := fun t ht => ⟨pow_nonneg ht.1 _, pow_lt_one₀ ht.1 ht.2 he.ne'⟩
  obtain ⟨T, hT, hTU⟩ := mem_nhdsLT_iff_exists_Ioo_subset.1 (hl hU)
  have hT' : max T 0 < 1 := max_lt hT one_pos
  have hT0 : (max T 0) ^ e < 1 := pow_lt_one₀ (le_max_right _ _) hT' he.ne'
  have h1 : Tendsto G (𝓝 y) (𝓝 y') := by rw [← hGy]; exact hGc
  filter_upwards [hU, h1.eventually (arm_germ hd hy' hT0)] with u hu hu'
  constructor
  · rintro ⟨t, ht, rfl⟩
    refine ⟨t ^ e, hpow t ht, ?_⟩
    simp only
    rw [hG _ (ofReal_mem ht)]; push_cast; rfl
  · rintro ⟨t, ht, hte⟩
    have h2 := hu' t ht hte.symm
    set r : ℝ := t ^ ((e : ℝ)⁻¹)
    have hr : r ^ e = t := Real.rpow_inv_natCast_pow ht.1 he.ne'
    have hr0 : 0 ≤ r := Real.rpow_nonneg ht.1 _
    have hr1 : r < 1 := by
      by_contra! h; exact absurd (one_le_pow₀ h (n := e)) (not_le.2 (by rw [hr]; exact ht.2))
    have hrT : max T 0 < r := by
      by_contra! h; exact absurd (pow_le_pow_left₀ hr0 h e) (not_le.2 (by rw [hr]; exact h2))
    have h3 : φ r ∈ U := hTU ⟨(le_max_left _ _).trans_lt hrT, hr1⟩
    refine ⟨r, ⟨hr0, hr1⟩, hinj h3 hu ?_⟩
    rw [hG _ (ofReal_mem ⟨hr0, hr1⟩), ← hte, ← hr]; push_cast; rfl

/-- `b ↦ b^e` maps the arm onto the arm. -/
lemma arm_bij {φ φ' G : ℂ → ℂ} {e : ℕ} (he : 0 < e) (hG : ∀ b ∈ ball (0 : ℂ) 1, G (φ b) = φ' (b ^ e)) (hi : InjOn φ' (ball 0 1)) :
    BijOn G (arm φ) (arm φ') := by
  refine ⟨?_, ?_, ?_⟩
  · rintro _ ⟨t, ht, rfl⟩
    refine ⟨t ^ e, ⟨pow_nonneg ht.1 _, pow_lt_one₀ ht.1 ht.2 he.ne'⟩, ?_⟩
    simp only
    rw [hG _ (ofReal_mem ht)]; push_cast; rfl
  · rintro _ ⟨t, ht, rfl⟩ _ ⟨t', ht', rfl⟩ h
    simp only at h
    rw [hG _ (ofReal_mem ht), hG _ (ofReal_mem ht')] at h
    have h1 : ∀ t ∈ Ico (0 : ℝ) 1, (t : ℂ) ^ e ∈ ball (0 : ℂ) 1 := fun t ht => by
      rw [← ofReal_pow]; exact ofReal_mem ⟨pow_nonneg ht.1 _, pow_lt_one₀ ht.1 ht.2 he.ne'⟩
    have h2 := hi (h1 t ht) (h1 t' ht') h
    have h3 : t ^ e = t' ^ e := by exact_mod_cast h2
    simp only [(pow_left_inj₀ ht.1 ht'.1 he.ne').1 h3]
  · rintro _ ⟨t, ht, rfl⟩
    set r : ℝ := t ^ ((e : ℝ)⁻¹)
    have hr : r ^ e = t := Real.rpow_inv_natCast_pow ht.1 he.ne'
    have hr0 : 0 ≤ r := Real.rpow_nonneg ht.1 _
    have hr1 : r < 1 := by
      by_contra! h; exact absurd (one_le_pow₀ h (n := e)) (not_le.2 (by rw [hr]; exact ht.2))
    refine ⟨φ r, ⟨r, ⟨hr0, hr1⟩, rfl⟩, ?_⟩
    rw [hG _ (ofReal_mem ⟨hr0, hr1⟩), ← hr]; push_cast; rfl

/-- At the center `f^t` takes `D_i` to `D_{i+t}` by `b ↦ b` or `b ↦ b²`. -/
lemma Coords.pow {c : ℂ} {n : ℕ} {Φ : ℕ → ℂ → ℂ} (h : Coords c n 0 Φ) {i t : ℕ} (hi : i < n) (ht : t ≤ n) :
    ∃ e, 0 < e ∧ e ≤ 2 ∧ ∀ b ∈ ball (0 : ℂ) 1, (f c)^[t] (Φ i b) = Φ ((i + t) % n) (b ^ e) := by
  have h0 : ‖(0 : ℂ)‖ < 1 := by simp
  rcases Nat.eq_zero_or_pos t with rfl | ht0
  · exact ⟨1, one_pos, one_le_two, fun b _ => by rw [add_zero, Nat.mod_eq_of_lt hi, pow_one]; rfl⟩
  rcases Nat.eq_zero_or_pos i with rfl | hi0
  · exact ⟨2, two_pos, le_rfl, fun b hb => by rw [h.iter0 h0 ht0 ht hb, Bl_center, zero_add]⟩
  rcases le_or_gt (i + t) n with h1 | h1
  · exact ⟨1, one_pos, one_le_two, fun b hb => by rw [h.iter_up hi0 h1 hi hb, pow_one]⟩
  · refine ⟨2, two_pos, le_rfl, fun b hb => ?_⟩
    have e : (f c)^[t] (Φ i b) = (f c)^[i + t - n] ((f c)^[n - i] (Φ i b)) := by rw [← iterate_add_apply]; congr 2; omega
    rw [e, h.iter_up hi0 (by omega) hi hb, show i + (n - i) = n by omega, Nat.mod_self, h.iter0 h0 (by omega) (by omega) hb, Bl_center]
    congr 1
    conv_rhs => rw [show i + t = (i + t - n) + n by omega, Nat.add_mod_right]

open MLC.Lin MLC.Bound in
/-- Rotation and scaling of the plane preserve the cyclic order around `0`. -/
lemma ccw_scale {p : ℕ} {S S' : ℤ → Set ℂ} (h : CcwOrder p S) {g : ℂ} (hg : g ≠ 0) (hS : ∀ j v, v ∈ S j ↔ g * v ∈ S' j) : CcwOrder p S' := by
  obtain ⟨β, b1, b2, b3, b4⟩ := h
  set τ := log g
  have hτ : ∀ x, exp (x + τ) = g * exp x := fun x => by rw [exp_add, exp_log hg, mul_comm]
  have hmem : ∀ j x, x ∈ exp ⁻¹' S j ↔ x + τ ∈ exp ⁻¹' S' j := fun j x => by
    rw [mem_preimage, mem_preimage, hτ]; exact hS j _
  refine ⟨fun j => (fun x => x + τ) '' β j, fun j => ?_, fun j x hx => ?_, fun j => ?_, fun i j => ?_⟩
  · obtain ⟨x, hx, hβ⟩ := b1 j
    refine ⟨x + τ, (hmem j x).1 hx, ?_⟩
    simp only
    rw [hβ]; exact component_translate (hmem j) hx
  · obtain ⟨n, hn⟩ := b2 j (x - τ) ((hmem j _).2 (by rw [sub_add_cancel]; exact hx))
    exact ⟨n, x - τ, hn, sub_add_cancel _ _⟩
  · simp only
    rw [b3, image_add_add, image_add_add, add_comm]
  · rw [below_translate_iff]; exact b4 i j

open MLC.Lin MLC.Bound in
/-- The cyclic order of curves at a fixed point is preserved by local conformal conjugacies. -/
lemma ccw_push {F G : ℂ → ℂ} {q p : ℕ} {y lam g : ℂ} {R R' : ℤ → Set ℂ} (h : RaysCcw F q p y lam R) (hκ : 1 < ‖lam ^ p‖)
    (hG : AnalyticAt ℂ G y) (hg : HasDerivAt G g y) (hg0 : g ≠ 0) (hc : ∀ z, F^[q] (G z) = G (F^[q] z))
    (hR : ∀ j, ∀ᶠ u in 𝓝 y, (u ∈ R j ↔ G u ∈ R' j)) : RaysCcw F q p (G y) lam R' := by
  obtain ⟨X, ⟨h1, h2, h3, h4⟩, h5⟩ := h
  have t1 : Tendsto (fun v : ℂ => g⁻¹ * v) (𝓝 0) (𝓝 0) := by simpa using (continuous_const_mul g⁻¹).tendsto 0
  have a1 : HasDerivAt (fun v : ℂ => g⁻¹ * v) g⁻¹ 0 := by simpa using (hasDerivAt_id' (0 : ℂ)).const_mul g⁻¹
  have hX0 : X (g⁻¹ * 0) = y := by rw [mul_zero, h2]
  refine ⟨fun v => G (X (g⁻¹ * v)), ⟨?_, by simp only; rw [hX0], ?_, ?_⟩, ccw_scale h5 hg0 fun j v => ?_⟩
  · have b1 : AnalyticAt ℂ (fun v : ℂ => g⁻¹ * v) 0 := by fun_prop
    have b2 : AnalyticAt ℂ (fun v : ℂ => X (g⁻¹ * v)) 0 := AnalyticAt.comp_of_eq (g := X) (f := fun v : ℂ => g⁻¹ * v) h1 b1 (mul_zero _)
    exact AnalyticAt.comp_of_eq (g := G) (f := fun v : ℂ => X (g⁻¹ * v)) hG b2 hX0
  · have b2 : HasDerivAt (fun v : ℂ => X (g⁻¹ * v)) (1 * g⁻¹) 0 :=
      HasDerivAt.comp (h₂ := X) (h := fun v : ℂ => g⁻¹ * v) 0 (by rw [mul_zero]; exact h3) a1
    have b3 := HasDerivAt.comp (h₂ := G) (h := fun v : ℂ => X (g⁻¹ * v)) 0 (by rw [hX0]; exact hg) b2
    rwa [one_mul, mul_inv_cancel₀ hg0] at b3
  · filter_upwards [t1.eventually h4] with v hv
    rw [hc, hv]; congr 2; ring
  · have hκ' : ‖(lam ^ p)⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hκ
    have t0 : Tendsto (fun q : ℕ => ((lam ^ p)⁻¹) ^ q * v) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hκ').mul_const v
    refine eventually_congr ?_
    have t2 : Tendsto X (𝓝 0) (𝓝 y) := h1.continuousAt.tendsto.trans (by rw [h2])
    filter_upwards [(t2.comp t0).eventually (hR j)] with r hr
    change X _ ∈ R j ↔ G (X _) ∈ R' j at hr
    rw [hr, show g⁻¹ * (((lam ^ p)⁻¹) ^ r * (g * v)) = ((lam ^ p)⁻¹) ^ r * v by field_simp]

/-- the basin with number `s + j n₋`, `j` modulo `k` -/
def idx (nm k s : ℕ) (j : ℤ) : ℕ := s + (j % k).toNat * nm

lemma idx_lt {nm k s : ℕ} (hk : 0 < k) (hs : s < nm) (j : ℤ) : idx nm k s j < k * nm := by
  have h1 := Int.emod_lt_of_pos j (by exact_mod_cast hk : (0 : ℤ) < k)
  have h2 := Int.emod_nonneg j (by exact_mod_cast hk.ne' : (k : ℤ) ≠ 0)
  have h3 : (j % k).toNat + 1 ≤ k := by omega
  have := Nat.mul_le_mul_right nm h3
  unfold idx; rw [add_mul] at this; omega

lemma idx_inj {nm k s : ℕ} (hk : 0 < k) (hnm : 0 < nm) {i j : ℤ} : idx nm k s i = idx nm k s j ↔ (k : ℤ) ∣ i - j := by
  have h2 := Int.emod_nonneg j (by exact_mod_cast hk.ne' : (k : ℤ) ≠ 0)
  have h3 := Int.emod_nonneg i (by exact_mod_cast hk.ne' : (k : ℤ) ≠ 0)
  unfold idx
  rw [add_right_inj, Nat.mul_left_inj hnm.ne', Int.dvd_iff_emod_eq_zero, ← Int.emod_eq_emod_iff_emod_sub_eq_zero]
  omega

lemma idx_succ {nm k s : ℕ} (hk : 0 < k) (hs : s < nm) (j : ℤ) : (idx nm k s j + nm) % (k * nm) = idx nm k s (j + 1) := by
  have h2 := Int.emod_nonneg j (by exact_mod_cast hk.ne' : (k : ℤ) ≠ 0)
  have h1 := idx_lt hk hs (j + 1)
  rw [← Nat.mod_eq_of_lt h1]
  have h3 : ((j + 1) % k).toNat ≡ (j % k).toNat + 1 [MOD k] := by
    rw [← Int.natCast_modEq_iff]
    push_cast [Int.toNat_of_nonneg h2, Int.toNat_of_nonneg (Int.emod_nonneg (j + 1) (by exact_mod_cast hk.ne' : (k : ℤ) ≠ 0))]
    exact (Int.mod_modEq _ _).trans ((Int.mod_modEq j k).symm.add_right 1)
  have h4 := (h3.mul_right' nm).add_left s
  unfold idx
  refine (h4.trans ?_).symm
  rw [add_mul, one_mul, add_assoc]

/-- **[Jas26b, Lemma 5.2(b)]**, for the arms (with the order of the arms in (a) at the center). Let `c = ψ 0` be the center of `H`, `ξ = e^{2πiν/k}`
the multiplier of the parent cycle at the root of `H`. For each vertex `v = f^s(y)`, `0 ≤ s < n₋`, the `k` arms at `v` are those of the basins `D_i`, `i ≡ s`
modulo `n₋`; they can be numbered `P 0, …, P (k-1)` in counterclockwise order around `v`, and `f^{n₋}` maps the arm in place `j` homeomorphically
(by `b ↦ b` or `b ↦ b²`) onto the arm in place `j + ν`. Hypotheses: `ParabolicFact` (ACCEPTED) and the setting; no external rays are used, so the statement
on the rays is not included. -/
theorem lemma_5_2b (hP : ParabolicFact) {ψ V : ℂ → ℂ} {Φ : ℂ → ℕ → ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} (hnm : 0 < nm) (hk : 2 ≤ k)
    (hξ : IsPrimitiveRoot ξ k) (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (hψ1 : AnalyticAt ℂ ψ 1)
    (hΦ : ∀ μ ∈ ball (0 : ℂ) 1, Coords (ψ μ) (k * nm) μ (Φ μ)) (hV : Branch ψ nm (ball 0 1) V)
    (hVl : Tendsto (fun μ => m nm (ψ μ) (V μ)) (𝓝[ball 0 1] 1) (𝓝 ξ)) {ν : ℤ} (hν : ξ = exp (2 * π * I * (ν / k))) :
    ∃ y : ℂ, minimalPeriod (f (ψ 0)) y = nm ∧ (∃ j : ℕ, y = (f (ψ 0))^[j] (V 0)) ∧ ∀ s < nm, ∃ P : ℤ → ℕ,
      (∀ i j, P i = P j ↔ (k : ℤ) ∣ i - j) ∧ (∀ i, (∃ j, P j = i) ↔ i < k * nm ∧ i ≡ s [MOD nm]) ∧
      (∀ j, Tendsto (fun t : ℝ => Φ 0 (P j) t) (𝓝[<] 1) (𝓝 ((f (ψ 0))^[s] y))) ∧
      Bound.RaysCcw (f (ψ 0)) nm k ((f (ψ 0))^[s] y) (m nm (ψ 0) ((f (ψ 0))^[s] y)) (fun j => arm (Φ 0 (P j))) ∧
      ∀ j, P (j + ν) = (P j + nm) % (k * nm) ∧ BijOn (f (ψ 0))^[nm] (arm (Φ 0 (P j))) (arm (Φ 0 (P (j + ν)))) ∧
        ∃ e, 0 < e ∧ e ≤ 2 ∧ ∀ b ∈ ball (0 : ℂ) 1, (f (ψ 0))^[nm] (Φ 0 (P j) b) = Φ 0 (P (j + ν)) (b ^ e) := by
  have hk0 : 0 < k := by omega
  have hkc : (k : ℂ) ≠ 0 := by exact_mod_cast hk0.ne'
  have hn : 0 < k * nm := by positivity
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := NB.zmem
  have h00 : ‖(0 : ℂ)‖ < 1 := by simp
  have h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) (k * nm) μ (Φ μ 0) := fun μ hμ => (hΦ μ hμ).nb hn (by simpa using hμ)
  obtain ⟨y, hyd, hy⟩ := exists_vertex (φ := fun μ => Φ μ 0) hn hψ h
  obtain ⟨j₀, hj⟩ := vertex_eq hP hnm hk hξ hψ hψ1 h hV hVl hyd hy
  have hVf : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[nm] (V μ) = V μ := fun μ hμ => fix_of_period (hV.per μ hμ)
  have hyf : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[nm] (y μ) = y μ := fun μ hμ => by rw [hj μ hμ]; exact iter_fix (hVf μ hμ) j₀
  have hym : ∀ μ ∈ ball (0 : ℂ) 1, m nm (ψ μ) (y μ) = m nm (ψ μ) (V μ) := fun μ hμ => by rw [hj μ hμ]; exact m_iter (hVf μ hμ) j₀
  have hrep : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖m nm (ψ μ) (y μ)‖ := fun μ hμ => by
    have h1 := (hy μ hμ).2.2.2
    rw [mul_comm, m_mul (hyf μ hμ), norm_pow] at h1
    by_contra! h2
    exact absurd h1 (not_lt.2 (pow_le_one₀ (norm_nonneg _) h2))
  obtain ⟨E, hE, hEl⟩ := exists_areaMap (φ := fun μ => Φ μ 0) hn (mul_comm nm k) hψ h hyd hyf (fun μ hμ => (hy μ hμ).2.1)
    (fun μ hμ => (hy μ hμ).2.2.1) hrep
  obtain ⟨N, hNc, hN⟩ := hE.exists_nu' hrep
  have hyl : Tendsto (fun μ => m nm (ψ μ) (y μ)) (𝓝[ball 0 1] 1) (𝓝 ξ) :=
    hVl.congr' (eventually_mem_nhdsWithin.mono fun μ hμ => (hym μ hμ).symm)
  have hmd : DifferentiableOn ℂ (fun μ => m nm (ψ μ) (y μ)) (ball 0 1) := fun μ hμ =>
    (analyticAt_mult isOpen_ball hψ hyd μ hμ).differentiableAt.differentiableWithinAt
  have hN1 := nu_eq hk0 hξ.pow_eq_one hmd hrep hyl hNc (fun μ hμ => (hN μ hμ).1) 0 h0
  obtain ⟨⟨hN2, -⟩, l, l1, l2, l3⟩ := hN 0 h0
  have C := hΦ 0 h0
  set c := ψ 0
  set v := y 0
  have hvf : (f c)^[nm] v = v := hyf 0 h0
  have hvr : 1 < ‖m nm c v‖ := hrep 0 h0
  have hper : minimalPeriod (f c) v = nm := by
    rw [show v = (f c)^[j₀] (V 0) from hj 0 h0, minimalPeriod_apply_iterate (mk_mem_periodicPts hnm (hVf 0 h0)), hV.per 0 h0]
  have hland := fun i (hi : i < k * nm) => C.land hn h00 (hy 0 h0).2.1 hi
  have hnot : ∀ i < k * nm, (f c)^[i] v ∉ Φ 0 i '' ball 0 1 := fun i hi hm => by
    have h1 := (hland i hi).2
    rw [((C.cb hn h00 hi).isOpen_image).frontier_eq] at h1
    exact h1.2 hm
  have hvs : ∀ s i : ℕ, i ≡ s [MOD nm] → (f c)^[i] v = (f c)^[s] v := fun s i hi => (iterate_eq_iff hnm hper i s).2 hi
  have hidx : ∀ s j, idx nm k s j ≡ s [MOD nm] := fun s j => by
    unfold idx Nat.ModEq; rw [Nat.add_mul_mod_self_right]
  -- local injectivity
  have hm0 : ∀ t ≤ nm, m t c v ≠ 0 := fun t ht h1 => by
    have h2 : m nm c v = m (nm - t) c ((f c)^[t] v) * m t c v := by
      have e1 := (hasDerivAt_iter (nm - t) c ((f c)^[t] v)).differentiableAt.hasDerivAt
      have e2 := (hasDerivAt_iter t c v).differentiableAt.hasDerivAt
      have e3 := (HasDerivAt.comp v e1 e2).deriv
      rwa [← iterate_add, Nat.sub_add_cancel ht] at e3
    rw [h2, h1, mul_zero, norm_zero] at hvr; linarith
  have hGa : ∀ t, AnalyticAt ℂ (f c)^[t] v := fun t => ((by unfold f; fun_prop : Differentiable ℂ (f c)).iterate t).analyticAt v
  have hGd : ∀ t, HasDerivAt (f c)^[t] (m t c v) v := fun t => (hGa t).differentiableAt.hasDerivAt
  have hinj : ∀ t ≤ nm, ∃ U ∈ 𝓝 v, InjOn (f c)^[t] U := fun t ht => by
    obtain ⟨g, -, -, -, g1, -⟩ := Lin.exists_local_inverse (hGa t) rfl (hGd t) (hm0 t ht)
    exact ⟨_, g1, fun a ha b hb e => by rw [← show g _ = a from ha, ← show g _ = b from hb, e]⟩
  -- the arms at `v`
  set A : ℤ → Set ℂ := fun j => arm (Φ 0 (idx nm k 0 j))
  have hloc : ∀ t ≤ nm, ∀ j i', (idx nm k 0 j + t) % (k * nm) = i' → ∀ᶠ u in 𝓝 v, (u ∈ A j ↔ (f c)^[t] u ∈ arm (Φ 0 i')) := by
    rintro t ht j _ rfl
    have hi := idx_lt hk0 hnm j
    have hi' : (idx nm k 0 j + t) % (k * nm) < k * nm := Nat.mod_lt _ hn
    obtain ⟨e, he, -, h1⟩ := C.pow hi (ht.trans (Nat.le_mul_of_pos_left nm hk0))
    obtain ⟨U, hU, hUi⟩ := hinj t ht
    have h2 : (f c)^[(idx nm k 0 j + t) % (k * nm)] v = (f c)^[t] v := hvs _ _ (by
      have h3 : (idx nm k 0 j + t) % (k * nm) ≡ idx nm k 0 j + t [MOD nm] := (Nat.mod_modEq _ _).of_dvd (dvd_mul_left _ _)
      exact h3.trans (by simpa using (hidx 0 j).add_right t))
    have h3 := (hland _ hi).1.radial
    rw [hvs 0 _ (hidx 0 j)] at h3
    exact arm_iff he h1 h3 (C.diff _ hi') (by rw [← h2]; exact hnot _ hi') (hGa t).continuousAt rfl hU hUi
  have hvn : v ∉ Φ 0 0 '' ball 0 1 := hnot 0 hn
  have hsub : ∀ i, arm (Φ 0 i) ⊆ Φ 0 i '' ball 0 1 := fun i => by rintro _ ⟨t, ht, rfl⟩; exact ⟨t, ofReal_mem ht, rfl⟩
  obtain ⟨a', u, c1, c2, c3, c4, c5⟩ := arms_ccw hk0 (C.cb hn h00 hn) hvf hvr (hland 0 hn).1.radial hvn (A := A) (by simp [A, idx])
    (fun i j hij => (C.disj _ (idx_lt hk0 hnm i) _ (idx_lt hk0 hnm j) fun e => hij ((idx_inj hk0 hnm).1 e)).mono (hsub _) (hsub _))
    (fun j => hloc nm le_rfl j _ (idx_succ hk0 hnm j)) (hEl 0 h0) l1 l2 l3 hN2
  -- the rotation number
  have hξ' : ξ = exp (2 * π * I * (a' / k)) := by
    have h1 : m nm c v = ξ * (m nm c v * exp (-(2 * π * I * (a' / k)))) := by rw [← c5]; exact hN1
    have h2 : m nm c v ≠ 0 := hm0 nm le_rfl
    have h3 : ξ * exp (-(2 * π * I * (a' / k))) = 1 := mul_left_cancel₀ h2 (by linear_combination -h1)
    rw [exp_neg] at h3
    exact (mul_inv_eq_one₀ (exp_ne_zero _)).1 h3
  have haν : (k : ℤ) ∣ ν - a' := by
    obtain ⟨q, hq⟩ := exp_eq_exp_iff_exists_int.1 (hν.symm.trans hξ')
    have h1 : (ν : ℂ) = a' + q * k := by
      have h2 : (2 * π * I : ℂ) ≠ 0 := two_pi_I_ne_zero
      field_simp at hq
      exact mul_left_cancel₀ h2 (by linear_combination (2 * π * I) * hq)
    exact ⟨q, by have h3 : ν = a' + q * k := by exact_mod_cast h1
                 rw [h3]; ring⟩
  have huν : (k : ℤ) ∣ u * ν - 1 := by
    have := (haν.mul_left u).add c3
    convert this using 1; ring
  refine ⟨v, hper, ⟨j₀, hj 0 h0⟩, fun s hs => ⟨fun j => idx nm k s (u * j), fun i j => ?_, fun i => ⟨?_, ?_⟩, fun j => ?_, ?_, fun j => ?_⟩⟩
  · rw [idx_inj hk0 hnm, ← mul_sub]
    exact ⟨fun h1 => c2.symm.dvd_of_dvd_mul_left h1, fun h1 => h1.mul_left u⟩
  · rintro ⟨j, rfl⟩; exact ⟨idx_lt hk0 hs _, hidx s _⟩
  · rintro ⟨h1, h2⟩
    have h3 : s ≤ i := by
      have := Nat.mod_le i nm
      rw [h2, Nat.mod_eq_of_lt hs] at this; exact this
    obtain ⟨q, hq⟩ := (Nat.modEq_iff_dvd' h3).1 h2.symm
    have hqk : q < k := by
      by_contra! h4; have := Nat.mul_le_mul_right nm h4; rw [mul_comm q] at this; omega
    refine ⟨ν * q, ?_⟩
    have h4 : idx nm k s (u * (ν * q)) = idx nm k s q := (idx_inj hk0 hnm).2 (by
      have := huν.mul_right (q : ℤ); convert this using 1; ring)
    simp only
    rw [h4]
    unfold idx
    rw [Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hqk), Int.toNat_natCast, mul_comm q]; omega
  · have h1 := (hland _ (idx_lt hk0 hs (u * j))).1.radial
    rwa [hvs s _ (hidx s _)] at h1
  · have h1 : m nm c ((f c)^[s] v) = m nm c v := m_iter hvf s
    rw [h1]
    refine ccw_push c4 (by rw [norm_pow]; exact one_lt_pow₀ hvr hk0.ne') (hGa s) (hGd s) (hm0 s hs.le)
      (fun z => by rw [← iterate_add_apply, ← iterate_add_apply, add_comm]) fun j => hloc s hs.le _ _ ?_
    have h2 := idx_lt hk0 hs (u * j)
    rw [show idx nm k 0 (u * j) + s = idx nm k s (u * j) by unfold idx; ring, Nat.mod_eq_of_lt h2]
  · have h1 : idx nm k s (u * (j + ν)) = (idx nm k s (u * j) + nm) % (k * nm) := by
      rw [idx_succ hk0 hs]
      exact (idx_inj hk0 hnm).2 (by convert huν using 1; ring)
    obtain ⟨e, he, he2, h2⟩ := C.pow (idx_lt hk0 hs (u * j)) (Nat.le_mul_of_pos_left nm hk0)
    simp only
    rw [h1]
    exact ⟨rfl, arm_bij he h2 (C.inj _ (Nat.mod_lt _ hn)), e, he, he2, h2⟩

end MLC.AMap
