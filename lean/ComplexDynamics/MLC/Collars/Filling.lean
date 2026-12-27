/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.FirstVariation
public import MLC.Loop
public import MLC.MovingC
public import MLC.Sides
public import Mathlib.Analysis.InnerProductSpace.Calculus
public import Mathlib.Analysis.Normed.Algebra.GelfandFormula
public import Mathlib.Analysis.Normed.Algebra.Spectrum
public import Mathlib.Topology.ContinuousMap.Units

@[expose] public section

/-! # Collars, Filling

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near

/-! ## The filled curve -/

/-- `Γ` together with the bounded components of its complement: the closed inside of `Γ`. -/
def fill (Γ : Set ℂ) : Set ℂ := {z | Bornology.IsBounded (connectedComponentIn Γᶜ z)}

lemma subset_fill (Γ : Set ℂ) : Γ ⊆ fill Γ := fun z hz => by
  rw [fill, mem_ofPred_eq, connectedComponentIn_eq_empty (by simpa using hz)]
  exact Bornology.isBounded_empty

lemma fill_conn {Γ S : Set ℂ} (hS : IsPreconnected S) (hd : S ⊆ Γᶜ) {z : ℂ} (hz : z ∈ S) (h : z ∈ fill Γ) :
    S ⊆ fill Γ := fun y hy => by
  have h1 := hS.subset_connectedComponentIn hz hd hy
  rw [fill, mem_ofPred_eq, ← connectedComponentIn_eq h1]; exact h

lemma fill_mono {Γ Γ' : Set ℂ} (h : Γ ⊆ fill Γ') : fill Γ ⊆ fill Γ' := fun z hz => by
  by_contra hcon
  have hz' : z ∈ Γ'ᶜ := fun h0 => hcon (subset_fill _ h0)
  have h1 : connectedComponentIn Γ'ᶜ z ⊆ Γᶜ := fun y hy hyΓ => by
    refine hcon ?_
    have h2 := h hyΓ
    rw [fill, mem_ofPred_eq, ← connectedComponentIn_eq hy] at h2; exact h2
  have hz2 : Bornology.IsBounded (connectedComponentIn Γᶜ z) := hz
  exact hcon (hz2.subset
    (isPreconnected_connectedComponentIn.subset_connectedComponentIn (mem_connectedComponentIn hz') h1))

lemma not_isBounded_compl_closedBall (a : ℂ) (r : ℝ) : ¬ Bornology.IsBounded (closedBall a r)ᶜ := fun h => by
  have h1 := h.union (isBounded_closedBall (x := a) (r := r))
  rw [compl_union_self] at h1
  exact NormedSpace.unbounded_univ ℝ ℂ h1

lemma fill_ball {Γ : Set ℂ} {a : ℂ} {r : ℝ} (h : Γ ⊆ closedBall a r) : fill Γ ⊆ closedBall a r := fun z hz => by
  by_contra hcon
  have hz2 : Bornology.IsBounded (connectedComponentIn Γᶜ z) := hz
  exact not_isBounded_compl_closedBall a r (hz2.subset
    ((Sides.compl_closedBall a r).isPreconnected.subset_connectedComponentIn hcon (compl_subset_compl.2 h)))

lemma isClosed_fill {Γ : Set ℂ} (hΓ : IsClosed Γ) : IsClosed (fill Γ) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  have hz' : z ∈ Γᶜ := fun h0 => hz (subset_fill _ h0)
  filter_upwards [(hΓ.isOpen_compl.connectedComponentIn (x := z)).mem_nhds (mem_connectedComponentIn hz')] with y hy h
  rw [fill, mem_ofPred_eq, ← connectedComponentIn_eq hy] at h; exact hz h

lemma isCompact_fill {Γ : Set ℂ} (hΓ : IsCompact Γ) : IsCompact (fill Γ) := by
  obtain ⟨r, hr⟩ := hΓ.isBounded.subset_closedBall 0
  exact (isCompact_closedBall (0 : ℂ) r).of_isClosed_subset (isClosed_fill hΓ.isClosed) (fill_ball hr)

/-- the frontier of a component of the complement lies on `Γ` -/
lemma frontier_comp {Γ : Set ℂ} (hΓ : IsClosed Γ) (z : ℂ) : frontier (connectedComponentIn Γᶜ z) ⊆ Γ := fun y hy => by
  by_contra hcon
  have ho : IsOpen (connectedComponentIn Γᶜ y) := hΓ.isOpen_compl.connectedComponentIn
  obtain ⟨x, hx1, hx2⟩ := mem_closure_iff.1 hy.1 _ ho (mem_connectedComponentIn hcon)
  have h1 := connectedComponentIn_eq hx1
  have h2 := connectedComponentIn_eq hx2
  have hyz : y ∈ connectedComponentIn Γᶜ z := by rw [h2, ← h1]; exact mem_connectedComponentIn hcon
  have ho' : IsOpen (connectedComponentIn Γᶜ z) := hΓ.isOpen_compl.connectedComponentIn
  rw [ho'.frontier_eq] at hy
  exact hy.2 hyz

/-- a component of the complement of a nonempty closed set comes close to the set -/
lemma exists_frontier {Γ : Set ℂ} (hΓ : IsClosed Γ) (hne : Γ.Nonempty) {z : ℂ} (hz : z ∉ Γ) :
    ∃ p ∈ Γ, p ∈ closure (connectedComponentIn Γᶜ z) := by
  have h1 : (frontier (connectedComponentIn Γᶜ z)).Nonempty := by
    rw [← ne_empty_iff_nonempty, Ne, ← isClopen_iff_frontier_eq_empty]
    intro hc
    rcases isClopen_iff.1 hc with h | h
    · have := mem_connectedComponentIn (F := Γᶜ) (x := z) hz
      rw [h] at this; exact this
    · obtain ⟨y, hy⟩ := hne
      have : y ∈ connectedComponentIn Γᶜ z := by rw [h]; trivial
      exact connectedComponentIn_subset _ _ this hy
  obtain ⟨p, hp⟩ := h1
  exact ⟨p, frontier_comp hΓ z hp, hp.1⟩

/-- **Images of filled curves**: this replaces the argument principle in Lemma 17.2(c). -/
lemma fill_map {G : ℂ → ℂ} (hG : Differentiable ℂ G) (hnc : ¬ ∃ w, ∀ z, G z = w) {Γ : Set ℂ} (hΓ : IsCompact Γ) :
    G '' fill Γ ⊆ fill (G '' Γ) := by
  rintro _ ⟨z, hz, rfl⟩
  by_contra hcon
  have hzΓ : z ∉ Γ := fun h => hcon (subset_fill _ (mem_image_of_mem _ h))
  have hopen : IsOpenMap G := by
    rcases AnalyticOnNhd.is_constant_or_isOpenMap (g := G) (fun x _ => hG.analyticAt x) with h | h
    · exact absurd h hnc
    · exact h
  set U := connectedComponentIn Γᶜ z
  set O := connectedComponentIn (G '' Γ)ᶜ (G z)
  have hO : IsOpen O := (hΓ.image hG.continuous).isClosed.isOpen_compl.connectedComponentIn
  have hzO : G z ∈ O := mem_connectedComponentIn fun h => hcon (subset_fill _ h)
  have hUo : IsOpen U := hΓ.isClosed.isOpen_compl.connectedComponentIn
  have hK : IsCompact (closure U) := Bornology.IsBounded.isCompact_closure hz
  have hcl : closure U ⊆ U ∪ Γ := fun y hy => by
    by_cases h : y ∈ U
    · exact Or.inl h
    · exact Or.inr (frontier_comp hΓ.isClosed z ⟨hy, by rwa [hUo.interior_eq]⟩)
  have hsub : O ⊆ G '' closure U := by
    refine (isPreconnected_connectedComponentIn (F := (G '' Γ)ᶜ) (x := G z)).subset_of_closure_inter_subset
      (u := G '' U) (hopen _ hUo) ⟨G z, hzO, mem_image_of_mem _ (mem_connectedComponentIn hzΓ)⟩ ?_ |>.trans
      (image_mono subset_closure)
    rintro y ⟨hy1, hy2⟩
    have h1 : y ∈ G '' closure U := closure_minimal (image_mono subset_closure) (hK.image hG.continuous).isClosed hy1
    obtain ⟨x, hx, rfl⟩ := h1
    rcases hcl hx with h | h
    · exact mem_image_of_mem _ h
    · exact absurd (mem_image_of_mem G h) (connectedComponentIn_subset _ _ hy2)
  exact hcon ((hK.image hG.continuous).isBounded.subset hsub)

/-! ## The two sides of a curve -/

/-! ## A zero inside a curve -/

lemma exists_antideriv (P : Polynomial ℂ) : ∃ Q : Polynomial ℂ, Polynomial.derivative Q = P := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨p', hp⟩ := hp
    obtain ⟨q', hq⟩ := hq
    exact ⟨p' + q', by rw [Polynomial.derivative_add, hp, hq]⟩
  | monomial n a =>
    refine ⟨Polynomial.monomial (n + 1) (a / (n + 1)), ?_⟩
    have : (n + 1 : ℂ) ≠ 0 := by exact_mod_cast n.succ_ne_zero
    rw [Polynomial.derivative_monomial]; simp only [Nat.add_sub_cancel]; congr 1; push_cast; field_simp

/-- a polynomial without zeros in the filled curve has an approximate inverse that is a polynomial (Runge) -/
lemma exists_approx_inv {Γ : Set ℂ} (hΓ : IsCompact Γ) (hne : Γ.Nonempty) {g : Polynomial ℂ}
    (hg : ∀ z ∈ fill Γ, g.eval z ≠ 0) : ∃ P : Polynomial ℂ, ∀ z ∈ Γ, ‖P.eval z * g.eval z - 1‖ ≤ 1 / 2 := by
  have : CompactSpace Γ := isCompact_iff_compactSpace.1 hΓ
  have : Nonempty Γ := hne.to_subtype
  let x : C(Γ, ℂ) := ⟨fun z => z, continuous_subtypeVal⟩
  let S := (Algebra.adjoin ℂ {x}).topologicalClosure
  have hSc : IsClosed (S : Set C(Γ, ℂ)) := Subalgebra.isClosed_topologicalClosure _
  have : IsClosed (S : Set C(Γ, ℂ)) := hSc
  have : CompleteSpace S := hSc.completeSpace_coe
  let xS : S := ⟨x, Subalgebra.le_topologicalClosure _ (Algebra.self_mem_adjoin_singleton ℂ x)⟩
  have hspec : spectrum ℂ x = Γ := by
    rw [ContinuousMap.spectrum_eq_range]; exact Subtype.range_coe
  have h1 : ∀ q ∈ spectrum ℂ xS, q ∈ fill Γ := fun q hq => by
    have := Subalgebra.isBounded_connectedComponentIn_spectrum_compl S xS hq
    rwa [show ((xS : S) : C(Γ, ℂ)) = x from rfl, hspec] at this
  have h2 : IsUnit (Polynomial.aeval xS g) := by
    rw [← spectrum.zero_notMem_iff ℂ, spectrum.map_polynomial_aeval_of_nonempty xS g (spectrum.nonempty xS)]
    rintro ⟨q, hq, hq0⟩
    exact hg q (h1 q hq) hq0
  obtain ⟨b, hb⟩ := h2.exists_left_inv
  have hbS : (b : C(Γ, ℂ)) ∈ closure ((Algebra.adjoin ℂ {x} : Subalgebra ℂ C(Γ, ℂ)) : Set C(Γ, ℂ)) := by
    rw [← Subalgebra.topologicalClosure_coe]; exact b.2
  let G : C(Γ, ℂ) := Polynomial.aeval x g
  have hbG : (b : C(Γ, ℂ)) * G = 1 := by
    have := congrArg (Subtype.val) hb
    have e : ((Polynomial.aeval xS g : S) : C(Γ, ℂ)) = G := (Polynomial.aeval_algHom_apply S.val xS g).symm
    rwa [MulMemClass.coe_mul, e] at this
  obtain ⟨y, hy, hby⟩ := Metric.mem_closure_iff.1 hbS (1 / (2 * (‖G‖ + 1))) (by positivity)
  rw [SetLike.mem_coe, Algebra.adjoin_singleton_eq_range_aeval] at hy
  obtain ⟨P, rfl⟩ := hy
  have hev : ∀ (Q : Polynomial ℂ) (z : Γ), (Polynomial.aeval x Q : C(Γ, ℂ)) z = Q.eval (z : ℂ) := fun Q z => by
    have := (Polynomial.aeval_algHom_apply (ContinuousMap.evalAlgHom ℂ ℂ z) x Q)
    rw [show (ContinuousMap.evalAlgHom ℂ ℂ z) x = (z : ℂ) from rfl] at this
    rw [show (Polynomial.aeval x Q : C(Γ, ℂ)) z = (ContinuousMap.evalAlgHom ℂ ℂ z) (Polynomial.aeval x Q) from rfl, ← this]
    simp
  refine ⟨P, fun z hz => ?_⟩
  have h3 := congrArg (fun φ : C(Γ, ℂ) => φ ⟨z, hz⟩) hbG
  simp only [ContinuousMap.mul_apply, ContinuousMap.one_apply] at h3
  have h4 : ‖(b : C(Γ, ℂ)) ⟨z, hz⟩ - P.eval z‖ ≤ 1 / (2 * (‖G‖ + 1)) := by
    have := (ContinuousMap.norm_coe_le_norm ((b : C(Γ, ℂ)) - Polynomial.aeval x P) ⟨z, hz⟩)
    rw [ContinuousMap.sub_apply, hev] at this
    rw [dist_eq_norm_sub] at hby
    exact this.trans hby.le
  have h5 : ‖G ⟨z, hz⟩‖ ≤ ‖G‖ := ContinuousMap.norm_coe_le_norm G ⟨z, hz⟩
  have h6 : G ⟨z, hz⟩ = g.eval z := hev g ⟨z, hz⟩
  rw [h6] at h3 h5
  rw [← h3, show P.eval z * g.eval z - (b : C(Γ, ℂ)) ⟨z, hz⟩ * g.eval z
    = -(((b : C(Γ, ℂ)) ⟨z, hz⟩ - P.eval z) * g.eval z) by ring, norm_neg, norm_mul]
  calc _ ≤ 1 / (2 * (‖G‖ + 1)) * ‖G‖ := by gcongr
    _ ≤ 1 / 2 := by
      rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by norm_num)]; linarith

/-- **A transversal field has a zero inside.** If `-g` points into the filled curve along `Γ`, then the polynomial `g` has a
zero in the filled curve. This replaces the winding number in Lemma 17.1(a). -/
lemma exists_zero_fill {Γ : Set ℂ} (hΓ : IsCompact Γ) (hne : Γ.Nonempty) (g : Polynomial ℂ)
    (hin : ∀ z ∈ Γ, ∀ᶠ t : ℝ in 𝓝[>] 0, z - t * g.eval z ∈ fill Γ) : ∃ z ∈ fill Γ, g.eval z = 0 := by
  by_contra hcon
  push Not at hcon
  obtain ⟨P, hP⟩ := exists_approx_inv hΓ hne hcon
  obtain ⟨Q, hQ⟩ := exists_antideriv P
  have hre : ∀ z ∈ Γ, 1 / 2 ≤ (P.eval z * g.eval z).re := fun z hz => by
    have := (abs_le.1 ((abs_re_le_norm _).trans (hP z hz))).1
    rw [sub_re, one_re] at this; linarith
  obtain ⟨z₁, hz₁, hmin⟩ := (isCompact_fill hΓ).exists_isMinOn (hne.mono (subset_fill Γ))
    (f := fun z => (Q.eval z).re) (continuous_re.comp Q.continuous).continuousOn
  have hmin' : ∀ y ∈ fill Γ, (Q.eval z₁).re ≤ (Q.eval y).re := fun y hy => hmin hy
  by_cases hz₁Γ : z₁ ∈ Γ
  · -- at the curve the real part decreases inwards
    have hd : HasDerivAt (fun t : ℝ => (Q.eval (z₁ - t * g.eval z₁)).re) (-(P.eval z₁ * g.eval z₁).re) 0 := by
      have h1 : HasDerivAt (fun t : ℂ => Q.eval (z₁ - t * g.eval z₁)) (-(P.eval z₁ * g.eval z₁)) ((0 : ℝ) : ℂ) := by
        have h2 : HasDerivAt (fun t : ℂ => z₁ - t * g.eval z₁) (-(g.eval z₁)) ((0 : ℝ) : ℂ) := by
          simpa using ((hasDerivAt_id' ((0 : ℝ) : ℂ)).mul_const (g.eval z₁)).const_sub z₁
        have h3 := (Q.hasDerivAt (z₁ - ((0 : ℝ) : ℂ) * g.eval z₁)).comp ((0 : ℝ) : ℂ) h2
        rw [hQ, ofReal_zero, zero_mul, sub_zero] at h3
        simpa [Function.comp_def] using h3
      simpa using h1.real_of_complex
    have h1 := hd.tendsto_slope_zero_right
    have h2 : (0 : ℝ) ≤ -(P.eval z₁ * g.eval z₁).re := by
      refine ge_of_tendsto h1 ?_
      filter_upwards [hin z₁ hz₁Γ, self_mem_nhdsWithin] with t ht ht0
      have h3 := hmin' _ ht
      rw [mem_Ioi] at ht0
      simp only [zero_add, ofReal_zero, zero_mul, sub_zero, smul_eq_mul]
      exact mul_nonneg (inv_nonneg.2 ht0.le) (by linarith)
    linarith [hre z₁ hz₁Γ]
  · -- inside, the open mapping theorem
    have hdeg : Q.natDegree ≠ 0 := fun h0 => by
      obtain ⟨c, hc⟩ := Polynomial.natDegree_eq_zero.1 h0
      obtain ⟨z, hz⟩ := hne
      have := hre z hz
      rw [← hQ, ← hc, Polynomial.derivative_C] at this
      simp at this; linarith
    have hopen := (Polynomial.isOpenQuotientMap_eval Q hdeg).isOpenMap
    have hU : IsOpen (connectedComponentIn Γᶜ z₁) := hΓ.isClosed.isOpen_compl.connectedComponentIn
    have hUf : connectedComponentIn Γᶜ z₁ ⊆ fill Γ := fill_conn isPreconnected_connectedComponentIn
      (connectedComponentIn_subset _ _) (mem_connectedComponentIn hz₁Γ) hz₁
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 (hopen _ hU) (Q.eval z₁)
      (mem_image_of_mem _ (mem_connectedComponentIn hz₁Γ))
    obtain ⟨y, hy, hye⟩ := hball (show Q.eval z₁ - (r / 2 : ℝ) ∈ ball (Q.eval z₁) r by
      rw [mem_ball_iff_norm, sub_sub_cancel_left, norm_neg, norm_real, Real.norm_of_nonneg (by positivity)]; linarith)
    have h1 := hmin' y (hUf hy)
    simp only at hye
    rw [hye, sub_re, ofReal_re] at h1
    linarith

/-- joining two moving points off a moving compact set is an open condition -/
lemma joined_stable {T : Type*} [TopologicalSpace T] {a b : T → ℂ} {Γ : T → Set ℂ} {t₀ : T}
    (hΓ₀ : IsCompact (Γ t₀)) (ha : ContinuousAt a t₀) (hb : ContinuousAt b t₀)
    (hΓ : ∀ η > 0, ∀ᶠ t in 𝓝 t₀, Γ t ⊆ thickening η (Γ t₀)) (h0 : a t₀ ∉ Γ t₀)
    (h : b t₀ ∈ connectedComponentIn (Γ t₀)ᶜ (a t₀)) :
    ∀ᶠ t in 𝓝 t₀, a t ∉ Γ t ∧ b t ∈ connectedComponentIn (Γ t)ᶜ (a t) := by
  have hU : IsOpen (connectedComponentIn (Γ t₀)ᶜ (a t₀)) := hΓ₀.isClosed.isOpen_compl.connectedComponentIn
  have hUc : IsConnected (connectedComponentIn (Γ t₀)ᶜ (a t₀)) :=
    ⟨⟨_, mem_connectedComponentIn h0⟩, isPreconnected_connectedComponentIn⟩
  obtain ⟨γ, hγ⟩ := (hU.isConnected_iff_isPathConnected.1 hUc).joinedIn _ (mem_connectedComponentIn h0) _ h
  have hK : IsCompact (range γ) := isCompact_range γ.continuous
  have hdisj : Disjoint (range γ) (Γ t₀) := Set.disjoint_left.2 fun z ⟨u, hu⟩ hz =>
    (connectedComponentIn_subset _ _ (hu ▸ hγ u : z ∈ connectedComponentIn (Γ t₀)ᶜ (a t₀))) hz
  obtain ⟨η, hη, hηd⟩ := hdisj.exists_thickenings hK hΓ₀.isClosed
  filter_upwards [hΓ η hη, Metric.tendsto_nhds.1 ha η hη, Metric.tendsto_nhds.1 hb η hη] with t h1 h2 h3
  let S : Set ℂ := range γ ∪ (ball (a t₀) η ∪ ball (b t₀) η)
  have hSsub : S ⊆ (Γ t)ᶜ := fun z hz hzΓ => by
    refine Set.disjoint_left.1 hηd ?_ (h1 hzΓ)
    rcases hz with hz | hz | hz
    · exact self_subset_thickening hη _ hz
    · exact mem_thickening_iff.2 ⟨_, ⟨0, γ.source⟩, hz⟩
    · exact mem_thickening_iff.2 ⟨_, ⟨1, γ.target⟩, hz⟩
  have hSc : IsPreconnected S := by
    have h4 : IsPreconnected (range γ) := isPreconnected_range γ.continuous
    have h5 := h4.union (a t₀) (show a t₀ ∈ range γ from ⟨0, γ.source⟩) (mem_ball_self hη) (isPreconnected_ball (x := a t₀) (r := η))
    have h6 := h5.union (b t₀) (Or.inl ⟨1, γ.target⟩) (mem_ball_self hη) (isPreconnected_ball (x := b t₀) (r := η))
    rwa [union_assoc] at h6
  have haS : a t ∈ S := Or.inr (Or.inl h2)
  exact ⟨hSsub haS, hSc.subset_connectedComponentIn haS hSsub (Or.inr (Or.inr h3))⟩

/-- a bounded connected open set on which all iterates stay bounded does not contain two attracting fixed points -/
lemma one_attracting {G : ℂ → ℂ} (hG : Differentiable ℂ G) {U : Set ℂ} (hU : IsOpen U) (hUc : IsPreconnected U) {R : ℝ}
    (hb : ∀ m : ℕ, ∀ z ∈ U, ‖G^[m] z‖ ≤ R) {p q μ : ℂ} (hp : p ∈ U) (hq : q ∈ U) (hpq : p ≠ q) (hGp : G p = p)
    (hGq : G q = q) (hd : HasDerivAt G μ p) (hμ : ‖μ‖ < 1) : False := by
  -- attraction near `p`
  obtain ⟨r, hr, hatt⟩ : ∃ r > 0, ∀ z ∈ ball p r, Tendsto (fun m : ℕ => G^[m] z) atTop (𝓝 p) := by
    obtain ⟨ρ, h1, h2⟩ := exists_between hμ
    have hρ : 0 ≤ ρ := (norm_nonneg μ).trans h1.le
    have h3 := hasDerivAt_iff_isLittleO.1 hd
    obtain ⟨r, hr, h4⟩ := Metric.eventually_nhds_iff_ball.1 (h3.def (sub_pos.2 h1))
    have h5 : ∀ z ∈ ball p r, ‖G z - p‖ ≤ ρ * ‖z - p‖ := fun z hz => by
      have h6 := h4 z hz
      rw [hGp] at h6
      have h7 := norm_add_le (G z - p - (z - p) • μ) ((z - p) • μ)
      rw [sub_add_cancel, norm_smul (z - p) μ] at h7
      nlinarith
    refine ⟨r, hr, fun z hz => ?_⟩
    have h6 : ∀ m : ℕ, ‖G^[m] z - p‖ ≤ ρ ^ m * ‖z - p‖ := fun m => by
      induction m with
      | zero => simp
      | succ m ih =>
        have h7 : G^[m] z ∈ ball p r := by
          rw [mem_ball_iff_norm] at hz ⊢
          exact (ih.trans (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ hρ h2.le))).trans_lt hz
        rw [Function.iterate_succ_apply']
        calc _ ≤ ρ * ‖G^[m] z - p‖ := h5 _ h7
          _ ≤ ρ * (ρ ^ m * ‖z - p‖) := by gcongr
          _ = _ := by ring
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) h6 ?_
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hρ h2).mul_const ‖z - p‖
  let B : Set ℂ := {z | Tendsto (fun m : ℕ => G^[m] z) atTop (𝓝 p)}
  have hdiff : ∀ m : ℕ, Differentiable ℂ (G^[m]) := fun m => hG.iterate m
  -- points close to each other in `U` have the same behaviour
  have key : ∀ x ∈ U, ∃ e > 0, ∀ y ∈ ball x e, ∀ y' ∈ ball x e, y ∈ B → y' ∈ B := fun x hx => by
    obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.1 hU x hx
    have hR : 0 ≤ R := (norm_nonneg _).trans (hb 0 x hx)
    refine ⟨min (ρ / 4) (r * ρ / (16 * (R + 1))), by positivity, fun y hy y' hy' hyB => ?_⟩
    rw [mem_ball_iff_norm] at hy hy'
    have hyρ : ball y (ρ / 2) ⊆ U := fun z hz => hball (by
      rw [mem_ball_iff_norm] at hz ⊢
      have := norm_add_le (z - y) (y - x)
      rw [sub_add_sub_cancel] at this; linarith [hy.trans_le (min_le_left _ _)])
    have hyy : ‖y' - y‖ < ρ / 2 := by
      have := norm_sub_le (y' - x) (y - x)
      rw [sub_sub_sub_cancel_right] at this
      linarith [hy.trans_le (min_le_left _ _), hy'.trans_le (min_le_left _ _)]
    have hclose : ∀ m : ℕ, ‖G^[m] y' - G^[m] y‖ ≤ r / 2 := fun m => by
      have h1 := osc (g := G^[m]) (a := y) (z := y') (ρ := ρ / 2) (C := R) (hdiff m).differentiableOn
        (fun z hz => hb m z (hyρ hz)) (mem_ball_iff_norm.2 hyy)
      refine h1.trans ?_
      have h2 := norm_sub_le (y' - x) (y - x)
      rw [sub_sub_sub_cancel_right] at h2
      have h3 : ‖y' - y‖ ≤ 2 * (r * ρ / (16 * (R + 1))) := by
        linarith [hy.trans_le (min_le_right _ _), hy'.trans_le (min_le_right _ _)]
      calc _ ≤ 2 * R / (ρ / 2) * (2 * (r * ρ / (16 * (R + 1)))) := by gcongr
        _ = r / 2 * (R / (R + 1)) := by field_simp; ring
        _ ≤ r / 2 * 1 := by gcongr; rw [div_le_one (by positivity)]; linarith
        _ = r / 2 := mul_one _
    obtain ⟨m, hm⟩ := (Metric.tendsto_atTop.1 hyB (r / 2) (by positivity))
    have h4 := hm m le_rfl
    rw [dist_eq_norm_sub] at h4
    have h5 : G^[m] y' ∈ ball p r := by
      rw [mem_ball_iff_norm]
      have := norm_add_le (G^[m] y' - G^[m] y) (G^[m] y - p)
      rw [sub_add_sub_cancel] at this; linarith [hclose m]
    refine (tendsto_add_atTop_iff_nat m).1 ((hatt _ h5).congr fun j => ?_)
    rw [← Function.iterate_add_apply]
  have hpB : p ∈ B := hatt p (mem_ball_self hr)
  have hsub : U ⊆ interior B := by
    refine hUc.subset_of_closure_inter_subset isOpen_interior ?_ ?_
    · obtain ⟨e, he, h⟩ := key p hp
      exact ⟨p, hp, mem_interior_iff_mem_nhds.2 (mem_of_superset (ball_mem_nhds _ he) fun y hy =>
        h p (mem_ball_self he) y hy hpB)⟩
    · rintro x ⟨hx1, hx2⟩
      obtain ⟨e, he, h⟩ := key x hx2
      obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.1 hx1 _ isOpen_ball (mem_ball_self he)
      exact mem_interior_iff_mem_nhds.2 (mem_of_superset (ball_mem_nhds _ he) fun y' hy' =>
        h y hy1 y' hy' (interior_subset hy2))
  have hqB : Tendsto (fun m : ℕ => G^[m] q) atTop (𝓝 p) := interior_subset (hsub hq)
  have hqc : ∀ m : ℕ, G^[m] q = q := fun m => Function.iterate_fixed hGq m
  exact hpq (tendsto_nhds_unique hqB (by simp only [hqc]; exact tendsto_const_nhds))

end MLC.Near
