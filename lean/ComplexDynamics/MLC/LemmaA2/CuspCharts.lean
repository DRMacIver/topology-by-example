/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.Identity
public import MLC.NearNeutral

@[expose] public section

/-! # LemmaA2, Cusp Charts

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 21. The theory of cusp charts, from `MLC/Cusps.lean`

`cuspTheory` and `cuspLemmas` construct `CuspTheory` and prove `CuspLemmas` from `Cusp.Uniformization`. -/

section bridge
open Cusp (Uniformization CuspChart)
variable (hU : Uniformization)

lemma nontriv {E : Finset ℂ} (h : 2 ≤ E.card) : (E : Set ℂ).Nontrivial := by
  obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.1 (show 1 < E.card by omega)
  exact ⟨a, ha, b, hb, hab⟩

open Classical in
/-- A choice of cusp charts. -/
noncomputable def chi (E : Finset ℂ) (e : ℂ) : ℂ → ℂ := if h : ∃ q, CuspChart (E : Set ℂ) e q then h.choose else id

include hU in
lemma chi_chart {E : Finset ℂ} {e : ℂ} (hE : 2 ≤ E.card) (he : e ∈ E) : CuspChart (E : Set ℂ) e (chi E e) := by
  have h := hU.chart E E.finite_toSet (nontriv hE) e he
  rw [chi, dite_eq_left h]; exact h.choose_spec

/-- The hyperbolic geometry of `ℂ \ E`, from the uniformization theorem. -/
noncomputable def cuspTheory : CuspTheory where
  χ := chi
  lam E := Cusp.lam (E : Set ℂ)ᶜ
  diff E e hE he := (chi_chart hU hE he).diff
  zero E e hE he := (chi_chart hU hE he).zero
  omits E e hE he t ht ht0 := (chi_chart hU hE he).maps t ht ht0
  lift E e hE he x r hd t ht ht0 hx := by
    obtain ⟨F, h1, h2, h3, h4⟩ := (chi_chart hU hE he).cov.lift isOpen_ball (convex_ball x r) differentiableOn_id
      (fun y hy => disjoint_left.1 hd hy) hx ⟨ht, ht0⟩ rfl
    exact ⟨F, h1, fun y hy => (h2 hy).1, h4, h3⟩
  deriv_ne E e hE he t ht := by
    have h := chi_chart hU hE he
    by_cases h0 : t = 0
    · rw [h0]; exact h.deriv_ne
    · exact h.cov.deriv_ne ⟨ht, h0⟩ (h.maps t ht h0)
  mono E E' e hE he hEE := (chi_chart hU hE he).norm_deriv_le (chi_chart hU (hE.trans (Finset.card_le_card hEE)) (hEE he))
    (Finset.coe_subset.2 hEE) he
  lam_nonneg _ _ := Cusp.lam_nonneg _ _
  lam_cont E hE v hv := by
    obtain ⟨e, he⟩ : E.Nonempty := Finset.card_pos.1 (by omega)
    obtain ⟨P, hP, hPv⟩ := (chi_chart hU hE he).exists_univ (Cusp.isPathConnected_compl E.finite_toSet) hv
    have := (hP.lam_cont E.finite_toSet.isClosed.isOpen_compl (mem_ball_self one_pos)).1
    rw [hPv] at this; exact this.continuousWithinAt
  isometry E e hE he t ht ht0 := by
    rw [(chi_chart hU hE he).lam_mul E.finite_toSet.isClosed ht ht0, one_div ‖t‖, Real.log_inv]
  area E hE := hU.area E (nontriv hE)

lemma cuspTheory_R {E : Finset ℂ} {e : ℂ} (hE : 2 ≤ E.card) (he : e ∈ E) : (cuspTheory hU).R E e = Cusp.rad E e :=
  ((chi_chart hU hE he).rad_eq he).symm

lemma cuspTheory_cost {E E' : Finset ℂ} {e : ℂ} (hE : 2 ≤ E.card) (he : e ∈ E) (hEE : E ⊆ E') :
    (cuspTheory hU).cost E E' e = Cusp.cost E E' e := by
  rw [CuspTheory.cost, Cusp.cost, cuspTheory_R hU hE he, cuspTheory_R hU (hE.trans (Finset.card_le_card hEE)) (hEE he)]

lemma coe_preim (c : ℂ) (E : Finset ℂ) : (preim c E : Set ℂ) = Cusp.pre c E := by
  ext z; rw [Finset.mem_coe, mem_preim]; rfl

lemma card_preim {c : ℂ} {E : Finset ℂ} (hE : 2 ≤ E.card) : 2 ≤ (preim c E).card := by
  classical
  refine hE.trans ?_
  rw [preim]
  refine le_trans (le_of_eq ?_) (Finset.card_le_card Finset.subset_union_left)
  refine (Finset.card_image_of_injOn fun z _ w _ h => ?_).symm
  have h1 := Quad.rt_sq c z
  have h2 := Quad.rt_sq c w
  have h : Quad.rt c z = Quad.rt c w := h
  rw [h, h2] at h1; exact (sub_left_injective h1).symm

/-- A nonvanishing holomorphic function on the unit disk has a logarithm. -/
lemma exists_log {u : ℂ → ℂ} (hu : DifferentiableOn ℂ u (ball 0 1)) (h0 : ∀ z ∈ ball (0 : ℂ) 1, u z ≠ 0) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 1) ∧ ∀ z ∈ ball (0 : ℂ) 1, Complex.exp (g z) = u z := by
  have hd : DifferentiableOn ℂ (fun z => deriv u z / u z) (ball 0 1) := (hu.deriv isOpen_ball).div hu h0
  obtain ⟨g, hg⟩ := hd.isExactOn_ball
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have h1 : ∀ z ∈ ball (0 : ℂ) 1, HasDerivAt (fun z => Complex.exp (-g z) * u z) 0 z := fun z hz => by
    have e1 := (hg z hz).fun_neg.cexp.fun_mul (hu.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt
    convert e1 using 1
    have := h0 z hz
    field_simp; ring
  have h2 : ∀ z ∈ ball (0 : ℂ) 1, Complex.exp (-g z) * u z = Complex.exp (-g 0) * u 0 := fun z hz =>
    (convex_ball (0 : ℂ) 1).is_const_of_fderivWithin_eq_zero (𝕜 := ℂ) (fun w hw => (h1 w hw).differentiableAt.differentiableWithinAt)
      (fun w hw => by
        rw [fderivWithin_of_isOpen isOpen_ball hw]
        ext; simp [(h1 w hw).hasFDerivAt.fderiv]) hz h00
  refine ⟨fun z => g z + (Complex.log (u 0) - g 0), fun z hz => ((hg z hz).add_const _).differentiableAt.differentiableWithinAt,
    fun z hz => ?_⟩
  rw [Complex.exp_add, Complex.exp_sub, Complex.exp_log (h0 0 h00)]
  have h3 := h2 z hz
  rw [Complex.exp_neg, Complex.exp_neg] at h3
  have e1 := Complex.exp_ne_zero (g z)
  have e2 := Complex.exp_ne_zero (g 0)
  field_simp at h3 ⊢
  rw [← h3]

/-- The covering step at the critical point: `f` has local degree `2` there. -/
lemma rad_critical {c : ℂ} {F : Set ℂ} (hc : c ∈ F) {p q : ℂ → ℂ} (h : CuspChart (Cusp.pre c F) 0 p) (h' : CuspChart F c q) :
    Cusp.rad (Cusp.pre c F) 0 ^ 2 = Cusp.rad F c := by
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hcp : (0 : ℂ) ∈ Cusp.pre c F := by simpa [Cusp.pre] using hc
  rw [h.rad_eq hcp, h'.rad_eq hc]
  -- `q x = c + x u(x)`, `p x = x v(x)`
  set u := dslope q 0
  set v := dslope p 0
  have hu : DifferentiableOn ℂ u (ball 0 1) := (differentiableOn_dslope (isOpen_ball.mem_nhds h00)).2 h'.diff
  have hv : DifferentiableOn ℂ v (ball 0 1) := (differentiableOn_dslope (isOpen_ball.mem_nhds h00)).2 h.diff
  have hqu : ∀ x, q x = c + x * u x := fun x => by
    have := sub_smul_dslope q 0 x
    rw [h'.zero, sub_zero, smul_eq_mul] at this; rw [this]; ring
  have hpv : ∀ x, p x = x * v x := fun x => by
    have := sub_smul_dslope p 0 x
    rw [h.zero, sub_zero, sub_zero, smul_eq_mul] at this; exact this.symm
  have hu0 : u 0 = deriv q 0 := dslope_same _ _
  have hv0 : v 0 = deriv p 0 := dslope_same _ _
  refine le_antisymm ?_ ?_
  · obtain ⟨F₀, h1, h2, h3, h4, h5, h6, -, h8⟩ := h'.compare hc (f := fun t => p t ^ 2 + c) ((h.diff.pow 2).add_const _)
      (by simp [h.zero]) fun z hz hne hm => h.maps z hz hne hm
    set G := dslope F₀ 0
    have hG : DifferentiableOn ℂ G (ball 0 1) := (differentiableOn_dslope (isOpen_ball.mem_nhds h00)).2 h1
    have hFG : ∀ x, F₀ x = x * G x := fun x => by
      have := sub_smul_dslope F₀ 0 x
      rw [h5, sub_zero, sub_zero, smul_eq_mul] at this; exact this.symm
    have hd0 : deriv (fun t => p t ^ 2 + c) 0 = 0 := by
      have := ((h.hasDerivAt).fun_pow 2).add_const c
      rw [this.deriv, h.zero]; simp
    have hG0 : G 0 = 0 := by
      have e1 : G 0 = deriv F₀ 0 := dslope_same _ _
      rw [hd0] at h8
      rw [e1]; exact (mul_eq_zero.1 h8.symm).resolve_left h'.deriv_ne
    have hG1 : MapsTo G (ball 0 1) (closedBall 0 1) := fun x hx => by
      rw [mem_closedBall_zero_iff]
      by_cases hx0 : x = 0
      · rw [hx0, hG0]; simp
      · have e1 := h6 x hx
        rw [hFG, norm_mul] at e1
        exact le_of_mul_le_mul_left (by linarith) (norm_pos_iff.2 hx0)
    have hG2 : ∀ x ∈ ball (0 : ℂ) 1, ‖G x‖ ≤ ‖x‖ := fun x hx =>
      Complex.norm_le_norm_of_mapsTo_ball hG hG1 hG0 (mem_ball_zero_iff.1 hx)
    have key : ∀ x ∈ ball (0 : ℂ) 1, x ≠ 0 → ‖v x‖ ^ 2 ≤ ‖u (F₀ x)‖ := fun x hx hx0 => by
      have e1 := h4 x hx
      simp only [hqu, hpv] at e1
      have e2 : F₀ x * u (F₀ x) = x ^ 2 * v x ^ 2 := by linear_combination e1
      rw [hFG x] at e2
      have e3 := congrArg norm e2
      rw [← hFG x] at e3
      simp only [norm_mul, norm_pow] at e3
      have e4 := norm_pos_iff.2 hx0
      have e5 := hG2 x hx
      have e6 : ‖x‖ ^ 2 * ‖v x‖ ^ 2 ≤ ‖x‖ ^ 2 * ‖u (F₀ x)‖ := by
        rw [← e3, sq]
        refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
        rw [hFG x, norm_mul]
        exact mul_le_mul_of_nonneg_left e5 e4.le
      exact le_of_mul_le_mul_left e6 (by positivity)
    have c1 : ContinuousAt v 0 := (hv.differentiableAt (isOpen_ball.mem_nhds h00)).continuousAt
    have c2 : ContinuousAt F₀ 0 := (h1.differentiableAt (isOpen_ball.mem_nhds h00)).continuousAt
    have c3 : ContinuousAt u (F₀ 0) := by rw [h5]; exact (hu.differentiableAt (isOpen_ball.mem_nhds h00)).continuousAt
    have c4 := ContinuousAt.comp (f := F₀) (g := u) (x := (0 : ℂ)) c3 c2
    have l1 : Tendsto (fun x => ‖v x‖ ^ 2) (𝓝[≠] (0 : ℂ)) (𝓝 (‖v 0‖ ^ 2)) := (c1.norm.pow 2).tendsto.mono_left nhdsWithin_le_nhds
    have l2 : Tendsto (fun x => ‖u (F₀ x)‖) (𝓝[≠] (0 : ℂ)) (𝓝 ‖u (F₀ 0)‖) := c4.norm.tendsto.mono_left nhdsWithin_le_nhds
    have := le_of_tendsto_of_tendsto l1 l2 (by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (isOpen_ball.mem_nhds h00)] with x hx hx' using key x hx' hx)
    rwa [h5, hu0, hv0] at this
  · have hune : ∀ x ∈ ball (0 : ℂ) 1, u x ≠ 0 := fun x hx h0 => by
      by_cases hx0 : x = 0
      · rw [hx0, hu0] at h0; exact h'.deriv_ne h0
      · exact h'.maps x hx hx0 (by rw [hqu, h0]; simpa using hc)
    obtain ⟨g, hg, hgu⟩ := exists_log hu hune
    have hsq : ∀ s ∈ ball (0 : ℂ) 1, s ^ 2 ∈ ball (0 : ℂ) 1 := fun s hs => by
      rw [mem_ball_zero_iff] at *; rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hs two_ne_zero
    set k : ℂ → ℂ := fun s => s * Complex.exp (g (s ^ 2) / 2)
    have hk : ∀ s ∈ ball (0 : ℂ) 1, k s ^ 2 + c = q (s ^ 2) := fun s hs => by
      simp only [k]
      rw [hqu, ← hgu _ (hsq s hs), mul_pow, ← Complex.exp_natCast_mul]
      push_cast; ring_nf
    have hkd : DifferentiableOn ℂ k (ball 0 1) :=
      differentiableOn_id.mul ((hg.comp (differentiableOn_id.pow 2) hsq).div_const 2).cexp
    obtain ⟨H, -, -, -, -, -, -, h7, h8⟩ := h.compare hcp hkd (by simp [k]) fun z hz hne hm => by
      have : k z ^ 2 + c ∈ F := hm
      rw [hk z hz] at this
      exact h'.maps _ (hsq z hz) (pow_ne_zero 2 hne) this
    have hk0 : ‖deriv k 0‖ ^ 2 = ‖deriv q 0‖ := by
      have e1 : DifferentiableAt ℂ (fun s : ℂ => Complex.exp (g (s ^ 2) / 2)) 0 :=
        ((hg.comp (differentiableOn_id.pow 2) hsq).div_const 2).cexp.differentiableAt (isOpen_ball.mem_nhds h00)
      have e2 := (hasDerivAt_id' (0 : ℂ)).fun_mul e1.hasDerivAt
      have e3 : deriv k 0 = Complex.exp (g 0 / 2) := by
        have : HasDerivAt k _ 0 := e2
        rw [this.deriv]; simp
      rw [e3, ← norm_pow, ← Complex.exp_natCast_mul, ← hu0, ← hgu 0 h00]
      push_cast; ring_nf
    rw [← hk0, h8, norm_mul]
    have := norm_nonneg (deriv p 0)
    have := norm_nonneg (deriv H 0)
    exact pow_le_pow_left₀ (by positivity) (mul_le_of_le_one_right (norm_nonneg _) h7) 2

end bridge

section bridge
open Cusp (Uniformization CuspChart)

lemma sum_range_zmod {p : ℕ} [NeZero p] (F : ZMod p → ℝ) : ∑ i ∈ Finset.range p, F (i : ZMod p) = ∑ i, F i := by
  rw [Finset.sum_range fun k : ℕ => F (k : ZMod p)]
  refine Fintype.sum_bijective (fun k : Fin p => ((k : ℕ) : ZMod p)) ?_ _ _ fun _ => rfl
  rw [Fintype.bijective_iff_injective_and_card]
  refine ⟨fun x y h => ?_, by simp [ZMod.card]⟩
  rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt x.2, Nat.mod_eq_of_lt y.2] at h
  exact Fin.ext h

section one
variable {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p)

lemma coe_orb : (Cusp.orb p (fun i => B.b i) : Set ℂ) = pts B := by
  ext z
  simp only [Cusp.orb, Finset.coe_image, Finset.coe_range, pts]
  constructor
  · rintro ⟨i, -, rfl⟩; exact mem_range_self _
  · rintro ⟨i, rfl⟩
    exact ⟨i.val, ZMod.val_lt i, by simp⟩

/-- The hypotheses of [Jas26d, Section 3] for the cycle and the one added point `V = {c}`. -/
lemma added_c (hp : 2 ≤ p) (_h0 : B.mult ≠ 0) (hc : c ∉ pts B) : Cusp.Added c (fun i => B.b i) (pts B) {c} where
  fin := pts_finite B
  nontriv := by rw [← coe_bfin]; exact nontriv (by rw [card_bfin]; exact hp)
  finV := finite_singleton c
  disj := disjoint_singleton_right.2 hc
  cycle i := mem_range_self _
  image := by
    rintro _ ⟨i, rfl⟩
    exact Or.inl ⟨i + 1, B.step i⟩
  crit := Or.inr rfl

/-- (2.3) and (2.4): the sum of the costs of `c` and of the full preimage. -/
lemma cost_sum (hU : Uniformization) : ∃ C₂ : ℝ, 0 ≤ C₂ ∧ ∀ (c : ℂ) (p : ℕ) [NeZero p] (B : Cycle c p) (K : ℝ), 2 ≤ p →
    B.mult ≠ 0 → 1 ≤ K → RatioLe B K → c ∉ pts B ∧
    ∑ i, (Cusp.cost (pts B) (pts B ∪ {c}) (B.b i) + Cusp.cost (pts B) (Cusp.pre c (pts B ∪ {c})) (B.b i)) ≤
      Real.log ‖B.mult‖ + 4 * Real.log K + 2 * C₂ := by
  obtain ⟨C₂, hC₂, h24⟩ := Cusp.lemma_2_4_b hU
  refine ⟨C₂, hC₂, fun c p _ B K hp h0 hK ⟨i₀, k₀, hne, hlow, hk⟩ => ?_⟩
  have hb0 := B.b_ne h0
  set B' := B.shift i₀
  have hB' : ∀ i, B'.b i = B.b (i + i₀) := fun i => rfl
  have hpts : pts B' = pts B := B.shift_range i₀
  have hm' : B'.mult = B.mult := B.shift_mult i₀
  have hC := Quad.seq_cycle B'
  obtain ⟨j, hj, hmin⟩ := Finset.exists_min_image (Finset.Ico 1 p) (fun j : ℕ => ‖B'.b j‖) ⟨1, by simp; omega⟩
  rw [Finset.mem_Ico] at hj
  have h00 : B'.b ((0 : ℕ) : ZMod p) = B.b i₀ := by rw [hB']; simp
  have hmod : Cusp.Moduli p (fun i => B'.b i) ‖B'.b j‖ :=
    ⟨by simp only [h00]; exact hb0 _, fun i => by simp only [h00]; exact hlow _, ⟨j, by omega, hj.2, rfl⟩,
      fun i h1 h2 => hmin i (by rw [Finset.mem_Ico]; omega)⟩
  have hr : ‖B'.b j‖ ≤ K * ‖B.b i₀‖ := by
    refine le_trans ?_ hk
    have e1 : (k₀ - i₀).val < p := ZMod.val_lt _
    have e2 : (k₀ - i₀).val ≠ 0 := fun h => hne (sub_eq_zero.1 ((ZMod.val_eq_zero _).1 h)).symm
    have := hmin (k₀ - i₀).val (by rw [Finset.mem_Ico]; omega)
    simpa [hB'] using this
  have hr0 : 0 < ‖B.b i₀‖ := norm_pos_iff.2 (hb0 _)
  have hlog : Real.log (‖B'.b j‖ / ‖B.b i₀‖) ≤ Real.log K := by
    refine Real.log_le_log (div_pos (norm_pos_iff.2 (B'.b_ne (by rwa [hm']) _)) hr0) ?_
    rwa [div_le_iff₀ hr0]
  have hcB : c ∉ pts B := by
    have := (Cusp.lemma_2_4_b_sets hC hmod).1
    rwa [← Finset.mem_coe, coe_orb, hpts] at this
  refine ⟨hcB, ?_⟩
  have h1 := (h24 c p _ _ hC hp hmod).1
  have h2 := (Cusp.lemma_2_4_a hU hC (fun i => B'.b_ne (by rwa [hm']) _) (added_c B' hp (by rwa [hm']) (by rwa [hpts]))).2.2.2
  rw [Quad.seq_mult, hm', hpts] at h2
  rw [coe_orb, hpts] at h1
  simp only [h00] at h1
  have s1 := sum_range_zmod (p := p) fun i => Cusp.cost (pts B) (pts B ∪ {c}) (B'.b i)
  have s2 := sum_range_zmod (p := p) fun i => Cusp.cost (pts B) (Cusp.pre c (pts B ∪ {c})) (B'.b i)
  rw [s1] at h1 h2
  rw [s2] at h2
  have t1 : ∑ i, Cusp.cost (pts B) (pts B ∪ {c}) (B'.b i) = ∑ i, Cusp.cost (pts B) (pts B ∪ {c}) (B.b i) :=
    _root_.Equiv.sum_comp (_root_.Equiv.addRight i₀) fun i => Cusp.cost (pts B) (pts B ∪ {c}) (B.b i)
  have t2 : ∑ i, Cusp.cost (pts B) (Cusp.pre c (pts B ∪ {c})) (B'.b i) =
      ∑ i, Cusp.cost (pts B) (Cusp.pre c (pts B ∪ {c})) (B.b i) :=
    _root_.Equiv.sum_comp (_root_.Equiv.addRight i₀) fun i => Cusp.cost (pts B) (Cusp.pre c (pts B ∪ {c})) (B.b i)
  rw [t1] at h1 h2
  rw [t2] at h2
  rw [Finset.sum_add_distrib, h2]
  linarith

end one

lemma abs_log_le {x : ℝ} (h : |x - 1| ≤ 1 / 2) : |Real.log x| ≤ 2 * |x - 1| := by
  obtain ⟨h1, h2⟩ := abs_le.1 h
  have hx : 0 < x := by linarith
  have h3 := Real.log_le_sub_one_of_pos hx
  have h4 := Real.log_le_sub_one_of_pos (inv_pos.2 hx)
  rw [Real.log_inv] at h4
  have h5 : x⁻¹ - 1 ≤ 2 * |x - 1| := by
    have e1 : x⁻¹ - 1 = (1 - x) / x := by field_simp
    rw [e1, div_le_iff₀ hx]
    have e2 : 1 - x ≤ |x - 1| := by rw [abs_sub_comm]; exact le_abs_self _
    have e3 := abs_nonneg (x - 1)
    nlinarith
  have h6 := le_abs_self (x - 1)
  exact abs_le.2 ⟨by linarith, by linarith [abs_nonneg (x - 1)]⟩

/-- **Sections 2 and 3 of [Jas26d], in the form used here**, from `Cusp.Uniformization`. -/
theorem cuspLemmas (hU : Uniformization) : CuspLemmas (cuspTheory hU) := by
  classical
  have hsum1 : ∀ {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p), 2 ≤ p →
      ∑ i, ((cuspTheory hU).cost (bfin B) (insert c (bfin B)) (B.b i) +
        (cuspTheory hU).cost (bfin B) (preim c (insert c (bfin B))) (B.b i)) =
      ∑ i, (Cusp.cost (pts B) (pts B ∪ {c}) (B.b i) + Cusp.cost (pts B) (Cusp.pre c (pts B ∪ {c})) (B.b i)) :=
    fun {c p} _ B hp => Finset.sum_congr rfl fun i _ => by
      have h1 : 2 ≤ (bfin B).card := by rw [card_bfin]; exact hp
      have h2 : B.b i ∈ bfin B := (mem_bfin B).2 (mem_range_self i)
      have h3 : bfin B ⊆ preim c (insert c (bfin B)) := fun z hz => by
        rw [mem_preim]
        obtain ⟨k, rfl⟩ := (mem_bfin B).1 hz
        exact Finset.mem_insert_of_mem ((mem_bfin B).2 ⟨k + 1, B.step k⟩)
      rw [cuspTheory_cost hU h1 h2 (Finset.subset_insert _ _), cuspTheory_cost hU h1 h2 h3, coe_preim, Finset.coe_insert,
        coe_bfin, union_singleton]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨max Cusp.C₀ 1, Cusp.u₀, le_max_right _ _, ?_, ?_, fun E e hE he => ?_⟩
    · exact Cusp.u₀_pos hU
    · exact (Cusp.u₀_le hU).trans_lt (by norm_num)
    · have h := chi_chart hU hE he
      obtain ⟨h1, h2⟩ := Cusp.lemma_2_1_a hU E.finite_toSet (nontriv hE) he
      obtain ⟨h3, h4⟩ := h.lemma_2_1_b hU E.finite_toSet (nontriv hE) he
      rw [cuspTheory_R hU hE he]
      exact ⟨h1, h2.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (Cusp.spacing_nonneg _ _)), h3, h4⟩
  · obtain ⟨C₁, hC₁, h⟩ := Cusp.lemma_2_2_b hU
    refine ⟨max C₁ (Real.log Cusp.C₀), hC₁.trans (le_max_left _ _), fun E v e' hE hv he' hmin => ⟨?_, ?_⟩⟩
    · refine le_trans (le_of_eq (Finset.sum_congr rfl fun e he => ?_)) ((h E (nontriv hE) v hv e' he' hmin).trans (le_max_left _ _))
      rw [cuspTheory_cost hU hE (Finset.mem_of_mem_erase he) (Finset.subset_insert _ _), Finset.coe_insert]
    · rw [cuspTheory_cost hU hE he' (Finset.subset_insert _ _), Finset.coe_insert]
      refine (Cusp.lemma_2_2_c hU E.finite_toSet (nontriv hE) he' (by exact_mod_cast hv)).trans ?_
      exact add_le_add (le_of_eq rfl) (le_max_right _ _)
  · intro a ha ha1
    obtain ⟨C, k, h1, h2, h3⟩ := Cusp.lemma_2_3 hU ha ha1
    exact ⟨C, k, h1, h2, fun E e hE he t ht => h3 E E.finite_toSet (nontriv hE) e he _ (chi_chart hU hE he) t ht⟩
  · intro c E hE hc z hz hzE
    have h1 : z ∈ preim c E := mem_preim.2 hzE
    rw [cuspTheory_R hU (card_preim hE) h1, cuspTheory_R hU hE hzE, coe_preim]
    obtain ⟨ζ, -, -, h2⟩ := Cusp.covering_step (F := (E : Set ℂ)) (by exact_mod_cast hc) hz (by exact_mod_cast hzE)
      (by rw [← coe_preim]; exact chi_chart hU (card_preim hE) h1) (chi_chart hU hE hzE)
    exact h2
  · intro c E hE hc
    have h1 : (0 : ℂ) ∈ preim c E := mem_preim.2 (by simpa [Quad.f_eq] using hc)
    rw [cuspTheory_R hU (card_preim hE) h1, cuspTheory_R hU hE hc, coe_preim]
    exact rad_critical (by exact_mod_cast hc) (by rw [← coe_preim]; exact chi_chart hU (card_preim hE) h1) (chi_chart hU hE hc)
  · obtain ⟨C₂, -, h⟩ := cost_sum hU
    exact ⟨C₂, fun c p _ B K hp h0 hK hL => by rw [hsum1 B hp]; exact (h c p B K hp h0 hK hL).2⟩
  · intro K hK
    obtain ⟨C₂, hC₂, h⟩ := cost_sum hU
    obtain ⟨ρ₀, C, h1, h2, h3, h25⟩ := Cusp.lemma_2_5 hU (S := Real.log 2 + 4 * Real.log K + 2 * C₂) (by
      have := Real.log_nonneg hK
      have := Real.log_nonneg (show (1 : ℝ) ≤ 2 by norm_num)
      positivity)
    refine ⟨ρ₀, C, h1, h2, h3, fun c p _ B hp h0 hm hL => ?_⟩
    obtain ⟨hcB, hS⟩ := h c p B K hp h0 hK hL
    have hS' := hS.trans (show _ ≤ Real.log 2 + 4 * Real.log K + 2 * C₂ by
      have := Real.log_le_log (norm_pos_iff.2 h0) hm; linarith)
    rw [← sum_range_zmod fun i => Cusp.cost (pts B) (pts B ∪ {c}) (B.b i) +
      Cusp.cost (pts B) (Cusp.pre c (pts B ∪ {c})) (B.b i)] at hS'
    have hcard : 2 ≤ (bfin B).card := by rw [card_bfin]; exact hp
    have key := h25 c p (fun i => B.b i) (pts B) {c} (chi (bfin B)) (Quad.seq_cycle B) (fun i => B.b_ne h0 _)
      (added_c B hp h0 hcB) (fun i => by rw [← coe_bfin]; exact chi_chart hU hcard ((mem_bfin B).2 (mem_range_self _))) hS'
    have hcast : ∀ m l : ℕ, B.b ((m + l : ℕ) : ZMod p) = pt B (m + l) := fun m l => rfl
    refine ⟨fun m l hl1 hl2 => (key m l hl1 hl2).1.inj, fun m l hl1 hl2 z hz => ⟨(key m l hl1 hl2).1.maps' hz,
      (key m l hl1 hl2).1.bound z hz⟩, fun m l hl1 hl2 => ?_⟩
    obtain ⟨J, hJ, hJb, hJi⟩ := (key m l hl1 hl2).2
    exact ⟨J, hJ.diff, hJ.inj, hJb, fun w hw => ⟨hJi w hw, hJ.maps' hw, hJ.bound w hw⟩⟩
  · intro ε hε
    obtain ⟨a, h1, h2, h3⟩ := Cusp.prop_3_2_quant hU hε
    refine ⟨a, h1, h2, fun E S v hE hS hv hun => ?_⟩
    refine le_trans (le_of_eq (Finset.sum_congr rfl fun e he => ?_)) (h3 E S (nontriv hE) hS v hv fun e he q hq t ht hqt => ?_)
    · rw [cuspTheory_cost hU hE (hS he) (Finset.subset_insert _ _), Finset.coe_insert]
    · -- charts agree up to a rotation
      have hc := chi_chart hU hE (hS he)
      obtain ⟨F, -, -, -, hF, -, hF1, -⟩ := hc.compare (by exact_mod_cast hS he) hq.diff hq.zero hq.maps
      have ht1 : t ∈ ball (0 : ℂ) 1 := ball_subset_ball h2.le ht
      exact hun e he (F t) ((hF1 t ht1).trans_lt (mem_ball_zero_iff.1 ht)) ((hF t ht1).trans hqt)
  · intro h ε hh hh1 hε
    obtain ⟨δ, hδ, key⟩ := Cusp.prop_3_4_quant hU hh hh1 hε
    refine ⟨min (1 / 2) (δ / 2), by positivity, fun c p _ B E E' hp hm hBE hEE hc hE' hcost => ?_⟩
    have m1 : min (1 / 2) (δ / 2) ≤ 1 / 2 := min_le_left _ _
    have m2 : min (1 / 2) (δ / 2) ≤ δ / 2 := min_le_right _ _
    have h0 : B.mult ≠ 0 := fun h => by rw [h] at hm; norm_num at hm
    have hE2 : 2 ≤ E.card := hp.trans ((card_bfin B).symm.le.trans (Finset.card_le_card hBE))
    have hun : (E : Set ℂ) ∪ ((E' : Set ℂ) \ E) = E' := union_sdiff_cancel (by exact_mod_cast hEE)
    have hbE : ∀ i, B.b i ∈ E := fun i => hBE ((mem_bfin B).2 (mem_range_self i))
    have hadd : Cusp.Added c (fun i => B.b i) (E : Set ℂ) ((E' : Set ℂ) \ E) :=
      ⟨E.finite_toSet, nontriv hE2, E'.finite_toSet.sdiff, disjoint_sdiff_right, fun i => hbE _,
        fun z hz => by rw [hun]; exact hE' z hz, by rw [hun]; exact hc⟩
    have hk := (key c p (fun i => B.b i) E ((E' : Set ℂ) \ E) (chi E) (Quad.seq_cycle B) (fun i => B.b_ne h0 _) hadd
      (fun i => chi_chart hU hE2 (hbE _)) (by
        rw [hun, sum_range_zmod fun i => Cusp.cost (E : Set ℂ) E' (B.b i)]
        refine le_trans (le_of_eq (Finset.sum_congr rfl fun i _ => (cuspTheory_cost hU hE2 (hbE i) hEE).symm)) ?_
        linarith) (by
        rw [Quad.seq_mult]
        have := abs_log_le (hm.le.trans m1)
        linarith)).2
    intro m l hl1 hl2
    have := hk m l hl1 hl2
    rwa [Quad.seq_mult] at this

/-- **Lemma A.2 (identity lemma)** from textbook facts only: uniformization with Gauss-Bonnet, Schottky's theorem, and
the Riemann mapping theorem. -/
theorem lemma_A_2 (hU : Uniformization) (hS : Near.Schottky) (RM : RiemannMapping)
    {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ} (hp : ∀ n, 2 ≤ p n)
    (hμ : Tendsto (fun n => (B n).mult) atTop (𝓝 1)) {K : ℝ} (hL : ∀ n, RatioLe (B n) K)
    (hj : ∀ n, ell (B n) (j n) ≠ 0) (hcl : ∀ n, Closest (B n) (j n))
    (hG : ∃ r > 0, ∀ ε > 0, ∀ᶠ n in atTop, ∀ x ∈ ball (0 : ℂ) r, ‖GG (B n) (j n) x - x‖ ≤ ε) :
    ToId atTop (fun n => GG (B n) (j n)) ∧ PartB atTop B j ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ (S : Set ℂ) (η : ℂ → ℂ), PartC atTop (fun n => B (φ n)) (fun n => j (φ n)) S η :=
  identity_lemma (cuspLemmas hU) hS RM hp hμ hL hj hcl hG

end bridge

end MLC.Ident
