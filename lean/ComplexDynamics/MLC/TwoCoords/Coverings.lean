/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.HalfPlane
public import Mathlib.Topology.LocalAtTarget

@[expose] public section

/-! # TwoCoords, Coverings

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC.Two

/-! ## Pulling back a Riemann map by a polynomial (covering theory and Riemann-Hurwitz) -/

lemma fiber_finite (P : Polynomial ℂ) (hP : P.natDegree ≠ 0) (y : ℂ) : ({z : ℂ | P.eval z = y}).Finite := by
  have h2 : P - Polynomial.C y ≠ 0 := fun h => hP (by rw [sub_eq_zero.1 h, Polynomial.natDegree_C])
  refine ((P - Polynomial.C y).roots.toFinset.finite_toSet).subset fun z hz => ?_
  have hz' : P.eval z = y := hz
  simp only [Finset.mem_coe, Multiset.mem_toFinset]
  rw [Polynomial.mem_roots h2, Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_C, hz', sub_self]

/-- A closed map with finite fibers restricts to a covering map on a component of the preimage of an open set, if it is
a local homeomorphism there. -/
lemma comp_covering {F : ℂ → ℂ} (hFc : Continuous F) (hcl : IsClosedMap F) (hfin : ∀ y, ({z | F z = y}).Finite)
    {V' : Set ℂ} (hV' : IsOpen V') {p : ℂ} (hp : F p ∈ V')
    (hloc : IsLocalHomeomorphOn F (connectedComponentIn (F ⁻¹' V') p)) :
    IsCoveringMap (fun x : connectedComponentIn (F ⁻¹' V') p =>
      (⟨F x, connectedComponentIn_subset (F ⁻¹' V') p x.2⟩ : V')) := by
  set V := connectedComponentIn (F ⁻¹' V') p with hV
  have hVo : IsOpen V := (hV'.preimage hFc).connectedComponentIn
  have hVs : V ⊆ F ⁻¹' V' := connectedComponentIn_subset _ _
  set q : V → V' := fun x => ⟨F x, hVs x.2⟩ with hq
  have hqc : Continuous q := (hFc.comp continuous_subtypeVal).subtype_mk _
  have hclosed : IsClosedMap q := by
    have h1 : IsClosedMap (V'.restrictPreimage F) := hcl.restrictPreimage V'
    have h2 : IsClosedMap (inclusion hVs) := by
      refine (IsClosedEmbedding.mk (IsEmbedding.inclusion hVs) ?_).isClosedMap
      rw [range_inclusion]
      have : {x : (F ⁻¹' V' : Set ℂ) | (x : ℂ) ∈ V} = connectedComponent ⟨p, hp⟩ := by
        ext x
        rw [hV, connectedComponentIn_eq_image (show p ∈ F ⁻¹' V' from hp)]
        simp only [mem_ofPred_eq, mem_image, Subtype.exists, exists_and_right, exists_eq_right]
        exact ⟨fun ⟨_, h⟩ => h, fun h => ⟨x.2, h⟩⟩
      rw [this]; exact isClosed_connectedComponent
    exact h1.comp h2
  have hf : ∀ x ∈ (univ : Set V'), (q ⁻¹' {x}).Finite := fun x _ =>
    ((hfin x).preimage (f := ((↑) : V → ℂ)) Subtype.val_injective.injOn).subset fun z hz => congrArg Subtype.val hz
  have hl : IsLocalHomeomorph q := by
    refine IsLocalHomeomorph.of_comp (g := ((↑) : V' → ℂ)) ?_ hV'.isOpenEmbedding_subtypeVal.isLocalHomeomorph hqc
    have h2 := hloc.comp (f := ((↑) : V → ℂ)) (s := univ)
      hVo.isOpenEmbedding_subtypeVal.isLocalHomeomorph.isLocalHomeomorphOn (fun x _ => x.2)
    exact isLocalHomeomorph_iff_isLocalHomeomorphOn_univ.2 h2
  exact isCoveringMap_iff_isCoveringMapOn_univ.2
    (hclosed.isCoveringMapOn_of_isLocalHomeomorphOn hf (by
      rw [preimage_univ]; exact isLocalHomeomorph_iff_isLocalHomeomorphOn_univ.1 hl))

/-- The component of a preimage, over a domain with a Riemann map, that contains no critical point: the Riemann map
lifts. -/
theorem lift_component (P : Polynomial ℂ) (hP : P.natDegree ≠ 0) {φ : ℂ → ℂ} {V' : Set ℂ} (hφ : Conf φ V') {p : ℂ}
    (hp : P.eval p ∈ V') (hne : ∀ x ∈ connectedComponentIn (P.eval ⁻¹' V') p, P.derivative.eval x ≠ 0) :
    ∃ ψ, Conf ψ (connectedComponentIn (P.eval ⁻¹' V') p) ∧ (∀ w ∈ Hp, P.eval (ψ w) = φ w) ∧
      ψ (Conf.inv φ (P.eval p)) = p := by
  classical
  set V := connectedComponentIn (P.eval ⁻¹' V') p with hV
  have hPc : Continuous fun x => P.eval x := P.continuous
  have hpre : IsOpen (P.eval ⁻¹' V') := hφ.isOpen.preimage hPc
  have hVo : IsOpen V := hpre.connectedComponentIn
  have hVs : V ⊆ P.eval ⁻¹' V' := connectedComponentIn_subset _ _
  have hpV : p ∈ V := mem_connectedComponentIn hp
  let q : V → V' := fun x => ⟨P.eval x, hVs x.2⟩
  have hcov : IsCoveringMap q := comp_covering hPc P.isClosedMap_eval (fiber_finite P hP) hφ.isOpen hp fun x hx =>
    ⟨((P.hasStrictDerivAt x).hasStrictFDerivAt_equiv (hne x hx)).toOpenPartialHomeomorph _,
      ((P.hasStrictDerivAt x).hasStrictFDerivAt_equiv (hne x hx)).mem_toOpenPartialHomeomorph_source, by rfl⟩
  -- the lift
  have : ContractibleSpace Hp := convex_Hp.contractibleSpace ⟨I, I_mem⟩
  have : LocallyPathConnectedSpace Hp := isOpen_Hp.locallyPathConnectedSpace
  let g : C(Hp, V') := ⟨fun w => ⟨φ w, hφ.mem w.2⟩, (continuousOn_iff_continuous_domRestrict.1
    hφ.diff.continuousOn).subtype_mk _⟩
  have ha : Conf.inv φ (P.eval p) ∈ Hp := hφ.inv_mem hp
  obtain ⟨Λ, ⟨hΛ0, hΛ⟩, -⟩ := hcov.existsUnique_continuousMap_lifts g ⟨_, ha⟩ ⟨p, hpV⟩
    (Subtype.ext (hφ.map_inv hp).symm)
  let ψ : ℂ → ℂ := fun w => if h : w ∈ Hp then (Λ ⟨w, h⟩ : ℂ) else 0
  have hψ : ∀ w (h : w ∈ Hp), ψ w = Λ ⟨w, h⟩ := fun w h => dite_eq_left h
  have hψV : ∀ w ∈ Hp, ψ w ∈ V := fun w h => by rw [hψ w h]; exact (Λ ⟨w, h⟩).2
  have hPψ : ∀ w ∈ Hp, P.eval (ψ w) = φ w := fun w h => by
    rw [hψ w h]; exact congrArg Subtype.val (congrFun hΛ ⟨w, h⟩)
  have hψc : ContinuousOn ψ Hp := by
    rw [continuousOn_iff_continuous_domRestrict]
    refine (continuous_subtypeVal.comp Λ.continuous).congr fun y => ?_
    rw [domRestrict_apply, hψ _ y.2]; rfl
  have hψi : InjOn ψ Hp := fun a ha b hb h => hφ.inj ha hb (by rw [← hPψ a ha, h, hPψ b hb])
  have hψd : DifferentiableOn ℂ ψ Hp := fun w hw => by
    -- `P ∘ ψ = φ` with `P' ≠ 0`
    have h0 := hne _ (hψV w hw)
    have hs := (P.hasStrictDerivAt (ψ w)).hasStrictFDerivAt_equiv h0
    set R := hs.localInverse P.eval _ _
    have hR : HasStrictDerivAt R (P.derivative.eval (ψ w))⁻¹ (P.eval (ψ w)) :=
      (P.hasStrictDerivAt (ψ w)).to_localInverse h0
    have h1 : ∀ᶠ x in 𝓝 (ψ w), R (P.eval x) = x := hs.eventually_left_inverse
    have h2 : ∀ᶠ y in 𝓝 w, R (φ y) = ψ y := by
      filter_upwards [(hψc.continuousAt (isOpen_Hp.mem_nhds hw)).eventually h1, isOpen_Hp.mem_nhds hw] with y hy hyH
      rw [← hPψ y hyH]; exact hy
    have h3 : DifferentiableAt ℂ (fun y => R (φ y)) w := by
      refine DifferentiableAt.comp (g := R) w ?_ (hφ.diff.differentiableAt (isOpen_Hp.mem_nhds hw))
      rw [← hPψ w hw]; exact hR.hasDerivAt.differentiableAt
    exact (h3.congr_of_eventuallyEq (h2.mono fun y hy => hy.symm)).differentiableWithinAt
  refine ⟨ψ, ⟨hψd, hψi, ?_⟩, hPψ, by rw [hψ _ ha, hΛ0]⟩
  -- surjectivity
  have hUo : IsOpen (ψ '' Hp) := (Conf.mk hψd hψi rfl).isOpen
  refine Subset.antisymm (by rintro _ ⟨w, hw, rfl⟩; exact hψV w hw) ?_
  set θ : ℂ → ℂ := fun z => ψ (Conf.inv φ (P.eval z)) - z with hθ
  have hθc : ContinuousOn θ V := by
    refine ContinuousOn.sub (hψc.comp (hφ.inv_diff.continuousOn.comp hPc.continuousOn fun z hz => hVs hz) fun z hz =>
      hφ.inv_mem (hVs hz)) continuousOn_id
  have hO : IsOpen (V ∩ θ ⁻¹' {0}ᶜ) := hθc.isOpen_inter_preimage hVo isOpen_compl_singleton
  refine (isPreconnected_connectedComponentIn (F := P.eval ⁻¹' V') (x := p)).subset_left_of_subset_union hUo hO ?_ ?_ ?_
  · rw [disjoint_left]
    rintro _ ⟨w, hw, rfl⟩ ⟨-, h⟩
    refine h ?_
    change ψ (Conf.inv φ (P.eval (ψ w))) - ψ w = 0
    rw [hPψ w hw, hφ.inv_map hw, sub_self]
  · intro z hz
    by_cases h : θ z = 0
    · exact Or.inl ⟨_, hφ.inv_mem (hVs hz), sub_eq_zero.1 h⟩
    · exact Or.inr ⟨hz, h⟩
  · exact ⟨p, hpV, _, ha, by rw [hψ _ ha, hΛ0]⟩

/-- The branched step: `F(z) = Q(z²)`, and `V` is the component of `F⁻¹(V')` that contains the critical point `0`. In
the disk coordinates centered at `0` and `F(0)` the map is `w ↦ w²`. -/
theorem lift_branch (Q : Polynomial ℂ) (hQ : Q.natDegree ≠ 0) {φ : ℂ → ℂ} {V' : Set ℂ} (hφ : Conf φ V')
    (h0 : φ I = Q.eval 0)
    (hne : ∀ x ∈ connectedComponentIn (Q.eval ⁻¹' V') 0, Q.derivative.eval x ≠ 0) :
    ∃ ψ, Conf ψ (connectedComponentIn ((fun z => Q.eval (z ^ 2)) ⁻¹' V') 0) ∧ ψ I = 0 ∧
      ∀ w ∈ Hp, Q.eval (ψ w ^ 2) = φ (cay (chi w ^ 2)) := by
  have hp : Q.eval 0 ∈ V' := h0 ▸ hφ.mem I_mem
  obtain ⟨φW, hW, hWQ, hW0⟩ := lift_component Q hQ hφ hp hne
  rw [← h0, hφ.inv_map I_mem] at hW0
  set W := connectedComponentIn (Q.eval ⁻¹' V') 0
  -- in the disk
  set f : ℂ → ℂ := φW ∘ cay with hf
  have hfd : DifferentiableOn ℂ f (ball 0 1) := hW.diff.comp cay_diff fun _ h => cay_mem h
  have hfi : InjOn f (ball 0 1) := hW.inj.comp cay_inj fun _ h => cay_mem h
  have hf0 : f 0 = 0 := by rw [hf, Function.comp, cay_zero, hW0]
  have hb0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  set g := dslope f 0 with hg
  have hgd : DifferentiableOn ℂ g (ball 0 1) := (differentiableOn_dslope (isOpen_ball.mem_nhds hb0)).2 hfd
  have hfg : ∀ w, f w = w * g w := fun w => by
    have := sub_smul_dslope f 0 w
    rw [hf0, sub_zero, sub_zero, smul_eq_mul] at this
    exact this.symm
  have hg0 : ∀ w ∈ ball (0 : ℂ) 1, g w ≠ 0 := fun w hw h => by
    rcases eq_or_ne w 0 with rfl | hw0
    · rw [hg, dslope_same] at h
      exact Koebe.deriv_ne_zero_of_injOn isOpen_ball hfd hfi hb0 h
    · exact hw0 (hfi hw hb0 (by rw [hfg w, h, mul_zero, hf0]))
  obtain ⟨l, -, hl', hlg⟩ := Koebe.exists_log hgd hg0
  have hl : DifferentiableOn ℂ l (ball 0 1) := fun z hz => (hl' z hz).differentiableAt.differentiableWithinAt
  obtain ⟨s₀, hs₀⟩ := IsAlgClosed.exists_pow_nat_eq (g 0) two_pos
  have hs00 : s₀ ≠ 0 := fun h => hg0 0 hb0 (by rw [← hs₀, h]; simp)
  have hsq : ∀ w ∈ ball (0 : ℂ) 1, w ^ 2 ∈ ball (0 : ℂ) 1 := fun w hw => by
    rw [mem_ball_zero_iff] at hw ⊢; rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hw two_ne_zero
  set κ : ℂ → ℂ := fun w => w * (s₀ * Complex.exp (l (w ^ 2) / 2)) with hκ
  have hκ2 : ∀ w ∈ ball (0 : ℂ) 1, κ w ^ 2 = f (w ^ 2) := fun w hw => by
    rw [hfg, hκ]; dsimp only
    have h1 : Complex.exp (l (w ^ 2) / 2) ^ 2 = g (w ^ 2) / g 0 := by
      rw [← hlg _ (hsq w hw), ← Complex.exp_natCast_mul]; congr 1; push_cast; ring
    rw [mul_pow, mul_pow, h1, hs₀, mul_div_cancel₀ _ (hg0 0 hb0)]
  have hκd : DifferentiableOn ℂ κ (ball 0 1) :=
    differentiableOn_id.mul ((((hl.comp (differentiableOn_pow 2) hsq).div_const 2).cexp).const_mul s₀)
  have hκn : ∀ w, κ (-w) = -κ w := fun w => by simp [hκ]
  have hκ0 : ∀ w, κ w = 0 → w = 0 := fun w h => by simpa [hκ, Complex.exp_ne_zero, hs00] using h
  have hκi : InjOn κ (ball 0 1) := fun a ha b hb h => by
    have h1 : a ^ 2 = b ^ 2 := hfi (hsq a ha) (hsq b hb) (by rw [← hκ2 a ha, h, hκ2 b hb])
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h1 with h2 | h2
    · exact h2
    · rw [h2, hκn] at h
      have h3 : b = 0 := hκ0 b (by linear_combination -h / 2)
      rw [h2, h3, neg_zero]
  have himg : κ '' ball 0 1 = connectedComponentIn ((fun z => Q.eval (z ^ 2)) ⁻¹' V') 0 := by
    apply Subset.antisymm
    · refine ((convex_ball (0 : ℂ) 1).isPreconnected.image κ hκd.continuousOn).subset_connectedComponentIn
        ⟨0, hb0, by simp [hκ]⟩ ?_
      rintro _ ⟨w, hw, rfl⟩
      change Q.eval (κ w ^ 2) ∈ V'
      rw [hκ2 w hw]
      have h1 : f (w ^ 2) ∈ W := hW.mem (cay_mem (hsq w hw))
      have h2 : W ⊆ Q.eval ⁻¹' V' := connectedComponentIn_subset _ _
      exact h2 h1
    · intro z hz
      have h1 : z ^ 2 ∈ W := by
        have h2 : IsPreconnected ((fun z : ℂ => z ^ 2) '' connectedComponentIn ((fun z => Q.eval (z ^ 2)) ⁻¹' V') 0) :=
          isPreconnected_connectedComponentIn.image _ (continuous_pow 2).continuousOn
        refine h2.subset_connectedComponentIn ⟨0, mem_connectedComponentIn (by simpa using hp), by simp⟩ ?_
          (mem_image_of_mem _ hz)
        rintro _ ⟨x, hx, rfl⟩
        have h3 : connectedComponentIn ((fun z => Q.eval (z ^ 2)) ⁻¹' V') 0 ⊆ (fun z => Q.eval (z ^ 2)) ⁻¹' V' :=
          connectedComponentIn_subset _ _
        exact h3 hx
      rw [← hW.img] at h1
      obtain ⟨x, hx, hxz⟩ := h1
      -- a square root of the disk coordinate
      obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq (chi x) two_pos
      have hwb : w ∈ ball (0 : ℂ) 1 := by
        have := chi_mem hx
        rw [← hw, mem_ball_zero_iff, norm_pow] at this
        rw [mem_ball_zero_iff]
        by_contra h; push Not at h
        exact absurd this (not_lt.2 (one_le_pow₀ h))
      have h3 : κ w ^ 2 = z ^ 2 := by
        rw [hκ2 w hwb, hw, hf, Function.comp, cay_chi hx, hxz]
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 h3 with h4 | h4
      · exact ⟨w, hwb, h4⟩
      · exact ⟨-w, by simpa using hwb, by rw [hκn, h4, neg_neg]⟩
  refine ⟨κ ∘ chi, himg ▸ conf_of_disk hκd hκi, by simp [chi_I, hκ], fun w hw => ?_⟩
  rw [Function.comp, hκ2 _ (chi_mem hw)]
  exact hWQ _ (cay_mem (hsq _ (chi_mem hw)))

/-- The model of the branched step costs at most `log 2`: `log ((1+t)²/(1+t²)) ≤ log 2`. -/
lemma dist_sq_le (w b : ℍ) (h : (b : ℂ) = cay (chi w ^ 2)) :
    dist w UpperHalfPlane.I ≤ dist b UpperHalfPlane.I + Real.log 2 := by
  have hw : ‖chi w‖ < 1 := by simpa using chi_mem (coe_mem w)
  have h0 := norm_nonneg (chi w)
  have h1 : chi w ^ 2 ∈ ball (0 : ℂ) 1 := by
    rw [mem_ball_zero_iff, norm_pow]; exact pow_lt_one₀ h0 hw two_ne_zero
  have h2 : ‖chi w‖ ^ 2 < 1 := pow_lt_one₀ h0 hw two_ne_zero
  rw [dist_I w, dist_I b, h, chi_cay h1, norm_pow,
    ← Real.log_mul (div_pos (by positivity) (by linarith)).ne' two_ne_zero]
  refine Real.log_le_log (div_pos (by positivity) (by linarith)) ?_
  rw [div_mul_eq_mul_div, div_le_div_iff₀ (by linarith) (by linarith)]
  nlinarith [mul_nonneg (sub_nonneg.2 hw.le) (sq_nonneg (1 - ‖chi w‖))]

/-! ## Proposition 18.8 -/

/-- The bookkeeping in the proof of Proposition 18.8. `D j X`: the diameter of `K_j` in `V_j` is at most `X`; `R j X`:
the distances from `0` in `V_j` to `K_j` are at most `X`; `br j`: the step `j` branches. At most `2 CB` branching steps
double the diameter; over the block of the other branching steps it at most doubles and increases by `4 m log 7`. -/
lemma recursion {a m CB L : ℕ} (hma : m < a) {D R : ℕ → ℝ → Prop} {br : ℕ → Prop}
    (hD : ∀ j X Y, D j X → X ≤ Y → D j Y) (hR : ∀ j X Y, R j X → X ≤ Y → R j Y)
    (h0 : D 0 (2 * Real.log (4 * m + 1)))
    (hc : ∀ j < L, ¬ br (j + 1) → ∀ X, D j X → D (j + 1) X)
    (hb : ∀ j < L, br (j + 1) → (a ≤ j + 1 + m ∧ j + 1 ≤ a + m) ∧ ∀ X, D j X → R (j + 1) (X + Real.log 2))
    (hRD : ∀ j ≤ L, br j → ∀ X, R j X → D j (2 * X))
    (hin : ∀ j < L, 1 ≤ j → a + CB ≤ j + m → j + CB ≤ a + m → br (j + 1) →
      br j ∧ ∀ X, R j X → R (j + 1) (X + Real.log 7)) :
    ∀ j ≤ L, D j (2 ^ (2 * CB + 1) * (2 * Real.log (4 * m + 1) + 4 * m * Real.log 7 + 3 * Real.log 2)) := by
  have l2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have l7 : 0 < Real.log 7 := Real.log_pos (by norm_num)
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have l4 : 0 ≤ Real.log (4 * m + 1) := Real.log_nonneg (by linarith)
  set M0 := 2 * Real.log (4 * m + 1) + 3 * Real.log 2 with hM0
  have hM0p : 0 < M0 := by positivity
  have hm7 : 0 ≤ 4 * m * Real.log 7 := by positivity
  -- a branching step: `Δ + 3 log 2` at most doubles
  have dbl : ∀ j < L, br (j + 1) → ∀ X, D j (X - 3 * Real.log 2) → D (j + 1) (2 * X - 3 * Real.log 2) :=
    fun j hj hbr X hX => hD _ _ _ (hRD _ hj hbr _ ((hb j hj hbr).2 _ hX)) (by linarith)
  have pm : ∀ {i k : ℕ}, i ≤ k → (2 : ℝ) ^ i ≤ 2 ^ k := fun h => pow_le_pow_right₀ (by norm_num) h
  rcases lt_or_ge m CB with hCB | hCB
  · -- no block
    have inv : ∀ j ≤ L, D j (2 ^ (min (j + m + 1 - a) (2 * m + 1)) * M0 - 3 * Real.log 2) := by
      intro j
      induction j with
      | zero => intro _; refine hD _ _ _ h0 ?_
                have : (0 + m + 1 - a) = 0 := by omega
                rw [this]; simp [hM0]
      | succ j ih =>
        intro hj
        have ih := ih (by omega)
        by_cases hbr : br (j + 1)
        · have h1 := (hb j hj hbr).1
          have e : min (j + 1 + m + 1 - a) (2 * m + 1) = min (j + m + 1 - a) (2 * m + 1) + 1 := by omega
          rw [e, pow_succ]
          exact hD _ _ _ (dbl j hj hbr _ ih) (by linarith)
        · refine hD _ _ _ (hc j hj hbr _ ih) ?_
          have := mul_le_mul_of_nonneg_right (pm (show min (j + m + 1 - a) (2 * m + 1) ≤
            min (j + 1 + m + 1 - a) (2 * m + 1) by omega)) hM0p.le
          linarith
    intro j hj
    refine hD _ _ _ (inv j hj) ?_
    have h1 := mul_le_mul_of_nonneg_right (pm (show min (j + m + 1 - a) (2 * m + 1) ≤ 2 * CB + 1 by omega)) hM0p.le
    have h2 : 0 ≤ (2 : ℝ) ^ (2 * CB + 1) * (4 * m * Real.log 7) := by positivity
    have : (2 : ℝ) ^ (2 * CB + 1) * (2 * Real.log (4 * m + 1) + 4 * m * Real.log 7 + 3 * Real.log 2)
      = 2 ^ (2 * CB + 1) * M0 + 2 ^ (2 * CB + 1) * (4 * m * Real.log 7) := by rw [hM0]; ring
    linarith
  · set R0 := 2 ^ CB * M0 - 3 * Real.log 2 with hR0
    set B := 2 * (R0 + Real.log 2 + 2 * m * Real.log 7) with hB
    have hone : (1 : ℝ) ≤ 2 ^ CB := one_le_pow₀ (by norm_num)
    have hR0p : 0 ≤ R0 := by
      have : 1 * M0 ≤ 2 ^ CB * M0 := mul_le_mul_of_nonneg_right hone hM0p.le
      linarith
    have hB0 : R0 ≤ B := by rw [hB]; nlinarith
    set lo := a + CB - m with hlo
    set hi := a + m - CB with hhi
    have inv : ∀ j ≤ L, (j < lo → D j (2 ^ (min (j + m + 1 - a) CB) * M0 - 3 * Real.log 2)) ∧
        (lo ≤ j → j ≤ hi → D j B ∧ (br j → R j (R0 + Real.log 2 + (j - lo : ℕ) * Real.log 7))) ∧
        (hi < j → D j (2 ^ (min (j - hi) CB) * (B + 3 * Real.log 2) - 3 * Real.log 2)) := by
      intro j
      induction j with
      | zero =>
        intro _
        refine ⟨fun _ => hD _ _ _ h0 ?_, fun h => absurd h (by omega), fun h => absurd h (by omega)⟩
        have : (0 + m + 1 - a) = 0 := by omega
        rw [this]; simp [hM0]
      | succ j ih =>
        intro hj
        obtain ⟨i1, i2, i3⟩ := ih (by omega)
        have hs : ∀ {i : ℕ}, i ≤ 2 * m → R0 + Real.log 2 + (i : ℝ) * Real.log 7 ≤ B / 2 := fun {i} h => by
          have : (i : ℝ) ≤ 2 * m := by exact_mod_cast h
          rw [hB]; nlinarith
        refine ⟨fun h => ?_, fun h h' => ?_, fun h => ?_⟩
        · have ih := i1 (by omega)
          by_cases hbr : br (j + 1)
          · have h1 := (hb j hj hbr).1
            have e : min (j + 1 + m + 1 - a) CB = min (j + m + 1 - a) CB + 1 := by omega
            rw [e, pow_succ]
            exact hD _ _ _ (dbl j hj hbr _ ih) (by linarith)
          · refine hD _ _ _ (hc j hj hbr _ ih) ?_
            have := mul_le_mul_of_nonneg_right (pm (show min (j + m + 1 - a) CB ≤
              min (j + 1 + m + 1 - a) CB by omega)) hM0p.le
            linarith
        · rcases Nat.lt_or_ge j lo with hjl | hjl
          · -- the first index of the block
            have ih : D j R0 := by
              refine hD _ _ _ (i1 hjl) ?_
              have := mul_le_mul_of_nonneg_right (pm (show min (j + m + 1 - a) CB ≤ CB by omega)) hM0p.le
              linarith
            by_cases hbr : br (j + 1)
            · have h1 := (hb j hj hbr).2 _ ih
              have h2 : R (j + 1) (R0 + Real.log 2 + (j + 1 - lo : ℕ) * Real.log 7) :=
                hR _ _ _ h1 (by have : (0 : ℝ) ≤ (j + 1 - lo : ℕ) * Real.log 7 := by positivity
                                linarith)
              exact ⟨hD _ _ _ (hRD _ hj hbr _ h2) (by linarith [hs (i := j + 1 - lo) (by omega)]), fun _ => h2⟩
            · exact ⟨hD _ _ _ (hc j hj hbr _ ih) hB0, fun h => absurd h hbr⟩
          · obtain ⟨ih, ihR⟩ := i2 hjl (by omega)
            by_cases hbr : br (j + 1)
            · obtain ⟨h1, h2⟩ := hin j hj (by omega) (by omega) (by omega) hbr
              have h3 := h2 _ (ihR h1)
              have h4 : R (j + 1) (R0 + Real.log 2 + (j + 1 - lo : ℕ) * Real.log 7) := by
                refine hR _ _ _ h3 (le_of_eq ?_)
                have : j + 1 - lo = (j - lo) + 1 := by omega
                rw [this]; push_cast; ring
              exact ⟨hD _ _ _ (hRD _ hj hbr _ h4) (by linarith [hs (i := j + 1 - lo) (by omega)]), fun _ => h4⟩
            · exact ⟨hc j hj hbr _ ih, fun h => absurd h hbr⟩
        · have ih : D j (2 ^ (min (j - hi) CB) * (B + 3 * Real.log 2) - 3 * Real.log 2) := by
            rcases Nat.lt_or_ge hi j with hjh | hjh
            · exact i3 hjh
            · refine hD _ _ _ (i2 (by omega) hjh).1 ?_
              have : (1 : ℝ) ≤ 2 ^ (min (j - hi) CB) := one_le_pow₀ (by norm_num)
              nlinarith
          have hBp : 0 ≤ B + 3 * Real.log 2 := by linarith
          by_cases hbr : br (j + 1)
          · have h1 := (hb j hj hbr).1
            have e : min (j + 1 - hi) CB = min (j - hi) CB + 1 := by omega
            rw [e, pow_succ]
            exact hD _ _ _ (dbl j hj hbr _ ih) (by linarith)
          · refine hD _ _ _ (hc j hj hbr _ ih) ?_
            have := mul_le_mul_of_nonneg_right (pm (show min (j - hi) CB ≤ min (j + 1 - hi) CB by omega)) hBp
            linarith
    intro j hj
    obtain ⟨i1, i2, i3⟩ := inv j hj
    have e : (2 : ℝ) ^ (2 * CB + 1) * (2 * Real.log (4 * m + 1) + 4 * m * Real.log 7 + 3 * Real.log 2)
      = 2 ^ CB * (2 * 2 ^ CB) * M0 + 2 ^ CB * (2 * 2 ^ CB) * (4 * m * Real.log 7) := by
      rw [hM0, pow_succ, two_mul, pow_add]; ring
    rw [e]
    set P : ℝ := 2 ^ CB with hP
    have hBv : B + 3 * Real.log 2 = 2 * P * M0 - Real.log 2 + 4 * m * Real.log 7 := by rw [hB, hR0]; ring
    have p1 : P * M0 ≤ P * (2 * P) * M0 := by nlinarith [mul_nonneg (by linarith : 0 ≤ P) hM0p.le]
    have p2 : 4 * m * Real.log 7 ≤ P * (4 * m * Real.log 7) := by nlinarith
    have p3 : P * (4 * m * Real.log 7) ≤ P * (2 * P) * (4 * m * Real.log 7) := by
      have : 0 ≤ P * (4 * m * Real.log 7) := by positivity
      nlinarith
    have hBp : 0 ≤ B + 3 * Real.log 2 := by linarith
    have p4 : P * (B + 3 * Real.log 2) ≤ P * (2 * P) * M0 + P * (4 * m * Real.log 7) := by
      rw [hBv]; nlinarith
    have p5 : B + 3 * Real.log 2 ≤ P * (B + 3 * Real.log 2) := by nlinarith
    rcases Nat.lt_or_ge j lo with h | h
    · refine hD _ _ _ (i1 h) ?_
      have := mul_le_mul_of_nonneg_right (pm (show min (j + m + 1 - a) CB ≤ CB by omega)) hM0p.le
      linarith
    · rcases Nat.lt_or_ge hi j with h' | h'
      · refine hD _ _ _ (i3 h') ?_
        have := mul_le_mul_of_nonneg_right (pm (show min (j - hi) CB ≤ CB by omega)) hBp
        linarith
      · exact hD _ _ _ (i2 h h').1 (by linarith)

lemma comp_mem_eq {X : Set ℂ} {x : ℂ} {T : Set ℂ} (hT : IsPreconnected T) (hTX : T ⊆ X) {y : ℂ} (hy : y ∈ T)
    (hyx : y ∈ connectedComponentIn X x) : T ⊆ connectedComponentIn X x := by
  rw [connectedComponentIn_eq hyx]; exact hT.subset_connectedComponentIn hy hTX

lemma of_mem_comp {F : ℂ → ℂ} {X : Set ℂ} {x z : ℂ} (h : z ∈ connectedComponentIn (F ⁻¹' X) x) : F z ∈ X :=
  connectedComponentIn_subset (F ⁻¹' X) x h

/-- Components of iterated preimages, one step at a time. -/
lemma comp_succ {F : ℂ → ℂ} (hF : Continuous F) (j : ℕ) {Ω : Set ℂ} {x : ℂ} (hx : F^[j + 1] x ∈ Ω) :
    connectedComponentIn (F^[j + 1] ⁻¹' Ω) x
      = connectedComponentIn (F ⁻¹' connectedComponentIn (F^[j] ⁻¹' Ω) (F x)) x := by
  have hx' : F^[j] (F x) ∈ Ω := by rwa [← Function.iterate_succ_apply]
  apply Subset.antisymm
  · refine isPreconnected_connectedComponentIn.subset_connectedComponentIn (mem_connectedComponentIn hx) ?_
    rw [← image_subset_iff]
    refine (isPreconnected_connectedComponentIn.image F hF.continuousOn).subset_connectedComponentIn
      ⟨x, mem_connectedComponentIn hx, rfl⟩ ?_
    rintro _ ⟨y, hy, rfl⟩
    have := connectedComponentIn_subset (F^[j + 1] ⁻¹' Ω) x hy
    rwa [mem_preimage, Function.iterate_succ_apply] at this
  · refine isPreconnected_connectedComponentIn.subset_connectedComponentIn
      (mem_connectedComponentIn (mem_connectedComponentIn hx')) fun y hy => ?_
    have h1 := connectedComponentIn_subset (F ⁻¹' connectedComponentIn (F^[j] ⁻¹' Ω) (F x)) x hy
    have h2 := connectedComponentIn_subset (F^[j] ⁻¹' Ω) (F x) h1
    rwa [mem_preimage, ← Function.iterate_succ_apply] at h2

/-- The constant of Proposition 18.8. -/
noncomputable def COm (CB : ℕ) : ℝ := 2 ^ (2 * CB + 1) * (8 + 4 * Real.log 7 + 3 * Real.log 2)

/-- **Proposition 18.8**, the geometric statement. `F(z) = Q(z²)` maps `D` into itself, no critical point of `F` other
than `0` is ever mapped into `D`, `Φ` is the Riemann map of `D` with `Φ(i) = 0`, `Φ(2i) = F(0)`, and `|ϕ| < CB` on the
hyperbolic ball of radius `log 4` about `0`. -/
theorem inverse_diameter (Q : Polynomial ℂ) (hQ : Q.natDegree ≠ 0) {F : ℂ → ℂ} (hFQ : ∀ z, F z = Q.eval (z ^ 2))
    {D : Set ℂ} {ϕ Φ : ℂ → ℂ} (hΦ : Conf Φ D) (hΦI : Φ I = 0) (hΦ2 : Φ (2 * I) = F 0) (hFD : MapsTo F D D)
    (hcrit : ∀ z, Q.derivative.eval (z ^ 2) = 0 → ∀ i, F^[i + 1] z ∉ D)
    (hϕ : ∀ z ∈ D, ϕ (F z) = ϕ z + 1) (hϕ0 : ϕ 0 = 0) {CB : ℕ}
    (hCB : ∀ ζ : ℍ, dist ζ UpperHalfPlane.I < Real.log 4 → ‖ϕ (Φ ζ)‖ < CB)
    {a m : ℕ} (hma : m < a) {Ω : Set ℂ}
    (hΩ : Ω = connectedComponentIn {z | z ∈ D ∧ ϕ z ∈ ball (a : ℂ) (m + 1 / 2)} (F^[a] 0))
    (hu : ∀ j : ℕ, ‖(j : ℂ) - a‖ < m + 1 / 2 → F^[j] 0 ∈ Ω)
    {φ₀ : ℂ → ℂ} (hφ₀ : Conf φ₀ Ω) (hφ₀ϕ : ∀ w ∈ Hp, ϕ (φ₀ w) = a + (m + 1 / 2) * chi w)
    (L : ℕ) {p : ℂ} (hp : F^[L] p ∈ Ω) :
    (∃ φ, Conf φ (connectedComponentIn (F^[L] ⁻¹' Ω) p)) ∧
      ∀ z ∈ connectedComponentIn (F^[L] ⁻¹' Ω) p, ∀ w ∈ connectedComponentIn (F^[L] ⁻¹' Ω) p,
        ‖ϕ (F^[L] z) - a‖ ≤ m → ‖ϕ (F^[L] w) - a‖ ≤ m →
          hypDist (connectedComponentIn (F^[L] ⁻¹' Ω) p) z w ≤ COm CB * (m + 1) := by
  have hFc : Continuous F := by
    have : F = fun z => Q.eval (z ^ 2) := funext hFQ
    rw [this]; exact Q.continuous.comp (continuous_pow 2)
  have hΩs : Ω ⊆ {z | z ∈ D ∧ ϕ z ∈ ball (a : ℂ) (m + 1 / 2)} := hΩ ▸ connectedComponentIn_subset _ _
  have h0D : (0 : ℂ) ∈ D := hΦI ▸ hΦ.mem I_mem
  have hiD : ∀ z ∈ D, ∀ j, F^[j] z ∈ D ∧ ϕ (F^[j] z) = ϕ z + j := fun z hz j => by
    induction j with
    | zero => simp [hz]
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      exact ⟨hFD ih.1, by rw [hϕ _ ih.1, ih.2]; push_cast; ring⟩
  have hϕu : ∀ j, ϕ (F^[j] 0) = j := fun j => by rw [(hiD 0 h0D j).2, hϕ0, zero_add]
  have hint : ∀ j : ℕ, ‖(j : ℂ) - a‖ < m + 1 / 2 → a ≤ j + m ∧ j ≤ a + m := fun j hj => by
    have e : (j : ℂ) - a = ((j - a : ℝ) : ℂ) := by push_cast; ring
    rw [e, Complex.norm_real, Real.norm_eq_abs, abs_lt] at hj
    have h1 : (a : ℝ) < j + m + 1 := by linarith [hj.1]
    have h2 : (j : ℝ) < a + m + 1 := by linarith [hj.2]
    have h1' : a < j + m + 1 := by exact_mod_cast h1
    have h2' : j < a + m + 1 := by exact_mod_cast h2
    omega
  have hint' : ∀ j : ℕ, a ≤ j + m → j ≤ a + m → ‖(j : ℂ) - a‖ ≤ m := fun j h1 h2 => by
    have e : (j : ℂ) - a = ((j - a : ℝ) : ℂ) := by push_cast; ring
    have h1' : (a : ℝ) ≤ j + m := by exact_mod_cast h1
    have h2' : (j : ℝ) ≤ a + m := by exact_mod_cast h2
    rw [e, Complex.norm_real, Real.norm_eq_abs, abs_le]; constructor <;> linarith
  -- the chain of components
  set x : ℕ → ℂ := fun j => F^[L - j] p with hx
  have hxj : ∀ j ≤ L, F^[j] (x j) ∈ Ω := fun j hj => by
    rw [hx]; dsimp only
    rw [← Function.iterate_add_apply, Nat.add_sub_cancel' hj]; exact hp
  have hxs : ∀ j < L, x j = F (x (j + 1)) := fun j hj => by
    have e : L - j = (L - (j + 1)) + 1 := by omega
    change F^[L - j] p = F (F^[L - (j + 1)] p)
    rw [e, Function.iterate_succ_apply']
  set V : ℕ → Set ℂ := fun j => connectedComponentIn (F^[j] ⁻¹' Ω) (x j) with hV
  have hVs : ∀ j, V j ⊆ F^[j] ⁻¹' Ω := fun j => connectedComponentIn_subset _ _
  have hVsucc : ∀ j < L, V (j + 1) = connectedComponentIn (F ⁻¹' V j) (x (j + 1)) := fun j hj => by
    rw [hV]; dsimp only
    rw [comp_succ hFc j (hxj _ hj), ← hxs j hj]
  have hVF : ∀ j < L, ∀ z ∈ V (j + 1), F z ∈ V j := fun j hj z hz => by
    rw [hVsucc j hj] at hz; exact of_mem_comp hz
  -- one step
  have stepc : ∀ j < L, ∀ φ, Conf φ (V j) → (0 : ℂ) ∉ V (j + 1) →
      ∃ ψ, Conf ψ (V (j + 1)) ∧ ∀ w ∈ Hp, F (ψ w) = φ w := by
    intro j hj φ hφ h0
    set P := Q.comp (Polynomial.X ^ 2) with hP
    have hPF : ∀ z, P.eval z = F z := fun z => by rw [hP, hFQ]; simp
    have hPF' : (fun z => P.eval z) = F := funext hPF
    have hPd : P.natDegree ≠ 0 := by
      rw [hP, Polynomial.natDegree_comp, Polynomial.natDegree_X_pow]; omega
    have hpV : P.eval (x (j + 1)) ∈ V j := by
      rw [hPF, ← hxs j hj]; exact mem_connectedComponentIn (hxj j hj.le)
    have hVe : connectedComponentIn (P.eval ⁻¹' V j) (x (j + 1)) = V (j + 1) := by
      rw [hVsucc j hj, ← hPF']
    obtain ⟨ψ, h1, h2, -⟩ := lift_component P hPd hφ hpV (by
      rw [hVe]
      intro y hy hy0
      have h3 : P.derivative.eval y = 2 * y * Q.derivative.eval (y ^ 2) := by
        rw [hP, Polynomial.derivative_comp]; simp
        exact Or.inl (Or.inl (by norm_num))
      rw [h3] at hy0
      rcases mul_eq_zero.1 hy0 with h4 | h4
      · have : y = 0 := by simpa using h4
        exact h0 (this ▸ hy)
      · exact hcrit y h4 j (hΩs (hVs _ hy)).1)
    exact ⟨ψ, hVe ▸ h1, fun w hw => by rw [← hPF]; exact h2 w hw⟩
  have stepb : ∀ j < L, ∀ φ, Conf φ (V j) → (0 : ℂ) ∈ V (j + 1) → φ I = F 0 →
      ∃ ψ, Conf ψ (V (j + 1)) ∧ ψ I = 0 ∧ ∀ w ∈ Hp, F (ψ w) = φ (cay (chi w ^ 2)) := by
    intro j hj φ hφ h0 hφI
    have hVe : connectedComponentIn ((fun z => Q.eval (z ^ 2)) ⁻¹' V j) 0 = V (j + 1) := by
      rw [← (funext hFQ : F = fun z => Q.eval (z ^ 2)), hVsucc j hj]
      rw [hVsucc j hj] at h0
      exact (connectedComponentIn_eq h0).symm
    obtain ⟨ψ, h1, h2, h3⟩ := lift_branch Q hQ hφ (by rw [hφI, hFQ]; simp) (by
      intro y hy hy0
      obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq y two_pos
      rw [← hz] at hy0
      have h4 : F z ∈ V j := by rw [hFQ, hz]; exact of_mem_comp hy
      have h5 := hVs j h4
      rw [mem_preimage, ← Function.iterate_succ_apply] at h5
      exact hcrit z hy0 j (hΩs h5).1)
    exact ⟨ψ, hVe ▸ h1, h2, fun w hw => by rw [hFQ]; exact h3 w hw⟩
  have hV0 : V 0 = Ω := by
    have h1 : x 0 ∈ Ω := hxj 0 (Nat.zero_le _)
    have h2 : IsPreconnected Ω := hφ₀.isPreconnected
    rw [hV]; dsimp only
    rw [Function.iterate_zero, preimage_id]
    exact Subset.antisymm (connectedComponentIn_subset _ _) (h2.subset_connectedComponentIn h1 subset_rfl)
  have hconf : ∀ j ≤ L, ∃ φ, Conf φ (V j) := by
    intro j
    induction j with
    | zero => exact fun _ => ⟨φ₀, hV0.symm ▸ hφ₀⟩
    | succ j ih =>
      intro hj
      obtain ⟨φ, hφ⟩ := ih (by omega)
      by_cases h0 : (0 : ℂ) ∈ V (j + 1)
      · obtain ⟨φ', h1, h2⟩ := hφ.exists_center (hVF j hj 0 h0)
        obtain ⟨ψ, h3, -⟩ := stepb j hj φ' h1 h0 h2
        exact ⟨ψ, h3⟩
      · obtain ⟨ψ, h3, -⟩ := stepc j hj φ hφ h0
        exact ⟨ψ, h3⟩
  -- the diameters
  set K : ℕ → Set ℂ := fun j => {z | z ∈ V j ∧ ‖ϕ (F^[j] z) - a‖ ≤ m} with hK
  have hKF : ∀ j < L, ∀ z ∈ K (j + 1), F z ∈ K j := fun j hj z hz =>
    ⟨hVF j hj z hz.1, by have := hz.2; rwa [Function.iterate_succ_apply] at this⟩
  have hbr : ∀ j < L, (0 : ℂ) ∈ V (j + 1) → (a ≤ j + 1 + m ∧ j + 1 ≤ a + m) ∧ F 0 ∈ K j := by
    intro j hj h0
    have h1 := (hΩs (hVs _ h0)).2
    rw [hϕu, mem_ball, dist_eq_norm] at h1
    have h2 := hint _ h1
    have h3 := hint' _ h2.1 h2.2
    refine ⟨h2, hVF j hj 0 h0, ?_⟩
    rw [← Function.iterate_succ_apply, hϕu]; exact h3
  have tri : ∀ j ≤ L, ∀ x ∈ V j, ∀ y ∈ V j, ∀ z ∈ V j,
      hypDist (V j) x z ≤ hypDist (V j) x y + hypDist (V j) y z ∧ hypDist (V j) x y = hypDist (V j) y x := by
    intro j hj x hx y hy z hz
    obtain ⟨φ, hφ⟩ := hconf j hj
    have e1 : φ (⟨_, hφ.inv_mem hx⟩ : ℍ) = x := hφ.map_inv hx
    have e2 : φ (⟨_, hφ.inv_mem hy⟩ : ℍ) = y := hφ.map_inv hy
    have e3 : φ (⟨_, hφ.inv_mem hz⟩ : ℍ) = z := hφ.map_inv hz
    rw [← e1, ← e2, ← e3, hφ.hypDist_eq, hφ.hypDist_eq, hφ.hypDist_eq, hφ.hypDist_eq]
    exact ⟨dist_triangle _ _ _, dist_comm _ _⟩
  -- (18.2)
  have h182 : ∀ j < L, (0 : ℂ) ∈ V (j + 1) → ∀ z ∈ V (j + 1),
      hypDist (V (j + 1)) 0 z ≤ hypDist (V j) (F 0) (F z) + Real.log 2 := by
    intro j hj h0 z hz
    obtain ⟨φ, hφ⟩ := hconf j hj.le
    obtain ⟨φ', h1, h2⟩ := hφ.exists_center (hVF j hj 0 h0)
    obtain ⟨ψ, h3, h4, h5⟩ := stepb j hj φ' h1 h0 h2
    set w : ℍ := ⟨_, h3.inv_mem hz⟩ with hw
    have e1 : ψ w = z := h3.map_inv hz
    have hs : chi w ^ 2 ∈ ball (0 : ℂ) 1 := by
      have := chi_mem (coe_mem w)
      rw [mem_ball_zero_iff] at this ⊢; rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) this two_ne_zero
    set b : ℍ := ⟨_, cay_mem hs⟩ with hb
    have e2 : φ' b = F z := by rw [← e1]; exact (h5 w (coe_mem w)).symm
    have e3 : ψ (UpperHalfPlane.I : ℍ) = 0 := by rw [UpperHalfPlane.coe_I, h4]
    have e4 : φ' (UpperHalfPlane.I : ℍ) = F 0 := by rw [UpperHalfPlane.coe_I, h2]
    calc hypDist (V (j + 1)) 0 z = dist UpperHalfPlane.I w := by rw [← e1, ← e3, h3.hypDist_eq]
      _ = dist w UpperHalfPlane.I := dist_comm _ _
      _ ≤ dist b UpperHalfPlane.I + Real.log 2 := dist_sq_le w b rfl
      _ = dist UpperHalfPlane.I b + Real.log 2 := by rw [dist_comm]
      _ = _ := by rw [← e2, ← e4, h1.hypDist_eq]
  -- the ball `B`
  have h2I : (2 * I : ℂ) = cay (1 / 3) := by rw [cay]; field_simp; ring
  have hBcay : ∀ w ∈ ball (0 : ℂ) 1, (3 / 5 : ℂ) * w ∈ ball (0 : ℂ) 1 := fun w hw => by
    rw [mem_ball_zero_iff] at hw ⊢; rw [norm_mul]; norm_num; linarith
  set ιB : ℂ → ℂ := fun w => Φ (cay (3 / 5 * w)) with hιB
  have hιd : DifferentiableOn ℂ ιB (ball 0 1) :=
    hΦ.diff.comp (cay_diff.comp (by fun_prop) hBcay) fun w hw => cay_mem (hBcay w hw)
  have hιϕ : ∀ w ∈ ball (0 : ℂ) 1, ιB w ∈ D ∧ ‖ϕ (ιB w)‖ < CB := fun w hw => by
    have h1 := cay_mem (hBcay w hw)
    refine ⟨hΦ.mem h1, hCB (⟨cay (3 / 5 * w), h1⟩ : ℍ) ?_⟩
    have hw' : ‖w‖ < 1 := by simpa using hw
    rw [dist_I]
    change Real.log ((1 + ‖chi (cay (3 / 5 * w))‖) / (1 - ‖chi (cay (3 / 5 * w))‖)) < _
    rw [chi_cay (hBcay w hw), norm_mul]
    have : ‖(3 / 5 : ℂ)‖ = 3 / 5 := by norm_num
    rw [this]
    have h0 := norm_nonneg w
    refine Real.log_lt_log (div_pos (by linarith) (by linarith)) ?_
    rw [div_lt_iff₀ (by linarith)]; linarith
  have hin : ∀ j ≤ L, 1 ≤ j → a + CB ≤ j + m → j + CB ≤ a + m → F 0 ∈ V j →
      (0 : ℂ) ∈ V j ∧ hypDist (V j) (F 0) 0 ≤ Real.log (7 / 2) := by
    intro j hj hj1 h1 h2 h0
    have hB : ιB '' ball 0 1 ⊆ V j := by
      have hc : IsPreconnected (ιB '' ball 0 1) := (convex_ball (0 : ℂ) 1).isPreconnected.image _ hιd.continuousOn
      have h59 : (5 / 9 : ℂ) ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff]; norm_num
      refine comp_mem_eq hc ?_ ⟨5 / 9, h59, ?_⟩ h0
      · rw [← image_subset_iff, hΩ]
        have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
        refine comp_mem_eq (hc.image _ (hFc.iterate j).continuousOn) ?_
          ⟨0, ⟨0, h00, by rw [hιB]; simp [cay_zero, hΦI]⟩, rfl⟩ ?_
        · rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
          obtain ⟨h3, h4⟩ := hιϕ w hw
          refine ⟨(hiD _ h3 j).1, ?_⟩
          rw [(hiD _ h3 j).2, mem_ball, dist_eq_norm]
          have e : ϕ (ιB w) + j - a = ϕ (ιB w) + ((j - a : ℝ) : ℂ) := by push_cast; ring
          have h5 : |(j - a : ℝ)| ≤ m - CB := by
            have h1' : (a : ℝ) + CB ≤ j + m := by exact_mod_cast h1
            have h2' : (j : ℝ) + CB ≤ a + m := by exact_mod_cast h2
            rw [abs_le]; constructor <;> linarith
          rw [e]
          refine (norm_add_le _ _).trans_lt ?_
          rw [Complex.norm_real, Real.norm_eq_abs]; linarith
        · rw [← hΩ]
          exact hu j ((hint' j (by omega) (by omega)).trans_lt (by linarith))
      · rw [hιB]; dsimp only
        have : (3 / 5 * (5 / 9) : ℂ) = 1 / 3 := by norm_num
        rw [this, ← h2I, hΦ2]
    have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
    have hι0 : ιB 0 = 0 := by rw [hιB]; simp [cay_zero, hΦI]
    have h0V : (0 : ℂ) ∈ V j := hB ⟨0, h00, hι0⟩
    refine ⟨h0V, ?_⟩
    obtain ⟨φ, hφ⟩ := hconf j hj
    obtain ⟨ψ, h3, h4⟩ := hφ.exists_center h0V
    -- Schwarz' lemma for the inclusion of `B`
    set q : ℂ → ℂ := fun w => chi (Conf.inv ψ (ιB w)) with hq
    have hqd : DifferentiableOn ℂ q (ball 0 1) :=
      chi_diff.comp (h3.inv_diff.comp hιd fun w hw => hB (mem_image_of_mem _ hw)) fun w hw =>
        h3.inv_mem (hB (mem_image_of_mem _ hw))
    have hqm : MapsTo q (ball 0 1) (closedBall 0 1) := fun w hw =>
      ball_subset_closedBall (chi_mem (h3.inv_mem (hB (mem_image_of_mem _ hw))))
    have hq0 : q 0 = 0 := by
      rw [hq]; dsimp only
      have h6 := h3.inv_map I_mem
      rw [h4] at h6
      rw [hι0, h6, chi_I]
    have h5 := Complex.norm_le_norm_of_mapsTo_ball hqd hqm hq0 (z := 5 / 9) (by norm_num)
    have h6 : ιB (5 / 9) = F 0 := by
      rw [hιB]; dsimp only
      have : (3 / 5 * (5 / 9) : ℂ) = 1 / 3 := by norm_num
      rw [this, ← h2I, hΦ2]
    set w : ℍ := ⟨_, h3.inv_mem h0⟩ with hw
    have h7 : ‖chi w‖ ≤ 5 / 9 := by
      have e : q (5 / 9) = chi w := by rw [hq]; dsimp only; rw [h6]
      rw [e] at h5; refine h5.trans (le_of_eq ?_); norm_num
    have e1 : ψ w = F 0 := h3.map_inv h0
    have e3 : ψ (UpperHalfPlane.I : ℍ) = 0 := by rw [UpperHalfPlane.coe_I, h4]
    calc hypDist (V j) (F 0) 0 = dist w UpperHalfPlane.I := by rw [← e1, ← e3, h3.hypDist_eq]
      _ ≤ _ := by
        rw [dist_I]
        have := norm_nonneg (chi w)
        refine Real.log_le_log (div_pos (by linarith) (by linarith)) ?_
        rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
  -- assemble
  refine ⟨by have := hconf L le_rfl; simpa [hV, hx] using this, ?_⟩
  have main := recursion (CB := CB) (L := L) hma (D := fun j X => ∀ z ∈ K j, ∀ w ∈ K j, hypDist (V j) z w ≤ X)
    (R := fun j X => ∀ z ∈ K j, hypDist (V j) 0 z ≤ X) (br := fun j => (0 : ℂ) ∈ V j)
    (fun j X Y h hXY z hz w hw => (h z hz w hw).trans hXY) (fun j X Y h hXY z hz => (h z hz).trans hXY)
    ?_ ?_ ?_ ?_ ?_ L le_rfl
  · intro z hz w hw hz' hw'
    have h1 : V L = connectedComponentIn (F^[L] ⁻¹' Ω) p := by simp [hV, hx]
    rw [← h1] at hz hw ⊢
    refine (main z ⟨hz, hz'⟩ w ⟨hw, hw'⟩).trans ?_
    have e : COm CB * (m + 1) = 2 ^ (2 * CB + 1) * ((8 + 4 * Real.log 7 + 3 * Real.log 2) * (m + 1)) := by
      rw [COm]; ring
    rw [e]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    have h2 := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 4 * m + 1 by linarith)
    have l2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
    have l7 : 0 < Real.log 7 := Real.log_pos (by norm_num)
    nlinarith [mul_nonneg hm0 l2.le]
  · -- the diameter of `K_a(m)` in `Ω`
    have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    have key : ∀ z ∈ K 0, ∃ w : ℍ, φ₀ w = z ∧ dist w UpperHalfPlane.I ≤ Real.log (4 * m + 1) := by
      intro z hz
      have hzΩ : z ∈ Ω := by have := hz.1; rwa [hV0] at this
      refine ⟨⟨_, hφ₀.inv_mem hzΩ⟩, hφ₀.map_inv hzΩ, ?_⟩
      set w : ℍ := ⟨_, hφ₀.inv_mem hzΩ⟩
      have h1 := hz.2
      rw [Function.iterate_zero, id, ← hφ₀.map_inv hzΩ, hφ₀ϕ _ (hφ₀.inv_mem hzΩ), add_sub_cancel_left, norm_mul] at h1
      have e : ‖(m + 1 / 2 : ℂ)‖ = m + 1 / 2 := by
        have : (m + 1 / 2 : ℂ) = ((m + 1 / 2 : ℝ) : ℂ) := by push_cast; ring
        rw [this, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
      rw [e] at h1
      change (m + 1 / 2) * ‖chi w‖ ≤ m at h1
      have h2 := norm_nonneg (chi w)
      have h3 : ‖chi w‖ < 1 := by simpa using chi_mem (coe_mem w)
      rw [dist_I]
      refine Real.log_le_log (div_pos (by linarith) (by linarith)) ?_
      rw [div_le_iff₀ (by linarith)]; nlinarith
    intro z hz w hw
    obtain ⟨z', rfl, h1⟩ := key z hz
    obtain ⟨w', rfl, h2⟩ := key w hw
    have := dist_triangle_right z' w' UpperHalfPlane.I
    rw [hV0, hφ₀.hypDist_eq]; linarith
  · intro j hj h0 X hX z hz w hw
    obtain ⟨φ, hφ⟩ := hconf j hj.le
    obtain ⟨ψ, h1, h2⟩ := stepc j hj φ hφ h0
    have e1 : ψ (⟨_, h1.inv_mem hz.1⟩ : ℍ) = z := h1.map_inv hz.1
    have e2 : ψ (⟨_, h1.inv_mem hw.1⟩ : ℍ) = w := h1.map_inv hw.1
    have h3 := hX _ (hKF j hj z hz) _ (hKF j hj w hw)
    rw [← e1, ← e2, h2 _ (coe_mem _), h2 _ (coe_mem _), hφ.hypDist_eq] at h3
    rw [← e1, ← e2, h1.hypDist_eq]; exact h3
  · intro j hj h0
    refine ⟨(hbr j hj h0).1, fun X hX z hz => (h182 j hj h0 z hz.1).trans ?_⟩
    linarith [hX _ (hbr j hj h0).2 _ (hKF j hj z hz)]
  · intro j hj h0 X hX z hz w hw
    have h1 := (tri j hj z hz.1 0 h0 w hw.1)
    have h2 := (tri j hj z hz.1 0 h0 z hz.1).2
    have h3 := hX z hz
    have h4 := hX w hw
    linarith [h1.1]
  · intro j hj hj1 h1 h2 h0
    obtain ⟨h3, h4⟩ := hin j hj.le hj1 h1 h2 (hbr j hj h0).2.1
    refine ⟨h3, fun X hX z hz => (h182 j hj h0 z hz.1).trans ?_⟩
    have h5 := (tri j hj.le _ (hbr j hj h0).2.1 0 h3 _ (hVF j hj z hz.1)).1
    have h6 := hX _ (hKF j hj z hz)
    have h7 : Real.log 7 = Real.log (7 / 2) + Real.log 2 := by
      rw [← Real.log_mul (by norm_num) (by norm_num)]; norm_num
    linarith

end MLC.Two
