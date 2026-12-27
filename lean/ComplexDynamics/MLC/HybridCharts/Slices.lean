/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.HybridCharts.HybridMaps

@[expose] public section

/-! # HybridCharts, Slices

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
namespace HC

section
open Set Filter Topology Metric Asymptotics Polynomial

/-! ## Banach slices and Lyubich's equation -/

/-- The tangent space of the affine Banach space `B(U)` of [Jas26a, Section 8.2]: functions `h` continuous on the closure
of `U`, holomorphic in `U`, with `h(z) = h(0) + O(z³)`, with the supremum norm. A map `f(z) = f(0) + z² + O(z³)` in
`B(U)` is given by `h = f - z²`, see `fn`. -/
def Tan (U : Set ℂ) : Submodule ℂ (BoundedContinuousFunction (closure U) ℂ) where
  carrier := {h | ∃ F : ℂ → ℂ, DiffContOnCl ℂ F U ∧ (∀ z, h z = F z) ∧ (fun z => F z - F 0) =O[𝓝 0] fun z : ℂ => z ^ 3}
  zero_mem' := ⟨0, diffContOnCl_const, fun _ => rfl, by simpa using isBigO_zero _ _⟩
  add_mem' := by
    rintro a b ⟨F, h1, h2, h3⟩ ⟨F', h1', h2', h3'⟩
    refine ⟨F + F', h1.add h1', fun z => by simp [h2, h2'], (h3.add h3').congr_left fun z => ?_⟩
    simp only [Pi.add_apply]; ring
  smul_mem' := by
    rintro c a ⟨F, h1, h2, h3⟩
    refine ⟨c • F, h1.const_smul c, fun z => by simp [h2], (h3.const_mul_left c).congr_left fun z => ?_⟩
    simp only [Pi.smul_apply, smul_eq_mul]; ring

/-- The map `f = z² + h` on the closure of `U`. -/
noncomputable def fn {U : Set ℂ} (h : Tan U) (z : ℂ) : ℂ :=
  open Classical in if hz : z ∈ closure U then h.1 ⟨z, hz⟩ + z ^ 2 else 0

lemma fn_of {U : Set ℂ} (h : Tan U) {z : ℂ} (hz : z ∈ closure U) : fn h z = h.1 ⟨z, hz⟩ + z ^ 2 := by
  rw [fn, dite_eq_left hz]

/-- The source over `Q`: the component of the preimage of `Q` that contains `0`. -/
noncomputable def cs (g : ℂ → ℂ) (U Q : Set ℂ) : Set ℂ := connectedComponentIn {z ∈ U | g z ∈ Q} 0

/-- An equation `Ψ` of the class `y` in the slice `B(U)`, on an open set `W` of it ([Jas26a, Section 8.2], after
[Lyu99, Lemma 4.17]): `Ψ` is holomorphic without critical points, every `f` in `W` restricts to a quadratic-like map onto
`Q ⋐ U` (the "continued restriction"), whose source stays inside one compact subset `T` of `Q`, and the zeros of `Ψ` are
exactly the maps whose restriction has class `y`. The last field is the theorem of Walsh and Mergelyan for the Jordan
disk `U`: polynomials are dense in the functions holomorphic in `U` and continuous on its closure. -/
structure Eqn (y : ℂ) (U Q T : Set ℂ) (W : Set (Tan U)) (Ψ : Tan U → ℂ) : Prop where
  openU : IsOpen U
  bdd : Bornology.IsBounded U
  conn : IsPreconnected U
  openQ : IsOpen Q
  subQ : closure Q ⊆ U
  compT : IsCompact T
  subT : T ⊆ Q
  openW : IsOpen W
  an : AnalyticOnNhd ℂ Ψ W
  subm : ∀ h ∈ W, fderiv ℂ Ψ h ≠ 0
  ql : ∀ h ∈ W, QL (fn h) (cs (fn h) U Q) Q
  trap : ∀ h ∈ W, closure (cs (fn h) U Q) ⊆ interior T
  zero : ∀ h ∈ W, Ψ h = 0 ↔ Cls y (fn h) (cs (fn h) U Q)
  poly : ∀ F : ℂ → ℂ, DiffContOnCl ℂ F U → ∀ ε > 0, ∃ P : ℂ[X], ∀ z ∈ closure U, ‖F z - P.eval z‖ ≤ ε

/-- **The equation of a hybrid class**, as used in [Jas26a, Section 8.2] with reference to [Lyu99, Lemma 4.17 and its proof].
PROVED in `MLC.HybridLeaf` (`lyu417`) from accepted facts; it is an assumption only inside this file. For every quadratic-like `g` of class `y`,
normalized by `g(z) = g(0) + z² + O(z³)`, there are arbitrarily small `U` about its filled Julia set with an equation of
the class near `g`. That the zeros of `Ψ` near `g` are ALL maps of class `y` (the direction `Cls y → Ψ h = 0` in `Eqn.zero`) is
not stated by Lyubich's Lemma 4.17; [Jas26a, Section 8.2] derives it from [DH85, Theorem 4], and so does the proof. -/
def Lyu417 : Prop :=
  ∀ (y : M) (g : ℂ → ℂ) (V' V : Set ℂ), QL g V' V → Nrm g → Cls y g V' → ∀ N : Set ℂ, IsOpen N → Kf g V' ⊆ N →
    ∃ (U Q T : Set ℂ) (W : Set (Tan U)) (Ψ : Tan U → ℂ) (h₀ : Tan U), Eqn y U Q T W Ψ ∧ h₀ ∈ W ∧ closure U ⊆ N ∩ V' ∧
      Kf g V' ⊆ Q ∧ ∀ z ∈ closure U, fn h₀ z = g z

/-- **[McM94, Theorem 5.11]**: two quadratic-like restrictions, one inside the other, have the same filled Julia set.
PROVED (`McM.mcm511`). -/
def McM511 : Prop :=
  ∀ (g : ℂ → ℂ) (U' U V' V : Set ℂ), QL g U' U → QL g V' V → V' ⊆ U' → Kf g V' = Kf g U'

/-- **[Lyu99, Theorem 4.13]** (continuity of the straightening, from Douady-Hubbard 1985), in the form used in
[Jas26a, Lemma 8.1]: if `gₙ → g` uniformly on compact subsets of the source of `g`, the `gₙ` have classes `yₙ → y` and the
critical point of `g` does not escape, then `g` has class `y`. PROVED (`TnE.lyu413`). -/
def Lyu413 : Prop :=
  ∀ (y : ℕ → M) (y₀ : M) (g : ℕ → ℂ → ℂ) (g₀ : ℂ → ℂ) (U' U : ℕ → Set ℂ) (V' V : Set ℂ), Tendsto y atTop (𝓝 y₀) →
    (∀ n, QL (g n) (U' n) (U n)) → (∀ n, Nrm (g n)) → (∀ n, Cls (y n) (g n) (U' n)) →
    QL g₀ V' V → Nrm g₀ → 0 ∈ Kf g₀ V' →
    (∀ C ⊆ V', IsCompact C → (∀ᶠ n in atTop, C ⊆ U' n) ∧ TendstoUniformlyOn g g₀ atTop C) → Cls y₀ g₀ V'

section
variable {y : ℂ} {U Q T : Set ℂ} {W : Set (Tan U)} {Ψ : Tan U → ℂ}

lemma exists_tan (hb : Bornology.IsBounded U) {F : ℂ → ℂ} (hF : DiffContOnCl ℂ F U)
    (h3 : (fun z => F z - F 0) =O[𝓝 0] fun z : ℂ => z ^ 3) : ∃ h : Tan U, ∀ z : closure U, h.1 z = F z := by
  have hc : IsCompact (closure U) := hb.isCompact_closure
  have : CompactSpace (closure U) := isCompact_iff_compactSpace.1 hc
  let h : BoundedContinuousFunction (closure U) ℂ :=
    BoundedContinuousFunction.mkOfCompact ⟨fun z => F z, hF.continuousOn.domRestrict⟩
  exact ⟨⟨h, F, hF, fun z => rfl, h3⟩, fun z => rfl⟩

lemma fn_sub_le (h h' : Tan U) {z : ℂ} (hz : z ∈ closure U) : ‖fn h z - fn h' z‖ ≤ ‖h - h'‖ := by
  have := (h - h').1.norm_coe_le_norm ⟨z, hz⟩
  rw [fn_of h hz, fn_of h' hz, add_sub_add_right_eq_sub]
  exact this

lemma tan_dist_le {h h' : Tan U} {C : ℝ} (hC : 0 ≤ C) (hh : ∀ z ∈ closure U, ‖fn h z - fn h' z‖ ≤ C) :
    ‖h - h'‖ ≤ C := by
  refine (BoundedContinuousFunction.norm_le hC).2 fun z => ?_
  have := hh z z.2
  rwa [fn_of h z.2, fn_of h' z.2, add_sub_add_right_eq_sub] at this

lemma fn_diff (h : Tan U) : DifferentiableOn ℂ (fn h) U ∧ ContinuousOn (fn h) (closure U) := by
  obtain ⟨F, h1, h2, h3⟩ := h.2
  have he : EqOn (fn h) (fun z => F z + z ^ 2) (closure U) := fun z hz => by rw [fn_of h hz]; congr 1; exact h2 _
  exact ⟨(h1.differentiableOn.add (differentiable_pow 2).differentiableOn).congr fun z hz => he (subset_closure hz),
    (h1.continuousOn.add (continuous_pow 2).continuousOn).congr he⟩

lemma fn_nrm (hU : IsOpen U) (h0 : (0 : ℂ) ∈ U) (h : Tan U) : Nrm (fn h) := by
  obtain ⟨F, h1, h2, h3⟩ := h.2
  refine (EventuallyEq.trans_isBigO ?_ h3)
  filter_upwards [hU.mem_nhds h0] with z hz
  have e : ∀ w ∈ U, fn h w = F w + w ^ 2 := fun w hw => by rw [fn_of h (subset_closure hw)]; congr 1; exact h2 _
  rw [e z hz, e 0 h0]; ring

lemma Eqn.cs_sub (E : Eqn y U Q T W Ψ) {h : Tan U} (hh : h ∈ W) : cs (fn h) U Q ⊆ Q := (E.ql h hh).subset
lemma Eqn.QU (E : Eqn y U Q T W Ψ) : Q ⊆ U := subset_closure.trans E.subQ
lemma Eqn.zero_Q (E : Eqn y U Q T W Ψ) {h : Tan U} (hh : h ∈ W) : (0 : ℂ) ∈ Q := E.cs_sub hh (E.ql h hh).zero_mem

lemma cs_congr {g g' : ℂ → ℂ} (he : EqOn g g' U) : cs g U Q = cs g' U Q := by
  have : {z ∈ U | g z ∈ Q} = {z ∈ U | g' z ∈ Q} := by
    ext z; constructor
    · rintro ⟨h1, h2⟩; exact ⟨h1, by rwa [← he h1]⟩
    · rintro ⟨h1, h2⟩; exact ⟨h1, by rwa [he h1]⟩
  rw [cs, this, cs]

end

/-! ## Taylor coefficients -/

lemma pow_O_aux {a b : ℂ} (h : (fun t : ℂ => a * t + b * t ^ 2) =O[𝓝 0] fun t : ℂ => t ^ 3) : a = 0 ∧ b = 0 := by
  obtain ⟨C, hC⟩ := h.bound
  have hC' : ∀ᶠ t : ℝ in 𝓝[>] 0, ‖a + b * t‖ ≤ C * t ^ 2 := by
    have h1 : Tendsto (fun t : ℝ => (t : ℂ)) (𝓝[>] 0) (𝓝 0) := by
      have := (Complex.continuous_ofReal.tendsto (0 : ℝ)).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      simpa using this
    filter_upwards [h1.eventually hC, self_mem_nhdsWithin] with t ht h0
    have h0' : 0 < t := h0
    have e : a * t + b * (t : ℂ) ^ 2 = t * (a + b * t) := by ring
    rw [e, norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg h0'.le] at ht
    have : t * ‖a + b * t‖ ≤ t * (C * t ^ 2) := by linarith
    exact le_of_mul_le_mul_left this h0'
  have hid : Tendsto (fun t : ℝ => t) (𝓝[>] 0) (𝓝 0) := nhdsWithin_le_nhds
  have hcast : Tendsto (fun t : ℝ => (t : ℂ)) (𝓝[>] 0) (𝓝 0) := by
    have := (Complex.continuous_ofReal.tendsto (0 : ℝ)).comp hid
    rwa [Complex.ofReal_zero] at this
  have ha : a = 0 := by
    have h1 : Tendsto (fun t : ℝ => ‖a + b * t‖) (𝓝[>] 0) (𝓝 ‖a + b * 0‖) :=
      ((hcast.const_mul b).const_add a).norm
    have h2 : Tendsto (fun t : ℝ => C * t ^ 2) (𝓝[>] 0) (𝓝 (C * 0 ^ 2)) := (hid.pow 2).const_mul C
    have := le_of_tendsto_of_tendsto h1 h2 hC'
    simpa using this
  refine ⟨ha, ?_⟩
  subst ha
  have h2 : Tendsto (fun t : ℝ => C * t) (𝓝[>] 0) (𝓝 (C * 0)) := hid.const_mul C
  have := le_of_tendsto_of_tendsto (tendsto_const_nhds (x := ‖b‖)) h2 (by
    filter_upwards [hC', self_mem_nhdsWithin] with t ht h0
    have h0' : 0 < t := h0
    rw [zero_add, norm_mul, Complex.norm_real, Real.norm_of_nonneg h0'.le] at ht
    have : t * ‖b‖ ≤ t * (C * t) := by linarith
    exact le_of_mul_le_mul_left this h0')
  simpa using this

/-- Cauchy's estimates for the coefficients of degrees one and two. -/
lemma coef_le {F : ℂ → ℂ} {p₁ p₂ : ℂ} {ρ η : ℝ} (hρ : 0 < ρ) (hF : DifferentiableOn ℂ F (ball 0 ρ))
    (hη : ∀ z ∈ ball (0 : ℂ) ρ, ‖F z‖ ≤ η) (h : (fun z => F z - F 0 - p₁ * z - p₂ * z ^ 2) =O[𝓝 0] fun z : ℂ => z ^ 3) :
    ‖p₁‖ ≤ η / ρ ∧ ‖p₂‖ ≤ η / ρ ^ 2 := by
  have hm : ∀ t ∈ ball (0 : ℂ) 1, (ρ : ℂ) * t ∈ ball (0 : ℂ) ρ := fun t ht => by
    rw [mem_ball_zero_iff] at *
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hρ.le]; nlinarith
  obtain ⟨a, ha, he⟩ := exists_ev (ψ := fun t => F (ρ * t)) (M := η)
    (hF.comp (differentiable_id.const_mul (ρ : ℂ)).differentiableOn hm) (fun t ht => hη _ (hm t ht))
  have hcomp : Tendsto (fun t : ℂ => (ρ : ℂ) * t) (𝓝 0) (𝓝 0) := by
    simpa using (continuous_const_mul (ρ : ℂ)).tendsto 0
  have h1 : (fun t : ℂ => F (ρ * t) - F 0 - p₁ * (ρ * t) - p₂ * (ρ * t) ^ 2) =O[𝓝 0] fun t : ℂ => t ^ 3 := by
    refine (h.comp_tendsto hcomp).trans ?_
    refine ((isBigO_refl (fun t : ℂ => t ^ 3) (𝓝 0)).const_mul_left ((ρ : ℂ) ^ 3)).congr_left fun t => ?_
    simp only [Function.comp_apply]; ring
  have hE : (fun t : ℂ => t ^ 3 * ev (fun n => a (n + 3)) t) =O[𝓝 0] fun t : ℂ => t ^ 3 := by
    have := (((ev_diff fun n => ha (n + 3)).differentiableAt (ball_mem_nhds 0 one_pos)).continuousAt).tendsto.isBigO_one ℂ
    simpa using (isBigO_refl (fun t : ℂ => t ^ 3) (𝓝 0)).mul this
  have key : (fun t : ℂ => (a 1 - p₁ * ρ) * t + (a 2 - p₂ * ρ ^ 2) * t ^ 2) =O[𝓝 0] fun t : ℂ => t ^ 3 := by
    refine EventuallyEq.trans_isBigO ?_ (h1.sub hE)
    filter_upwards [ball_mem_nhds (0 : ℂ) one_pos] with t ht
    have ht' := mem_ball_zero_iff.1 ht
    have e1 := he t ht
    have e0 := he 0 (mem_ball_self one_pos)
    simp only [mul_zero, ev_zero] at e0
    have h2 := ev_split ha ht'
    have h3 := (ev_summable (fun n => ha (n + 2)) ht').tsum_eq_zero_add
    have h4 : ev (fun n => a (n + 2)) t = a 2 + t * ev (fun n => a (n + 3)) t := by
      rw [ev, h3, ev, ← tsum_mul_left]
      congr 1
      · simp
      · exact tsum_congr fun n => by simp only [show n + 1 + 2 = n + 3 by ring]; ring
    rw [e1, h2, h4, e0]; ring
  obtain ⟨h5, h6⟩ := pow_O_aux key
  constructor
  · have e : ‖p₁ * (ρ : ℂ)‖ = ‖p₁‖ * ρ := by rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hρ.le]
    rw [le_div_iff₀ hρ, ← e, ← sub_eq_zero.1 h5]
    exact ha 1
  · have e : ‖p₂ * (ρ : ℂ) ^ 2‖ = ‖p₂‖ * ρ ^ 2 := by
      rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hρ.le]
    rw [le_div_iff₀ (by positivity), ← e, ← sub_eq_zero.1 h6]
    exact ha 2

lemma poly_O {P : ℂ[X]} : (fun z => P.eval z - P.eval 0 - P.coeff 1 * z - P.coeff 2 * z ^ 2) =O[𝓝 0] fun z : ℂ => z ^ 3 := by
  obtain ⟨P', hP'⟩ : ∃ P' : ℂ[X], P = C (P.coeff 0) + C (P.coeff 1) * X + C (P.coeff 2) * X ^ 2 + X ^ 3 * P' := by
    refine ⟨P.divX.divX.divX, ?_⟩
    have h1 := P.X_mul_divX_add
    have h2 := P.divX.X_mul_divX_add
    have h3 := P.divX.divX.X_mul_divX_add
    simp only [coeff_divX, zero_add] at h1 h2 h3
    norm_num at h2 h3
    calc P = X * (X * (X * P.divX.divX.divX + C (P.coeff 2)) + C (P.coeff 1)) + C (P.coeff 0) := by rw [h3, h2, h1]
      _ = _ := by ring
  have h1 : (fun z : ℂ => z ^ 3 * P'.eval z) =O[𝓝 0] fun z : ℂ => z ^ 3 := by
    simpa using (isBigO_refl (fun t : ℂ => t ^ 3) (𝓝 0)).mul ((P'.continuous.tendsto 0).isBigO_one ℂ)
  refine h1.congr_left fun z => ?_
  have e : ∀ w, P.eval w = P.coeff 0 + P.coeff 1 * w + P.coeff 2 * w ^ 2 + w ^ 3 * P'.eval w := fun w => by
    conv_lhs => rw [hP']
    simp
  rw [e z, e 0]; ring

section
variable {y : ℂ} {U Q T : Set ℂ} {W : Set (Tan U)} {Ψ : Tan U → ℂ}

/-- There is a polynomial direction transverse to the class ([Jas26a, proof of Lemma 8.2]). -/
lemma Eqn.exists_poly (E : Eqn y U Q T W Ψ) {h : Tan U} (hh : h ∈ W) :
    ∃ (P : ℂ[X]) (v : Tan U), (fun z => P.eval z - P.eval 0) =O[𝓝 0] (fun z : ℂ => z ^ 3) ∧
      (∀ z : closure U, v.1 z = P.eval (z : ℂ)) ∧ fderiv ℂ Ψ h v ≠ 0 := by
  obtain ⟨u, hu⟩ : ∃ u, fderiv ℂ Ψ h u ≠ 0 := by
    by_contra hcon; push Not at hcon; exact E.subm h hh (ContinuousLinearMap.ext hcon)
  set D := fderiv ℂ Ψ h
  obtain ⟨F, h1, h2, h3⟩ := u.2
  have h0U : (0 : ℂ) ∈ U := E.QU (E.zero_Q hh)
  obtain ⟨ρ, hρ, hρU⟩ := Metric.isOpen_iff.1 E.openU 0 h0U
  obtain ⟨R, hR⟩ := E.bdd.closure.subset_closedBall 0
  have hR0 : 0 ≤ R := by
    have := hR (subset_closure h0U); simpa using this
  set A : ℝ := 1 + R / ρ + R ^ 2 / ρ ^ 2 with hA
  have hA0 : 0 < A := by positivity
  set η : ℝ := ‖D u‖ / (2 * (‖D‖ + 1) * A) with hη
  have hη0 : 0 < η := by have := norm_pos_iff.2 hu; positivity
  obtain ⟨P, hP⟩ := E.poly F h1 η hη0
  have hcoef := coef_le (F := fun z => P.eval z - F z) (p₁ := P.coeff 1) (p₂ := P.coeff 2) (η := η) hρ
    (P.differentiable.differentiableOn.sub (h1.differentiableOn.mono hρU))
    (fun z hz => by rw [norm_sub_rev]; exact hP z (subset_closure (hρU hz)))
    ((poly_O.sub h3).congr_left fun z => by ring)
  set P' : ℂ[X] := P - C (P.coeff 1) * X - C (P.coeff 2) * X ^ 2 with hP'
  have e : ∀ z, P'.eval z = P.eval z - P.coeff 1 * z - P.coeff 2 * z ^ 2 := fun z => by simp [hP']
  have hO : (fun z => P'.eval z - P'.eval 0) =O[𝓝 0] fun z : ℂ => z ^ 3 :=
    (poly_O (P := P)).congr_left fun z => by rw [e, e]; ring
  obtain ⟨v, hv⟩ := exists_tan E.bdd P'.differentiable.diffContOnCl hO
  refine ⟨P', v, hO, hv, fun h0 => ?_⟩
  have hvu : ‖u - v‖ ≤ η * A := by
    refine tan_dist_le (by positivity) fun z hz => ?_
    rw [fn_of u hz, fn_of v hz, add_sub_add_right_eq_sub]
    have h4 : u.1 ⟨z, hz⟩ - v.1 ⟨z, hz⟩ = (F z - P.eval z) + P.coeff 1 * z + P.coeff 2 * z ^ 2 := by
      rw [h2, hv, e]; ring
    rw [h4]
    have hzR : ‖z‖ ≤ R := mem_closedBall_zero_iff.1 (hR hz)
    calc ‖(F z - P.eval z) + P.coeff 1 * z + P.coeff 2 * z ^ 2‖
        ≤ ‖F z - P.eval z‖ + ‖P.coeff 1‖ * ‖z‖ + ‖P.coeff 2‖ * ‖z‖ ^ 2 := by
          refine (norm_add₃_le).trans ?_; rw [norm_mul, norm_mul, norm_pow]
      _ ≤ η + η / ρ * R + η / ρ ^ 2 * R ^ 2 := by
          gcongr
          exacts [hP z hz, hcoef.1, hcoef.2]
      _ = η * A := by rw [hA]; ring
  have h5 : ‖D u‖ ≤ ‖D‖ * (η * A) := by
    have : D u = D (u - v) := by rw [map_sub, h0, sub_zero]
    rw [this]
    exact (D.le_opNorm _).trans (mul_le_mul_of_nonneg_left hvu (norm_nonneg _))
  have h6 : ‖D‖ * (η * A) = ‖D u‖ * (‖D‖ / (2 * (‖D‖ + 1))) := by
    rw [hη]; field_simp
  have h7 : ‖D‖ / (2 * (‖D‖ + 1)) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ (by positivity) two_pos]; linarith [norm_nonneg D]
  have := norm_pos_iff.2 hu
  rw [h6] at h5
  nlinarith

/-- Newton's method in one direction: near a zero `g` of `Ψ` where `DΨ(v) ≠ 0`, one can move from `h` by a multiple
of `v` of size `O(|Ψ(h)|)` to a zero. -/
lemma move {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {Ψ : E → ℂ} {D : E →L[ℂ] ℂ} {g v : E}
    (hD : HasStrictFDerivAt Ψ D g) (h0 : Ψ g = 0) (hv : D v ≠ 0) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ h in 𝓝 g, ∃ t : ℂ, ‖t‖ ≤ K * ‖Ψ h‖ ∧ Ψ (h + t • v) = 0 := by
  set κ := D v with hκ
  have hκ0 : 0 < ‖κ‖ := norm_pos_iff.2 hv
  have hc : 0 < ‖κ‖ / (2 * (‖v‖ + 1)) := by positivity
  have h1 := (hasStrictFDerivAt_iff_isLittleO.1 hD).def hc
  rw [Metric.eventually_nhds_iff] at h1
  obtain ⟨ε, hε, h1⟩ := h1
  have hv0 : 0 < ‖v‖ + 1 := by positivity
  set ρ := ε / (2 * (‖v‖ + 1)) with hρ
  have hρ0 : 0 < ρ := by positivity
  refine ⟨2 / ‖κ‖, by positivity, ?_⟩
  have h2 : ∀ᶠ h in 𝓝 g, ‖Ψ h‖ < ρ * ‖κ‖ / 2 := by
    have := hD.continuousAt.norm.eventually_lt_const (u := ρ * ‖κ‖ / 2) (by simp only [h0, norm_zero]; positivity)
    exact this
  filter_upwards [h2, ball_mem_nhds g (half_pos hε)] with h h3 h4
  set r := 2 / ‖κ‖ * ‖Ψ h‖ with hr
  have hr0 : 0 ≤ r := by positivity
  have hrρ : r ≤ ρ := by
    rw [hr, div_mul_eq_mul_div, div_le_iff₀ hκ0]; linarith
  have hin : ∀ t : ℂ, ‖t‖ ≤ r → dist (h + t • v) g < ε := fun t ht => by
    have h5 : ‖t • v‖ ≤ ε / 2 := by
      rw [norm_smul]
      calc ‖t‖ * ‖v‖ ≤ ρ * (‖v‖ + 1) := by gcongr; exacts [ht.trans hrρ, by linarith]
        _ = ε / 2 := by rw [hρ]; field_simp
    calc dist (h + t • v) g = ‖(h - g) + t • v‖ := by rw [dist_eq_norm]; congr 1; abel
      _ ≤ ‖h - g‖ + ‖t • v‖ := norm_add_le _ _
      _ < ε := by have := mem_ball_iff_norm.1 h4; linarith
  let Φ : ℂ → ℂ := fun t => t - Ψ (h + t • v) / κ
  have hlip : ∀ a b : ℂ, ‖a‖ ≤ r → ‖b‖ ≤ r → ‖Φ a - Φ b‖ ≤ 1 / 2 * ‖a - b‖ := by
    intro a b ha hb
    have h5 := h1 (y := (h + a • v, h + b • v)) (by rw [Prod.dist_eq]; exact max_lt (hin a ha) (hin b hb))
    simp only [add_sub_add_left_eq_sub, ← sub_smul, map_smul, smul_eq_mul, ← hκ] at h5
    have h6 : Φ a - Φ b = -((Ψ (h + a • v) - Ψ (h + b • v) - (a - b) * κ) / κ) := by
      simp only [Φ]; field_simp; ring
    rw [h6, norm_neg, norm_div, div_le_iff₀ hκ0]
    refine h5.trans ?_
    rw [norm_smul]
    calc ‖κ‖ / (2 * (‖v‖ + 1)) * (‖a - b‖ * ‖v‖) ≤ ‖κ‖ / (2 * (‖v‖ + 1)) * (‖a - b‖ * (‖v‖ + 1)) := by gcongr; linarith
      _ = 1 / 2 * ‖a - b‖ * ‖κ‖ := by field_simp
  have hΦ0 : ‖Φ 0‖ = r / 2 := by
    simp only [Φ, zero_smul, add_zero, zero_sub, norm_neg, norm_div, hr]; ring
  have hmaps : MapsTo Φ (closedBall 0 r) (closedBall 0 r) := fun a ha => by
    rw [mem_closedBall_zero_iff] at *
    have h5 := hlip a 0 ha (by simpa using hr0)
    rw [sub_zero] at h5
    calc ‖Φ a‖ = ‖(Φ a - Φ 0) + Φ 0‖ := by rw [sub_add_cancel]
      _ ≤ ‖Φ a - Φ 0‖ + ‖Φ 0‖ := norm_add_le _ _
      _ ≤ r := by rw [hΦ0]; linarith
  have hcon : ContractingWith (1 / 2) (hmaps.restrict Φ (closedBall 0 r) (closedBall 0 r)) := by
    refine ⟨by rw [← NNReal.coe_lt_coe]; norm_num, LipschitzWith.of_dist_le_mul fun a b => ?_⟩
    have := hlip a b (mem_closedBall_zero_iff.1 a.2) (mem_closedBall_zero_iff.1 b.2)
    simpa [Subtype.dist_eq, dist_eq_norm] using this
  obtain ⟨t, ht, hfix, -⟩ := hcon.exists_fixedPoint' (isCompact_closedBall _ _).isComplete hmaps
    (mem_closedBall_self hr0) (edist_ne_top _ _)
  refine ⟨t, mem_closedBall_zero_iff.1 ht, ?_⟩
  have h7 : Φ t = t := hfix
  have h8 : Ψ (h + t • v) / κ = 0 := by simp only [Φ] at h7; linear_combination -h7
  exact (div_eq_zero_iff.1 h8).resolve_right hv

end

end

section
open Set Filter Topology Metric Asymptotics Polynomial

/-- Restriction to a smaller disk. -/
lemma tan_res {U U' : Set ℂ} (hb : Bornology.IsBounded U') (hU : U' ⊆ U) (h : Tan U) :
    ∃ h' : Tan U', ∀ z ∈ closure U', fn h' z = fn h z := by
  obtain ⟨F, h1, h2, h3⟩ := h.2
  obtain ⟨h', hh'⟩ := exists_tan hb (h1.mono hU) h3
  refine ⟨h', fun z hz => ?_⟩
  rw [fn_of h' hz, fn_of h (closure_mono hU hz), hh' ⟨z, hz⟩, h2]

section
variable {y : M} {U Q T : Set ℂ} {W : Set (Tan U)} {Ψ : Tan U → ℂ}

lemma Eqn.isOpen_cs (E : Eqn y U Q T W Ψ) {h : Tan U} (hh : h ∈ W) : IsOpen (cs (fn h) U Q) := (E.ql h hh).isOpen

lemma cs_subset (g : ℂ → ℂ) (U Q : Set ℂ) : cs g U Q ⊆ {z ∈ U | g z ∈ Q} := connectedComponentIn_subset _ _

/-- The continued restriction has the filled Julia set of a restriction with larger source. -/
lemma Eqn.Kf_eq (M5 : McM511) (E : Eqn y U Q T W Ψ) {h : Tan U} (hh : h ∈ W) {g : ℂ → ℂ} {V' V : Set ℂ}
    (hg : QL g V' V) (hUV : U ⊆ V') (he : EqOn (fn h) g U) : Kf (fn h) (cs (fn h) U Q) = Kf g V' := by
  have h1 : EqOn (fn h) g (cs (fn h) U Q) := fun z hz => he (cs_subset _ _ _ hz).1
  rw [Kf_congr h1]
  exact M5 g V' V _ Q hg ((E.ql h hh).congr h1) fun z hz => hUV (cs_subset _ _ _ hz).1

lemma Eqn.zero_iff (M5 : McM511) (E : Eqn y U Q T W Ψ) {h : Tan U} (hh : h ∈ W) {g : ℂ → ℂ} {V' V : Set ℂ}
    (hg : QL g V' V) (hUV : U ⊆ V') (he : EqOn (fn h) g U) : Ψ h = 0 ↔ Cls y g V' := by
  have hK := E.Kf_eq M5 hh hg hUV he
  have hKU : Kf (fn h) (cs (fn h) U Q) ⊆ U := fun z hz => (cs_subset _ _ _ (Kf_subset hz)).1
  rw [E.zero h hh]
  exact ⟨fun h1 => h1.transfer hK.symm E.openU hKU he,
    fun h1 => h1.transfer hK E.openU (hK ▸ hKU) he.symm⟩

end

end

end HC
end MLC
