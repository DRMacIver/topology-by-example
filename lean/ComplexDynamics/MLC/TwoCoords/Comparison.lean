/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Outgoing

@[expose] public section

/-! # TwoCoords, Comparison

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC.Two
open MLC.Passage

lemma inv_holo {φ : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U) (hd : DifferentiableOn ℂ φ U) (hi : InjOn φ U) :
    (∀ z ∈ φ '' U, Function.invFunOn φ U z ∈ U ∧ φ (Function.invFunOn φ U z) = z) ∧
    DifferentiableOn ℂ (Function.invFunOn φ U) (φ '' U) := by
  have h1 : ∀ z ∈ φ '' U, Function.invFunOn φ U z ∈ U ∧ φ (Function.invFunOn φ U z) = z := fun z hz =>
    ⟨Function.invFunOn_mem hz, Function.invFunOn_eq hz⟩
  refine ⟨h1, fun z hz => ?_⟩
  obtain ⟨hm, he⟩ := h1 z hz
  set w := Function.invFunOn φ U z
  have h2 := Koebe.deriv_ne_zero_of_injOn hU hd hi hm
  have hO : IsOpen (φ '' U) := open_image' hU hd hi hU Subset.rfl
  refine (HasDerivAt.of_local_left_inverse (f := φ) (f' := deriv φ w) ?_ ?_ h2 ?_).differentiableAt.differentiableWithinAt
  · rw [ContinuousAt, Filter.tendsto_def]
    intro N hN
    obtain ⟨N', hN', hNo, hwN⟩ := _root_.mem_nhds_iff.1 (inter_mem hN (hU.mem_nhds hm))
    have h3 : IsOpen (φ '' N') := open_image' hU hd hi hNo fun x hx => (hN' hx).2
    refine mem_of_superset (h3.mem_nhds ⟨w, hwN, he⟩) ?_
    rintro _ ⟨x, hx, rfl⟩
    have h4 := h1 _ (mem_image_of_mem φ (hN' hx).2)
    rw [mem_preimage, hi h4.1 (hN' hx).2 h4.2]; exact (hN' hx).1
  · exact (hd.differentiableAt (hU.mem_nhds hm)).hasDerivAt
  · filter_upwards [hO.mem_nhds hz] with y hy using (h1 y hy).2

/-- The part of `V` at the hyperbolic distance less than `log((1+t)/(1-t))` from `φ(i)`. -/
def Tt (φ : ℂ → ℂ) (t : ℝ) : Set ℂ := φ '' {w ∈ Hp | ‖chi w‖ < t}

lemma Tt_facts {φ : ℂ → ℂ} {V : Set ℂ} (h : Conf φ V) (t : ℝ) : IsOpen (Tt φ t) ∧ IsPreconnected (Tt φ t) ∧
    Tt φ t ⊆ V := by
  have hTo : IsOpen {w ∈ Hp | ‖chi w‖ < t} := by
    have := chi_diff.continuousOn.isOpen_inter_preimage isOpen_Hp (isOpen_ball (x := (0 : ℂ)) (ε := t))
    convert this using 1
    ext w; simp
  refine ⟨open_image' isOpen_Hp h.diff h.inj hTo fun _ hw => hw.1, ?_, ?_⟩
  · refine IsPreconnected.image ?_ _ (h.diff.continuousOn.mono fun _ hw => hw.1)
    have : {w ∈ Hp | ‖chi w‖ < t} = cay '' (ball 0 1 ∩ ball 0 t) := by
      ext w; constructor
      · rintro ⟨hw, h2⟩; exact ⟨chi w, ⟨chi_mem hw, by simpa using h2⟩, cay_chi hw⟩
      · rintro ⟨x, ⟨hx, h2⟩, rfl⟩; exact ⟨cay_mem hx, by rw [chi_cay hx]; simpa using h2⟩
    rw [this]
    exact ((convex_ball _ _).inter (convex_ball _ _)).isPreconnected.image _ (cay_diff.continuousOn.mono inter_subset_left)
  · rintro _ ⟨w, hw, rfl⟩; exact h.mem hw.1

lemma cay_deriv : HasDerivAt cay (2 * I) 0 := by
  have h1 : HasDerivAt (fun w : ℂ => I * (1 + w)) (I * 1) 0 := ((hasDerivAt_id' (0 : ℂ)).const_add 1).const_mul I
  have h2 : HasDerivAt (fun w : ℂ => 1 - w) (-1) 0 := (hasDerivAt_id' (0 : ℂ)).const_sub 1
  have h3 := h1.div h2 (by simp)
  refine h3.congr_deriv ?_
  simp; ring

/-- Growth for a conformal map of the half-plane, around `i`. -/
lemma conf_growth {ψ : ℂ → ℂ} {V : Set ℂ} (h : Conf ψ V) {t : ℝ} (ht : t < 1) {w : ℂ} (hw : w ∈ Hp) (hwt : ‖chi w‖ < t) :
    ‖ψ w - ψ I‖ ≤ 2 * ‖deriv ψ I‖ * t / (1 - t) ^ 2 := by
  have h1 : DifferentiableOn ℂ (ψ ∘ cay) (ball 0 1) := h.diff.comp cay_diff fun _ hz => cay_mem hz
  have h2 : InjOn (ψ ∘ cay) (ball 0 1) := h.inj.comp cay_inj fun _ hz => cay_mem hz
  have h3 : deriv (ψ ∘ cay) 0 = deriv ψ I * (2 * I) := by
    have h4 : HasDerivAt ψ (deriv ψ I) (cay 0) := by
      rw [cay_zero]; exact (h.diff.differentiableAt (isOpen_Hp.mem_nhds I_mem)).hasDerivAt
    exact (HasDerivAt.comp (h₂ := ψ) (h := cay) 0 h4 cay_deriv).deriv
  have h5 := Koebe.growth h1 h2 (z := chi w) (hwt.trans ht)
  rw [h3, Function.comp, Function.comp, cay_chi hw, cay_zero, norm_mul] at h5
  have h6 : ‖(2 * I : ℂ)‖ = 2 := by simp
  rw [h6] at h5
  refine h5.trans ?_
  have h7 : 0 < 1 - t := by linarith
  have h8 : 1 - t ≤ 1 - ‖chi w‖ := by linarith
  have h9 : 0 ≤ t := (norm_nonneg _).trans hwt.le
  rw [mul_comm ‖deriv ψ I‖ 2]
  gcongr

/-- The critical points of `F_*^L` are mapped by it to some `z_m`, `m ≥ 1`. -/
lemma crit_FL {R : Root} (l : ℕ) {x : ℂ} (h : (itP R.c (R.n * l)).derivative.eval x = 0) :
    ∃ m ≥ 1, R.F^[l] x = (f R.c)^[m] 0 := by
  obtain ⟨i, hi, h2⟩ := itP_crit _ _ _ h
  refine ⟨R.n * l - i, by omega, ?_⟩
  rw [Root.F_iter, ← h2, ← Function.iterate_add_apply]; congr 1; omega

namespace Loc
variable {R : Root} {c : Comp} {C : ℝ} {j₀ : ℕ} (L : Loc R c C j₀)
include L

/-- **Lemma 18.6**, for a domain `V` with a conformal parametrization `φ` by the half-plane (that is, `V` simply
connected and not the plane, by the Riemann mapping theorem): if `V` does not meet the closure of `{z_m : m ≥ 1}` and
`Ψ(y₀) ∈ V`, then `Ψ'(y₀) ≠ 0` and `Ψ` has a holomorphic inverse branch on `V` with the value `y₀` at `Ψ(y₀)`. -/
theorem lemma_18_6 {V : Set ℂ} (hV : ∃ φ, Conf φ V) (hdis : Disjoint V (closure {z | ∃ m ≥ 1, z = (f R.c)^[m] 0}))
    {y₀ : ℂ} (hy : c.psi y₀ ∈ V) : deriv c.psi y₀ ≠ 0 ∧
      ∃ Λ : ℂ → ℂ, DifferentiableOn ℂ Λ V ∧ Λ (c.psi y₀) = y₀ ∧ ∀ z ∈ V, c.psi (Λ z) = z := by
  obtain ⟨φ₀, hφ₀⟩ := hV
  obtain ⟨φ, hφ, hφI⟩ := hφ₀.exists_center hy
  obtain ⟨hΨ, -⟩ := L.prop_18_4b
  -- the inverse branch of `F^l`
  have key : ∀ l : ℕ, Big C j₀ l → ‖y₀‖ < l / 4000 → deriv c.psi y₀ ≠ 0 ∧ ∃ ψ : ℂ → ℂ, (∃ V', Conf ψ V') ∧
      (∀ w ∈ Hp, R.F^[l] (ψ w) = φ w) ∧ ψ I = c.psi (y₀ + l) ∧
      ‖deriv ψ I‖ * ‖deriv c.psi y₀‖ = ‖deriv φ I‖ * ‖deriv c.psi (y₀ + l)‖ := by
    intro l hl hyl
    obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num hl
    have hP : ∀ z, (itP R.c (R.n * l)).eval z = R.F^[l] z := fun z => by rw [itP_eval, Root.F_iter]
    have hp : (itP R.c (R.n * l)).eval (c.psi (y₀ + l)) = c.psi y₀ := by rw [hP, L.psi_iter]
    have hne : ∀ x, (itP R.c (R.n * l)).eval x ∈ V → (itP R.c (R.n * l)).derivative.eval x ≠ 0 := by
      intro x hx h0
      obtain ⟨m, hm, h1⟩ := crit_FL l h0
      rw [hP] at hx
      exact disjoint_left.1 hdis hx (subset_closure ⟨m, hm, h1⟩)
    obtain ⟨ψ, h1, h2, h3⟩ := lift_component (itP R.c (R.n * l)) (by rw [itP_natDegree]; positivity) hφ
      (p := c.psi (y₀ + l)) (by rw [hp]; exact hy) (fun x hx => hne x (of_mem_comp hx))
    rw [hp, ← hφI, hφ.inv_map I_mem] at h3
    set P := itP R.c (R.n * l)
    set p := c.psi (y₀ + l)
    have d1 : deriv c.psi y₀ = P.derivative.eval p * deriv c.psi (y₀ + l) := by
      have a1 : c.psi = fun y => P.eval (c.psi (y + l)) := by funext y; rw [hP, L.psi_iter]
      have a2 : HasDerivAt (fun y => c.psi (y + l)) (deriv c.psi (y₀ + l)) y₀ :=
        (hΨ (y₀ + l)).hasDerivAt.comp_add_const y₀ l
      have a3 := HasDerivAt.comp (h₂ := fun z => P.eval z) (h := fun y => c.psi (y + l)) y₀ (P.hasDerivAt p) a2
      have a4 : deriv c.psi y₀ = deriv (fun y => P.eval (c.psi (y + l))) y₀ := by rw [← a1]
      rw [a4]; exact a3.deriv
    have d2 : deriv φ I = P.derivative.eval p * deriv ψ I := by
      have a1 : HasDerivAt ψ (deriv ψ I) I := (h1.diff.differentiableAt (isOpen_Hp.mem_nhds I_mem)).hasDerivAt
      have a2 := HasDerivAt.comp (h₂ := fun z => P.eval z) (h := ψ) I (P.hasDerivAt (ψ I)) a1
      rw [h3] at a2
      refine (a2.congr_of_eventuallyEq ?_).deriv
      filter_upwards [isOpen_Hp.mem_nhds I_mem] with w hw
      exact (h2 w hw).symm
    have hmem : y₀ + l ∈ ball (l : ℂ) (l / 2000) := by
      rw [mem_ball, dist_eq_norm, add_sub_cancel_right]; linarith
    have d3 : deriv c.psi (y₀ + l) ≠ 0 := by
      have h5 := ((L.prop_18_4c hl).2 _ hmem).1
      have h6 := norm_pos_iff.2 (L.he n1)
      rw [← norm_pos_iff]
      exact lt_of_lt_of_le (by positivity) h5
    refine ⟨?_, ψ, ⟨_, h1⟩, fun w hw => by rw [← hP]; exact h2 w hw, h3, ?_⟩
    · rw [d1]; exact mul_ne_zero (hne p (by rw [hp]; exact hy)) d3
    · rw [d1, d2, norm_mul, norm_mul]; ring
  have hd0 : deriv c.psi y₀ ≠ 0 := by
    obtain ⟨N, hN⟩ := exists_nat_gt (4000 * ‖y₀‖)
    obtain ⟨l, hl, h⟩ := exists_big C j₀ N
    have : (N : ℝ) ≤ l := by exact_mod_cast hl
    exact (key l h (by linarith)).1
  refine ⟨hd0, ?_⟩
  set z₀ := c.psi y₀ with hz₀
  -- the branch on `Tt φ t`
  have branch : ∀ t : ℝ, 0 < t → t < 1 → ∃ Λ : ℂ → ℂ, DifferentiableOn ℂ Λ (Tt φ t) ∧ Λ z₀ = y₀ ∧
      ∀ z ∈ Tt φ t, c.psi (Λ z) = z := by
    intro t ht0 ht1
    set K := ‖deriv φ I‖ / ‖deriv c.psi y₀‖ with hK
    have hd0' := norm_pos_iff.2 hd0
    obtain ⟨N, hN⟩ := exists_nat_gt (max (4000 * ‖y₀‖) (16000 * (2 * K * t / (1 - t) ^ 2)))
    obtain ⟨l, hl, h⟩ := exists_big C j₀ N
    have hNl : (N : ℝ) ≤ l := by exact_mod_cast hl
    have hyl : ‖y₀‖ < l / 4000 := by have := (le_max_left _ _).trans_lt hN; linarith
    have hKl : 2 * K * t / (1 - t) ^ 2 < l / 16000 := by have := (le_max_right _ _).trans_lt hN; linarith
    obtain ⟨-, ψ, ⟨V', hψ⟩, h2, h3, h4⟩ := key l h hyl
    obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
    have hl0 : (0 : ℝ) < l := by linarith
    -- the disk on which `Ψ` is univalent
    set U := ball (y₀ + l) ((l : ℝ) / 4000) with hU
    have hUs : U ⊆ ball (l : ℂ) (l / 2000) := fun x hx => by
      rw [hU, mem_ball, dist_eq_norm] at hx
      rw [mem_ball, dist_eq_norm]
      have : x - l = (x - (y₀ + l)) + y₀ := by ring
      rw [this]; refine (norm_add_le _ _).trans_lt ?_; linarith
    have hUi : InjOn c.psi U := (L.prop_18_4c h).1.mono hUs
    obtain ⟨g1, g2⟩ := inv_holo isOpen_ball hΨ.differentiableOn hUi
    have hq := (koebe_disk (f := c.psi) (a := y₀ + l) (ρ := l / 4000) (by positivity) hΨ.differentiableOn hUi).1
    have hsub : ∀ w ∈ Hp, ‖chi w‖ < t → ψ w ∈ c.psi '' U := by
      intro w hw hwt
      refine hq ?_
      rw [mem_ball, dist_eq_norm, ← h3]
      have h5 := conf_growth hψ ht1 hw hwt
      have h6 : ‖deriv ψ I‖ = K * ‖deriv c.psi (y₀ + l)‖ := by
        rw [hK]; field_simp; exact h4
      have hmem : y₀ + l ∈ ball (l : ℂ) (l / 2000) := hUs (mem_ball_self (by positivity))
      have h7 : 0 < ‖deriv c.psi (y₀ + l)‖ := by
        have h5 := ((L.prop_18_4c h).2 _ hmem).1
        have h6 := norm_pos_iff.2 (L.he n1)
        exact lt_of_lt_of_le (by positivity) h5
      rw [h6] at h5
      refine h5.trans_lt ?_
      have e1 : 2 * (K * ‖deriv c.psi (y₀ + l)‖) * t / (1 - t) ^ 2
          = 2 * K * t / (1 - t) ^ 2 * ‖deriv c.psi (y₀ + l)‖ := by ring
      have e2 : (l : ℝ) / 4000 * ‖deriv c.psi (y₀ + l)‖ / 4 = l / 16000 * ‖deriv c.psi (y₀ + l)‖ := by ring
      rw [e1, e2]; exact mul_lt_mul_of_pos_right hKl h7
    have hT : ∀ z ∈ Tt φ t, Conf.inv φ z ∈ Hp ∧ ‖chi (Conf.inv φ z)‖ < t ∧ φ (Conf.inv φ z) = z := by
      rintro _ ⟨w, hw, rfl⟩
      rw [hφ.inv_map hw.1]; exact ⟨hw.1, hw.2, rfl⟩
    refine ⟨fun z => Function.invFunOn c.psi U (ψ (Conf.inv φ z)) - l, ?_, ?_, ?_⟩
    · refine DifferentiableOn.sub_const ?_ _
      refine g2.comp (hψ.diff.comp (hφ.inv_diff.mono (Tt_facts hφ t).2.2) fun z hz => (hT z hz).1) fun z hz => ?_
      exact hsub _ (hT z hz).1 (hT z hz).2.1
    · have h5 : Conf.inv φ z₀ = I := by rw [← hφI]; exact hφ.inv_map I_mem
      have hmem : y₀ + l ∈ U := mem_ball_self (by positivity)
      have h6 := g1 _ (mem_image_of_mem c.psi hmem)
      dsimp only
      rw [h5, h3, hUi h6.1 hmem h6.2]; ring
    · intro z hz
      obtain ⟨a1, a2, a3⟩ := hT z hz
      have h6 := g1 _ (hsub _ a1 a2)
      dsimp only
      rw [← L.psi_iter l, sub_add_cancel, h6.2, h2 _ a1, a3]
  choose! Λ hΛ1 hΛ2 hΛ3 using branch
  -- two branches agree
  have hz0T : ∀ t, 0 < t → z₀ ∈ Tt φ t := fun t ht => ⟨I, ⟨I_mem, by rw [chi_I]; simpa using ht⟩, hφI⟩
  have agree : ∀ s t, 0 < s → s ≤ t → t < 1 → EqOn (Λ s) (Λ t) (Tt φ s) := by
    intro s t hs hst ht
    have ht0 := hs.trans_le hst
    have hsub : Tt φ s ⊆ Tt φ t := image_mono fun w hw => ⟨hw.1, hw.2.trans_le hst⟩
    obtain ⟨To, Tc, -⟩ := Tt_facts hφ s
    refine ((hΛ1 s hs (hst.trans_lt ht)).analyticOnNhd To).eqOn_of_preconnected_of_eventuallyEq
      (((hΛ1 t ht0 ht).mono hsub).analyticOnNhd To) Tc (hz0T s hs) ?_
    -- `Ψ` is injective near `y₀`
    have hst' : HasStrictDerivAt c.psi (deriv c.psi y₀) y₀ :=
      (hΨ.analyticAt y₀).hasStrictDerivAt
    obtain ⟨U, hU, hUi⟩ : ∃ U ∈ 𝓝 y₀, InjOn c.psi U := by
      have e := hst'.hasStrictFDerivAt_equiv hd0
      refine ⟨(e.toOpenPartialHomeomorph c.psi).source, (e.toOpenPartialHomeomorph c.psi).open_source.mem_nhds
        e.mem_toOpenPartialHomeomorph_source, ?_⟩
      have := (e.toOpenPartialHomeomorph c.psi).injOn
      rwa [e.toOpenPartialHomeomorph_coe] at this
    have c1 : ContinuousAt (Λ s) z₀ := ((hΛ1 s hs (hst.trans_lt ht)).differentiableAt (To.mem_nhds (hz0T s hs))).continuousAt
    have c2 : ContinuousAt (Λ t) z₀ :=
      ((hΛ1 t ht0 ht).differentiableAt ((Tt_facts hφ t).1.mem_nhds (hz0T t ht0))).continuousAt
    rw [ContinuousAt, hΛ2 s hs (hst.trans_lt ht)] at c1
    rw [ContinuousAt, hΛ2 t ht0 ht] at c2
    filter_upwards [c1 hU, c2 hU, To.mem_nhds (hz0T s hs)] with z h1 h2 h3
    exact hUi h1 h2 (by rw [hΛ3 s hs (hst.trans_lt ht) z h3, hΛ3 t ht0 ht z (hsub h3)])
  -- gluing
  set τ : ℂ → ℝ := fun z => (1 + ‖chi (Conf.inv φ z)‖) / 2 with hτ
  have hτ1 : ∀ z ∈ V, 0 < τ z ∧ τ z < 1 ∧ z ∈ Tt φ (τ z) := fun z hz => by
    have h1 : ‖chi (Conf.inv φ z)‖ < 1 := by simpa using chi_mem (hφ.inv_mem hz)
    have h0 := norm_nonneg (chi (Conf.inv φ z))
    exact ⟨by simp only [hτ]; linarith, by simp only [hτ]; linarith, _, ⟨hφ.inv_mem hz, by simp only [hτ]; linarith⟩, hφ.map_inv hz⟩
  refine ⟨fun z => Λ (τ z) z, fun z hz => ?_, ?_, fun z hz => ?_⟩
  · obtain ⟨a1, a2, a3⟩ := hτ1 z hz
    have hTo := (Tt_facts hφ (τ z)).1
    have h1 := (hΛ1 _ a1 a2).differentiableAt (hTo.mem_nhds a3)
    refine (h1.congr_of_eventuallyEq ?_).differentiableWithinAt
    filter_upwards [hTo.mem_nhds a3] with w hw
    obtain ⟨b1, b2, b3⟩ := hτ1 w ((Tt_facts hφ (τ z)).2.2 hw)
    rcases le_total (τ w) (τ z) with h | h
    · exact agree _ _ b1 h a2 b3
    · exact (agree _ _ a1 h b2 hw).symm
  · obtain ⟨a1, a2, a3⟩ := hτ1 z₀ hy
    exact hΛ2 _ a1 a2
  · obtain ⟨a1, a2, a3⟩ := hτ1 z hz
    exact hΛ3 _ a1 a2 z a3

end Loc

/-- The estimates of Section 16 at `v = 0` with a smaller error `δ`: Lemma 16.7(a) and Proposition 16.5(a) on `|x| ≤ 4`. -/
def Fine (c : Comp) (δ : ℝ) (J : ℕ) : Prop :=
  ∀ l, J ≤ l → Est c l 0 δ ∧ ∀ x : ℂ, ‖x‖ ≤ 4 → ‖l * c.D l 0 x - g 0 x‖ ≤ δ

theorem exists_fine {ι : Type*} {S : ι → Comp} {r : ℝ} (H : PassageHyp S r) {δ : ℝ} (hδ : 0 < δ) :
    ∃ J k₀ : ℕ, ∀ i, k₀ ≤ (S i).k → Fine (S i) δ J := by
  obtain ⟨k₁, j₁, hj₁, h1⟩ := exists_est H hδ
  obtain ⟨k₂, j₂, hj₂, h2⟩ := prop_16_5a H Real.pi_pos (by linarith [Real.pi_pos]) 4 hδ
  refine ⟨max j₁ j₂, max k₁ k₂, fun i hi l hl => ?_⟩
  simp only [max_le_iff] at hi hl
  refine ⟨(h1 i hi.1 l hl.1 0 (by simp [cw_pos.le])).2, fun x hx => ?_⟩
  have := (h2 i hi.2 l hl.2 0 (by simp; linarith [Real.pi_pos])).2.2 x hx
  simpa using this

/-- A bound for `2 g₀` and its derivative on `|x| ≤ 4`. -/
noncomputable def Cg7 : ℝ := 2 * Real.exp (8 * π) + 2

lemma g0_bound {x : ℂ} (hx : ‖x‖ ≤ 4) : ‖exp (2 * π * I * x)‖ ≤ Real.exp (8 * π) ∧
    Real.exp (-(8 * π)) ≤ ‖exp (2 * π * I * x)‖ ∧ ‖g 0 x‖ ≤ Real.exp (8 * π) ∧
    Real.exp (-(8 * π)) / (2 * π) ≤ ‖g 0 x‖ := by
  have hpi := Real.pi_gt_three
  have h1 := (abs_le.1 ((abs_im_le_norm x).trans hx))
  have h2 : ‖exp (2 * π * I * x)‖ ≤ Real.exp (8 * π) := by
    rw [norm_exp_tpi, Real.exp_le_exp]; nlinarith
  have h3 : Real.exp (-(8 * π)) ≤ ‖exp (2 * π * I * x)‖ := by
    rw [norm_exp_tpi, Real.exp_le_exp]; nlinarith
  have h4 : ‖g 0 x‖ = ‖exp (2 * π * I * x)‖ / (2 * π) := by rw [g_zero, norm_div, norm_neg, norm_tpi]
  refine ⟨h2, h3, ?_, ?_⟩
  · rw [h4, div_le_iff₀ (by positivity)]
    have := Real.exp_pos (8 * π); nlinarith
  · rw [h4]; gcongr

lemma Cg7_ge : 2 ≤ Cg7 := by unfold Cg7; linarith [Real.exp_pos (8 * π)]

lemma g0_diff : Differentiable ℂ (g 0) := by unfold g; fun_prop

lemma g0_deriv (x : ℂ) : HasDerivAt (fun x => 2 * g 0 x) (-2 * exp (2 * π * I * x)) x := by
  have h1 : (fun x => 2 * g 0 x) = fun x => 2 * (-exp (2 * π * I * x) / (2 * π * I)) := by funext x; rw [g_zero]
  rw [h1]
  have h2 : HasDerivAt (fun x : ℂ => exp (2 * π * I * x)) (exp (2 * π * I * x) * (2 * π * I)) x := by
    have h3 : HasDerivAt (fun x : ℂ => 2 * π * I * x) (2 * π * I) x := by
      simpa using (hasDerivAt_id x).const_mul (2 * π * I : ℂ)
    exact h3.cexp
  refine ((h2.neg.div_const (2 * π * I)).const_mul 2).congr_deriv ?_
  have := tpi_ne
  field_simp

/-- `2l` steps in the chart at the turn `l` follow the flow of `g₀` for the time 2. -/
lemma follow {c : Comp} {δ : ℝ} {l : ℕ} (hl : 1 ≤ l) (hδ : 0 ≤ δ)
    (hD : ∀ x : ℂ, ‖x‖ ≤ 4 → ‖l * c.D l 0 x - g 0 x‖ ≤ δ) (hsm : Real.exp Cg7 * (2 * δ + Cg7 ^ 2 / (2 * l)) ≤ 1 / 1000)
    {X : ℝ → ℂ} (hX : ∀ s ∈ Icc (0 : ℝ) 1, HasDerivWithinAt X (2 * g 0 (X s)) (Icc 0 1) s)
    (hXb : ∀ s ∈ Icc (0 : ℝ) 1, ‖X s‖ ≤ 3) (m : ℕ) (hm : m ≤ 2 * l) :
    ‖(fun x => x + c.D l 0 x)^[m] (X 0) - X (m / (2 * l))‖ ≤ 1 / 1000 := by
  have hl0 : (0 : ℝ) < l := by exact_mod_cast hl
  have hl1 : (1 : ℝ) ≤ l := by exact_mod_cast hl
  have hC := Cg7_ge
  have hnh : ∀ y ∈ pathNhd X 1 (2 * (1 / 8)), ‖y‖ ≤ 4 := by
    intro y hy
    obtain ⟨t, ht, h1⟩ := hy
    have := norm_le_norm_add_norm_sub' y (X t)
    have := hXb t ht
    linarith
  have := lemma_16_1a (x := X) (g := fun x => 2 * g 0 x) (G := fun x => x + c.D l 0 x) (s₁ := 1) (ϱ := 1 / 8)
    (Cg := Cg7) (η := 2 * δ) (d₀ := 0) (N := 2 * l) (U := univ) isOpen_univ le_rfl (by linarith) hX (subset_univ _)
    (g0_diff.const_mul 2).differentiableOn (by linarith)
    (fun y hy => by
      rw [norm_mul, Complex.norm_ofNat]; have := (g0_bound (hnh y hy)).2.2.1; unfold Cg7; linarith)
    (fun y hy => by
      rw [(g0_deriv y).deriv, norm_mul]
      have := (g0_bound (hnh y hy)).1
      have e : ‖(-2 : ℂ)‖ = 2 := by norm_num
      rw [e]; unfold Cg7; linarith)
    (by linarith)
    (fun y hy => by
      have h1 := hD y (hnh y hy)
      have hlc : (l : ℂ) ≠ 0 := by exact_mod_cast hl0.ne'
      have e : y + c.D l 0 y - y - 2 * g 0 y / ((2 * l : ℝ) : ℂ) = (l * c.D l 0 y - g 0 y) / l := by
        push_cast; field_simp; ring
      rw [e, norm_div, Complex.norm_natCast, mul_div_mul_left _ _ two_ne_zero]
      exact div_le_div_of_nonneg_right h1 hl0.le)
    (y₀ := X 0) (by simp) (by rw [zero_add]; linarith) m (by rw [mul_one]; exact_mod_cast hm)
  rw [zero_add] at this
  exact this.trans hsm

/-- The sum of the step integrals along `m` steps in the chart at the turn `l`. -/
lemma sum_steps : ∃ K : ℝ, 0 < K ∧ ∀ (c : Comp) (l : ℕ) (δ : ℝ), Differentiable ℂ (c.F 0) → c.e l 0 ≠ 0 → K ≤ l →
    δ ≤ Real.exp (-(8 * π)) / (4 * π) → (∀ x : ℂ, ‖x‖ ≤ 4 → ‖l * c.D l 0 x - g 0 x‖ ≤ δ) →
    ∀ (x : ℂ) (M : ℕ), M ≤ 2 * l → (∀ m ≤ M, ‖(fun x => x + c.D l 0 x)^[m] x‖ ≤ 7 / 2) →
      ‖c.A l 0 (c.ch l 0 ((fun x => x + c.D l 0 x)^[M] x)) - c.A l 0 (c.ch l 0 x) - M‖ ≤ K / l := by
  obtain ⟨C, hC, h6⟩ := lemma_16_6
  set M₁ := Real.exp (8 * π) + 1 with hM₁
  have hM0 : 1 ≤ M₁ := by rw [hM₁]; linarith [Real.exp_pos (8 * π)]
  refine ⟨128 * C * M₁ ^ 2 + 64 * M₁, by positivity, fun c l δ hF he hl hδ hD x M hM hx => ?_⟩
  have hl0 : (0 : ℝ) < l := lt_of_lt_of_le (by positivity) hl
  have hlc : (l : ℂ) ≠ 0 := by exact_mod_cast hl0.ne'
  have hpi := Real.pi_gt_three
  have hen := norm_pos_iff.2 he
  have hexp1 : Real.exp (-(8 * π)) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  have hδ1 : δ ≤ 1 := hδ.trans (by rw [div_le_one (by positivity)]; linarith)
  have cp : ∀ z, c.ch l 0 ((z - c.u l 0) / c.e l 0) = z := fun z => by rw [Comp.ch]; field_simp; ring
  have cF : ∀ x, c.F 0 (c.ch l 0 x) = c.ch l 0 (x + c.D l 0 x) := fun x => by
    rw [Comp.D, Comp.ch, Comp.ch]; field_simp; ring
  have hDb : ∀ x : ℂ, ‖x‖ ≤ 4 → ‖c.D l 0 x‖ ≤ M₁ / l := fun x hx => by
    rw [le_div_iff₀ hl0]
    have h1 := norm_le_norm_add_norm_sub' (l * c.D l 0 x) (g 0 x)
    rw [norm_mul, Complex.norm_natCast] at h1
    have h2 := (g0_bound hx).2.2.1
    have h3 := hD x hx
    rw [hM₁]; linarith
  have hD0 : ∀ x : ℂ, ‖x‖ ≤ 4 → c.D l 0 x ≠ 0 := fun x hx h0 => by
    have h1 := hD x hx
    rw [h0, mul_zero, zero_sub, norm_neg] at h1
    have h2 := (g0_bound hx).2.2.2
    have h3 : Real.exp (-(8 * π)) / (4 * π) < Real.exp (-(8 * π)) / (2 * π) := by
      have := Real.exp_pos (-(8 * π)); gcongr; linarith
    linarith
  -- a primitive of `ω` on the disk `|x| < 4` of the chart
  set U : Set ℂ := ball (c.u l 0) (4 * ‖c.e l 0‖) with hU
  have hUm : ∀ x : ℂ, ‖x‖ < 4 → c.ch l 0 x ∈ U := fun x hx => by
    rw [hU, mem_ball, dist_eq_norm, Comp.ch, add_sub_cancel_left, norm_mul]; nlinarith
  have hUi : ∀ z ∈ U, ‖(z - c.u l 0) / c.e l 0‖ < 4 := fun z hz => by
    rw [hU, mem_ball, dist_eq_norm] at hz
    rw [norm_div, div_lt_iff₀ hen]; exact hz
  have hFne : ∀ z ∈ U, c.F 0 z ≠ z := fun z hz h0 => by
    refine hD0 _ (hUi z hz).le ?_
    rw [Comp.D, cp, h0, sub_self, zero_div]
  have hod := om_diffOn isOpen_ball hF.differentiableOn hFne
  obtain ⟨Φ, hΦ⟩ := exists_primitive (convex_ball _ _) isOpen_ball hod
  have hseg : ∀ z ∈ U, ∀ w ∈ U, segInt (om (c.F 0)) z w = Φ w - Φ z := fun z hz w hw =>
    segInt_eq (convex_ball _ _) hod.continuousOn hΦ hz hw
  have huU : c.u l 0 ∈ U := mem_ball_self (by positivity)
  have hA : ∀ x : ℂ, ‖x‖ < 4 → c.A l 0 (c.ch l 0 x) = Φ (c.ch l 0 x) - Φ (c.u l 0) := fun x hx =>
    hseg _ huU _ (hUm x hx)
  have hη : 8 * M₁ / l ≤ 1 / 8 := by
    rw [div_le_iff₀ hl0]
    have : 0 < 128 * C * M₁ ^ 2 := by positivity
    linarith
  -- one step
  have step : ∀ x : ℂ, ‖x‖ ≤ 7 / 2 → ‖x + c.D l 0 x‖ ≤ 7 / 2 →
      ‖Φ (c.ch l 0 (x + c.D l 0 x)) - Φ (c.ch l 0 x) - 1‖ ≤ 64 * C * M₁ ^ 2 / l ^ 2 := by
    intro x hx hx'
    have := h6 (c.F 0) (c.ch l 0 x) (‖c.e l 0‖ / 8) (8 * M₁ / l) (by positivity) hη hF.differentiableOn
      (fun z hz => ?_) (hFne _ (hUm x (by linarith)))
    · rw [cF, hseg _ (hUm x (by linarith)) _ (hUm _ (by linarith))] at this
      refine this.trans (le_of_eq ?_); field_simp; ring
    · set y := (z - c.u l 0) / c.e l 0 with hy
      have hz' : c.ch l 0 y = z := cp z
      have h1 : ‖y‖ ≤ 4 := by
        rw [mem_ball, dist_eq_norm, ← hz', Comp.ch, Comp.ch] at hz
        have e : c.u l 0 + c.e l 0 * y - (c.u l 0 + c.e l 0 * x) = c.e l 0 * (y - x) := by ring
        rw [e, norm_mul] at hz
        have h2 : ‖y - x‖ < 1 / 8 := by
          by_contra h; push Not at h; nlinarith
        have := norm_le_norm_add_norm_sub' y x; linarith
      have h2 : c.F 0 z - z = c.e l 0 * c.D l 0 y := by rw [← hz', cF, Comp.ch, Comp.ch]; ring
      rw [h2, norm_mul]
      calc _ ≤ ‖c.e l 0‖ * (M₁ / l) := mul_le_mul_of_nonneg_left (hDb y h1) hen.le
        _ = _ := by field_simp
  have total : ∀ m ≤ M, ‖Φ (c.ch l 0 ((fun x => x + c.D l 0 x)^[m] x)) - Φ (c.ch l 0 x) - m‖
      ≤ m * (64 * C * M₁ ^ 2 / l ^ 2) := by
    intro m
    induction m with
    | zero => intro _; simp
    | succ m ih =>
      intro hm
      have h1 := ih (by omega)
      have h2 := step _ (hx m (by omega)) (by have := hx (m + 1) hm; rwa [Function.iterate_succ_apply'] at this)
      rw [Function.iterate_succ_apply']
      set y := (fun x => x + c.D l 0 x)^[m] x
      have e : Φ (c.ch l 0 (y + c.D l 0 y)) - Φ (c.ch l 0 x) - ((m + 1 : ℕ) : ℂ)
          = (Φ (c.ch l 0 (y + c.D l 0 y)) - Φ (c.ch l 0 y) - 1) + (Φ (c.ch l 0 y) - Φ (c.ch l 0 x) - m) := by
        push_cast; ring
      rw [e]; refine (norm_add_le _ _).trans ?_
      push_cast; linarith
  rw [hA _ (by linarith [hx M le_rfl]), hA x (by have := hx 0 (Nat.zero_le _); simp at this; linarith)]
  have h1 := total M le_rfl
  have e : ∀ a b d : ℂ, a - d - (b - d) - M = a - b - M := fun a b d => by ring
  rw [e]
  refine h1.trans ?_
  have h2 : (M : ℝ) ≤ 2 * l := by exact_mod_cast hM
  calc (M : ℝ) * (64 * C * M₁ ^ 2 / l ^ 2) ≤ 2 * l * (64 * C * M₁ ^ 2 / l ^ 2) := by gcongr
    _ = 128 * C * M₁ ^ 2 / l := by field_simp; ring
    _ ≤ _ := by gcongr; linarith

end MLC.Two
