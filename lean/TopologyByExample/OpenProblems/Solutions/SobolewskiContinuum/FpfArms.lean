/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.FpfBridges

/-!
# A fixed-point-free self-map of the Sobolewski continuum: the 5-od

Third part of the construction of a continuous self-map without fixed points of the concrete
model `Xset ⊆ ℝ⁴` of the continuum of M. Sobolewski (*A weakly chainable uniquely arcwise
connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86). As in the
paper, the centre `O` of the 5-od goes to the end `Q`; each arm is mapped onto the arc from `Q`
through `O` to the image of its end (`A ↦ C`, `C ↦ A`, `B ↦ D`, `D ↦ B`), and the arm ending at
`Q` is mapped along the page `2`, across the bridge `0` and back along the page `-2` to the image
`pt 0 (-2)` of `Q`. The polygonal arms and the formulas are the agents' own.

Each arm is parametrised by `t ∈ [0, 1]` (`t = 0` at `O`); the parameter is recovered from the
point by an affine function, so the self-map on each arm is a globally continuous function. We
paste the five pieces into `GP`, continuous on the 5-od, with images in the continuum, no fixed
point, and agreeing with the page map `G1` at the five ends.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf

/-! ### Parametrisations of the arms -/

/-- The arms `A` (`c = 1`), `C` (`c = -1`) and `Q` (`c = 2`), parametrised from `O`. -/
noncomputable def armV (c t : ℝ) : E4 := (1, -3 + 2 * t, c * min 1 (2 * t), 0)

/-- The arm `D`, parametrised from `O`. -/
noncomputable def armDp (t : ℝ) : E4 := (max 0 (1 - 2 * t), -3 + max 0 (4 * t - 2), 0, 0)

/-- The arm `B`, parametrised from `O`. -/
noncomputable def armBp (t : ℝ) : E4 := (min 2 (1 + 2 * t), -3 + max 0 (4 * t - 2), 0, 0)

private theorem continuous_armV (c : ℝ) : Continuous (armV c) := by unfold armV; fun_prop

private theorem continuous_armDp : Continuous armDp := by unfold armDp; fun_prop

private theorem continuous_armBp : Continuous armBp := by unfold armBp; fun_prop

private theorem armV_zero (c : ℝ) : armV c 0 = ptO := by simp [armV, ptO]

private theorem armDp_zero : armDp 0 = ptO := by norm_num [armDp, ptO]

private theorem armBp_zero : armBp 0 = ptO := by norm_num [armBp, ptO]

private theorem armV_one (c : ℝ) : armV c 1 = pt 0 c := by
  simp [armV, pt, alpha_zero, psi]; norm_num

private theorem armDp_one : armDp 1 = ((0 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ)) := by norm_num [armDp]

private theorem armBp_one : armBp 1 = ((2 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ)) := by norm_num [armBp]

private theorem seg_pt (x y : E4) (θ : ℝ) :
    (1 - θ) • x + θ • y = ((1 - θ) * x.1 + θ * y.1, (1 - θ) * x.2.1 + θ * y.2.1,
      (1 - θ) * x.2.2.1 + θ * y.2.2.1, (1 - θ) * x.2.2.2 + θ * y.2.2.2) := rfl

private theorem armV_image (c : ℝ) :
    segment ℝ ((1 : ℝ), (-1 : ℝ), c, (0 : ℝ)) (1, -2, c, 0) ∪ segment ℝ (1, -2, c, 0) ptO =
      armV c '' Icc 0 1 := by
  rw [segment_eq_image, segment_eq_image]
  ext y
  simp only [mem_union, mem_image, mem_Icc, seg_pt, ptO]
  constructor
  · rintro (⟨θ, ⟨h0, h1⟩, rfl⟩ | ⟨θ, ⟨h0, h1⟩, rfl⟩)
    · refine ⟨1 - θ / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armV, Prod.mk.injEq]
      refine ⟨by ring, by ring, ?_, by ring⟩
      rw [min_eq_left (by linarith)]; ring
    · refine ⟨(1 - θ) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armV, Prod.mk.injEq]
      refine ⟨by ring, by ring, ?_, by ring⟩
      rw [min_eq_right (by linarith)]; ring
  · rintro ⟨t, ⟨h0, h1⟩, rfl⟩
    rcases le_total (1 / 2) t with ht | ht
    · refine Or.inl ⟨2 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armV, Prod.mk.injEq]
      refine ⟨by ring, by ring, ?_, by ring⟩
      rw [min_eq_left (by linarith)]; ring
    · refine Or.inr ⟨1 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armV, Prod.mk.injEq]
      refine ⟨by ring, by ring, ?_, by ring⟩
      rw [min_eq_right (by linarith)]; ring

private theorem armA_eq : armA = armV 1 '' Icc 0 1 := armV_image 1

private theorem armC_eq : armC = armV (-1) '' Icc 0 1 := armV_image (-1)

private theorem armQ_eq : armQ = armV 2 '' Icc 0 1 := armV_image 2

private theorem armD_eq : armD = armDp '' Icc 0 1 := by
  rw [armD, segment_eq_image, segment_eq_image]
  ext y
  simp only [mem_union, mem_image, mem_Icc, seg_pt, ptO]
  constructor
  · rintro (⟨θ, ⟨h0, h1⟩, rfl⟩ | ⟨θ, ⟨h0, h1⟩, rfl⟩)
    · refine ⟨1 - θ / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armDp, Prod.mk.injEq]
      rw [max_eq_left (by linarith), max_eq_right (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
    · refine ⟨(1 - θ) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armDp, Prod.mk.injEq]
      rw [max_eq_right (by linarith), max_eq_left (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
  · rintro ⟨t, ⟨h0, h1⟩, rfl⟩
    rcases le_total (1 / 2) t with ht | ht
    · refine Or.inl ⟨2 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armDp, Prod.mk.injEq]
      rw [max_eq_left (by linarith), max_eq_right (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
    · refine Or.inr ⟨1 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armDp, Prod.mk.injEq]
      rw [max_eq_right (by linarith), max_eq_left (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩

private theorem armB_eq : armB = armBp '' Icc 0 1 := by
  rw [armB, segment_eq_image, segment_eq_image]
  ext y
  simp only [mem_union, mem_image, mem_Icc, seg_pt, ptO]
  constructor
  · rintro (⟨θ, ⟨h0, h1⟩, rfl⟩ | ⟨θ, ⟨h0, h1⟩, rfl⟩)
    · refine ⟨1 - θ / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armBp, Prod.mk.injEq]
      rw [min_eq_left (by linarith), max_eq_right (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
    · refine ⟨(1 - θ) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armBp, Prod.mk.injEq]
      rw [min_eq_right (by linarith), max_eq_left (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
  · rintro ⟨t, ⟨h0, h1⟩, rfl⟩
    rcases le_total (1 / 2) t with ht | ht
    · refine Or.inl ⟨2 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armBp, Prod.mk.injEq]
      rw [min_eq_left (by linarith), max_eq_right (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
    · refine Or.inr ⟨1 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armBp, Prod.mk.injEq]
      rw [min_eq_right (by linarith), max_eq_left (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩

/-! ### Intersections of the arms -/

private theorem min_one_two_mul_eq_zero {t : ℝ} (ht : 0 ≤ t) (h : min 1 (2 * t) = 0) : t = 0 := by
  rcases le_total 1 (2 * t) with h' | h'
  · rw [min_eq_left h'] at h; norm_num at h
  · rw [min_eq_right h'] at h; linarith

private theorem armV_armV {c c' t t' : ℝ} (hc : c ≠ c') (ht : t ∈ Icc (0 : ℝ) 1)
    (h : armV c t = armV c' t') : t = 0 ∧ t' = 0 := by
  simp only [armV, Prod.mk.injEq] at h
  obtain ⟨-, hb, hcc, -⟩ := h
  have htt : t' = t := by linarith
  subst htt
  have hm : min 1 (2 * t') = 0 := by
    by_contra hne
    exact hc (mul_right_cancel₀ hne hcc)
  have := min_one_two_mul_eq_zero ht.1 hm
  exact ⟨this, this⟩

private theorem armV_armDp {c t t' : ℝ} (h : armV c t = armDp t') : t = 0 ∧ t' = 0 := by
  simp only [armV, armDp, Prod.mk.injEq] at h
  obtain ⟨ha, hb, -, -⟩ := h
  have ht' : t' = 0 := by
    rcases le_total 0 (1 - 2 * t') with h' | h'
    · rw [max_eq_right h'] at ha; linarith
    · rw [max_eq_left h'] at ha; norm_num at ha
  subst ht'
  norm_num at hb
  exact ⟨hb, rfl⟩

private theorem armV_armBp {c t t' : ℝ} (ht' : 0 ≤ t') (h : armV c t = armBp t') :
    t = 0 ∧ t' = 0 := by
  simp only [armV, armBp, Prod.mk.injEq] at h
  obtain ⟨ha, hb, -, -⟩ := h
  have ht'' : t' = 0 := by
    rcases le_total 2 (1 + 2 * t') with h' | h'
    · rw [min_eq_left h'] at ha; norm_num at ha
    · rw [min_eq_right h'] at ha; linarith
  subst ht''
  norm_num at hb
  exact ⟨hb, rfl⟩

private theorem armDp_armBp {t t' : ℝ} (ht : 0 ≤ t) (ht' : 0 ≤ t') (h : armDp t = armBp t') :
    t = 0 ∧ t' = 0 := by
  simp only [armDp, armBp, Prod.mk.injEq] at h
  obtain ⟨ha, -, -, -⟩ := h
  have h1 : max 0 (1 - 2 * t) ≤ 1 := max_le (by norm_num) (by linarith)
  have h2 : 1 ≤ min 2 (1 + 2 * t') := le_min (by norm_num) (by linarith)
  constructor
  · rcases le_total 0 (1 - 2 * t) with h' | h'
    · rw [max_eq_right h'] at ha h1; linarith [min_le_right 2 (1 + 2 * t')]
    · rw [max_eq_left h'] at ha; linarith
  · rcases le_total 2 (1 + 2 * t') with h' | h'
    · rw [min_eq_left h'] at ha; linarith
    · rw [min_eq_right h'] at ha; linarith

/-! ### The self-map on the arms -/

/-- The path from `Q` through `O` followed by a path `p` starting at `O`. -/
noncomputable def viaO (p : ℝ → E4) (t : ℝ) : E4 :=
  if t ≤ 1 / 2 then armV 2 (1 - 2 * t) else p (2 * t - 1)

private theorem continuous_viaO {p : ℝ → E4} (hp : Continuous p) (h0 : p 0 = ptO) :
    Continuous (viaO p) := by
  refine Continuous.if_le ((continuous_armV 2).comp (by fun_prop)) (hp.comp (by fun_prop))
    continuous_id continuous_const fun t ht ↦ ?_
  rw [ht]; norm_num [armV_one, h0, armV_zero]

/-- The image of the arm `Q`: along the page `2`, across the bridge `0`, back along the page
`-2`. -/
noncomputable def pathQ (t : ℝ) : E4 :=
  if t ≤ 1 / 3 then pt (3 * t) 2 else
    if t ≤ 2 / 3 then bridgePt 0 (π * (3 * t - 1)) else pt (3 - 3 * t) (-2)

private theorem acc_zero : acc 0 = 2 := by norm_num [acc]

private theorem acc_one : acc 1 = -2 := by norm_num [acc]

private theorem sk_zero : sk 0 = 1 := by norm_num [sk]

private theorem continuous_bridgePt (k : ℕ) : Continuous (bridgePt k) := by
  unfold bridgePt; fun_prop

private theorem continuous_pathQ : Continuous pathQ := by
  have hpt : ∀ f : ℝ → ℝ, Continuous f → ∀ w : ℝ, Continuous fun t ↦ pt (f t) w :=
    fun f hf w ↦ continuous_pt.comp (hf.prodMk continuous_const)
  refine Continuous.if_le (hpt _ (by fun_prop) 2) ?_ continuous_id continuous_const ?_
  · refine Continuous.if_le ((continuous_bridgePt 0).comp (by fun_prop))
      (hpt _ (by fun_prop) (-2)) continuous_id continuous_const fun t ht ↦ ?_
    rw [ht, show π * (3 * (2 / 3) - 1) = π by ring, bridgePt_pi, wMinus, sk_zero]
    norm_num [acc_one]
  · intro t ht
    rw [ht, ite_eq_left (by norm_num), show π * (3 * (1 / 3) - 1) = 0 by ring, bridgePt_zero, wPlus,
      sk_zero]
    norm_num [acc_zero]

/-- The parameter of a point of the arms `A`, `C`, `Q`. -/
noncomputable def tauV (y : E4) : ℝ := (y.2.1 + 3) / 2

/-- The parameter of a point of the arm `D`. -/
noncomputable def tauD (y : E4) : ℝ := (1 - y.1 + (y.2.1 + 3) / 2) / 2

/-- The parameter of a point of the arm `B`. -/
noncomputable def tauB (y : E4) : ℝ := (y.1 - 1 + (y.2.1 + 3) / 2) / 2

private theorem tauV_armV (c t : ℝ) : tauV (armV c t) = t := by simp [tauV, armV]

private theorem tauD_armDp (t : ℝ) : tauD (armDp t) = t := by
  simp only [tauD, armDp]
  rcases le_total t (1 / 2) with h | h
  · rw [max_eq_right (by linarith), max_eq_left (by linarith)]; ring
  · rw [max_eq_left (by linarith), max_eq_right (by linarith)]; ring

private theorem tauB_armBp (t : ℝ) : tauB (armBp t) = t := by
  simp only [tauB, armBp]
  rcases le_total t (1 / 2) with h | h
  · rw [min_eq_right (by linarith), max_eq_left (by linarith)]; ring
  · rw [min_eq_left (by linarith), max_eq_right (by linarith)]; ring

/-- The self-map on the arm `A`. -/
noncomputable def GarmA (y : E4) : E4 := viaO (armV (-1)) (tauV y)

/-- The self-map on the arm `C`. -/
noncomputable def GarmC (y : E4) : E4 := viaO (armV 1) (tauV y)

/-- The self-map on the arm `Q`. -/
noncomputable def GarmQ (y : E4) : E4 := pathQ (tauV y)

/-- The self-map on the arm `D`. -/
noncomputable def GarmD (y : E4) : E4 := viaO armBp (tauD y)

/-- The self-map on the arm `B`. -/
noncomputable def GarmB (y : E4) : E4 := viaO armDp (tauB y)

private theorem continuous_tauV : Continuous tauV := by unfold tauV; fun_prop

private theorem continuous_tauD : Continuous tauD := by unfold tauD; fun_prop

private theorem continuous_tauB : Continuous tauB := by unfold tauB; fun_prop

private theorem viaO_zero (p : ℝ → E4) : viaO p 0 = pt 0 2 := by
  simp [viaO, armV_one]

private theorem pathQ_zero : pathQ 0 = pt 0 2 := by simp [pathQ]

private theorem GarmA_O : GarmA ptO = pt 0 2 := by
  rw [GarmA, show tauV ptO = 0 by norm_num [tauV, ptO], viaO_zero]

private theorem GarmC_O : GarmC ptO = pt 0 2 := by
  rw [GarmC, show tauV ptO = 0 by norm_num [tauV, ptO], viaO_zero]

private theorem GarmQ_O : GarmQ ptO = pt 0 2 := by
  rw [GarmQ, show tauV ptO = 0 by norm_num [tauV, ptO], pathQ_zero]

private theorem GarmD_O : GarmD ptO = pt 0 2 := by
  rw [GarmD, show tauD ptO = 0 by norm_num [tauD, ptO], viaO_zero]

private theorem GarmB_O : GarmB ptO = pt 0 2 := by
  rw [GarmB, show tauB ptO = 0 by norm_num [tauB, ptO], viaO_zero]

/-- The self-map on the 5-od, pasted from the arms. -/
noncomputable def GP (y : E4) : E4 := by
  classical
  exact if y ∈ armA then GarmA y else if y ∈ armC then GarmC y else
    if y ∈ armQ then GarmQ y else if y ∈ armD then GarmD y else GarmB y

/-! ### Pairwise intersections of the arms are the centre -/

private theorem armV_inter {c c' : ℝ} (hc : c ≠ c') {y : E4} (h1 : y ∈ armV c '' Icc 0 1)
    (h2 : y ∈ armV c' '' Icc 0 1) : y = ptO := by
  obtain ⟨t, ht, rfl⟩ := h1
  obtain ⟨t', -, h⟩ := h2
  rw [(armV_armV hc ht h.symm).1, armV_zero]

private theorem armV_armD_inter {c : ℝ} {y : E4} (h1 : y ∈ armV c '' Icc 0 1)
    (h2 : y ∈ armDp '' Icc 0 1) : y = ptO := by
  obtain ⟨t, -, rfl⟩ := h1
  obtain ⟨t', -, h⟩ := h2
  rw [(armV_armDp h.symm).1, armV_zero]

private theorem armV_armB_inter {c : ℝ} {y : E4} (h1 : y ∈ armV c '' Icc 0 1)
    (h2 : y ∈ armBp '' Icc 0 1) : y = ptO := by
  obtain ⟨t, -, rfl⟩ := h1
  obtain ⟨t', ht', h⟩ := h2
  rw [(armV_armBp ht'.1 h.symm).1, armV_zero]

private theorem armD_armB_inter {y : E4} (h1 : y ∈ armDp '' Icc 0 1)
    (h2 : y ∈ armBp '' Icc 0 1) : y = ptO := by
  obtain ⟨t, ht, rfl⟩ := h1
  obtain ⟨t', ht', h⟩ := h2
  rw [(armDp_armBp ht.1 ht'.1 h.symm).1, armDp_zero]

private theorem GP_armA {y : E4} (h : y ∈ armA) : GP y = GarmA y := by simp [GP, h]

private theorem GP_armC {y : E4} (h : y ∈ armC) : GP y = GarmC y := by
  by_cases hA : y ∈ armA
  · have hO : y = ptO := by
      rw [armA_eq] at hA; rw [armC_eq] at h; exact armV_inter (by norm_num) hA h
    subst hO
    simp [GP, hA, GarmA_O, GarmC_O]
  · simp [GP, hA, h]

private theorem GP_armQ {y : E4} (h : y ∈ armQ) : GP y = GarmQ y := by
  have h' := h
  rw [armQ_eq] at h'
  by_cases hA : y ∈ armA
  · have hO : y = ptO := by rw [armA_eq] at hA; exact armV_inter (by norm_num) hA h'
    subst hO
    simp [GP, hA, GarmA_O, GarmQ_O]
  by_cases hC : y ∈ armC
  · have hO : y = ptO := by rw [armC_eq] at hC; exact armV_inter (by norm_num) hC h'
    subst hO
    simp [GP, hA, hC, GarmC_O, GarmQ_O]
  simp [GP, hA, hC, h]

private theorem GP_armD {y : E4} (h : y ∈ armD) : GP y = GarmD y := by
  have h' := h
  rw [armD_eq] at h'
  by_cases hA : y ∈ armA
  · have hO : y = ptO := by rw [armA_eq] at hA; exact armV_armD_inter hA h'
    subst hO
    simp [GP, hA, GarmA_O, GarmD_O]
  by_cases hC : y ∈ armC
  · have hO : y = ptO := by rw [armC_eq] at hC; exact armV_armD_inter hC h'
    subst hO
    simp [GP, hA, hC, GarmC_O, GarmD_O]
  by_cases hQ : y ∈ armQ
  · have hO : y = ptO := by rw [armQ_eq] at hQ; exact armV_armD_inter hQ h'
    subst hO
    simp [GP, hA, hC, hQ, GarmQ_O, GarmD_O]
  simp [GP, hA, hC, hQ, h]

private theorem GP_armB {y : E4} (h : y ∈ armB) : GP y = GarmB y := by
  have h' := h
  rw [armB_eq] at h'
  by_cases hA : y ∈ armA
  · have hO : y = ptO := by rw [armA_eq] at hA; exact armV_armB_inter hA h'
    subst hO
    simp [GP, hA, GarmA_O, GarmB_O]
  by_cases hC : y ∈ armC
  · have hO : y = ptO := by rw [armC_eq] at hC; exact armV_armB_inter hC h'
    subst hO
    simp [GP, hA, hC, GarmC_O, GarmB_O]
  by_cases hQ : y ∈ armQ
  · have hO : y = ptO := by rw [armQ_eq] at hQ; exact armV_armB_inter hQ h'
    subst hO
    simp [GP, hA, hC, hQ, GarmQ_O, GarmB_O]
  by_cases hD : y ∈ armD
  · have hO : y = ptO := by rw [armD_eq] at hD; exact armD_armB_inter hD h'
    subst hO
    simp [GP, hA, hC, hQ, hD, GarmD_O, GarmB_O]
  simp [GP, hA, hC, hQ, hD]

/-! ### Continuity on the 5-od -/

private theorem isClosed_armA : IsClosed armA := by
  rw [armA_eq]; exact (isCompact_Icc.image (continuous_armV 1)).isClosed

private theorem isClosed_armC : IsClosed armC := by
  rw [armC_eq]; exact (isCompact_Icc.image (continuous_armV (-1))).isClosed

private theorem isClosed_armQ : IsClosed armQ := by
  rw [armQ_eq]; exact (isCompact_Icc.image (continuous_armV 2)).isClosed

private theorem isClosed_armD : IsClosed armD := by
  rw [armD_eq]; exact (isCompact_Icc.image continuous_armDp).isClosed

private theorem isClosed_armB : IsClosed armB := by
  rw [armB_eq]; exact (isCompact_Icc.image continuous_armBp).isClosed

/-- The 5-od is closed in `ℝ⁴`. -/
theorem isClosed_fiveOd : IsClosed fiveOd :=
  (((isClosed_armA.union isClosed_armB).union isClosed_armC).union isClosed_armD).union
    isClosed_armQ

/-- The self-map is continuous on the 5-od. -/
theorem continuousOn_GP : ContinuousOn GP fiveOd := by
  have hA : ContinuousOn GP armA :=
    ((continuous_viaO (continuous_armV _) (armV_zero _)).comp continuous_tauV).continuousOn.congr
      fun _ h ↦ GP_armA h
  have hC : ContinuousOn GP armC :=
    ((continuous_viaO (continuous_armV _) (armV_zero _)).comp continuous_tauV).continuousOn.congr
      fun _ h ↦ GP_armC h
  have hQ : ContinuousOn GP armQ :=
    (continuous_pathQ.comp continuous_tauV).continuousOn.congr fun _ h ↦ GP_armQ h
  have hD : ContinuousOn GP armD :=
    ((continuous_viaO continuous_armBp armBp_zero).comp continuous_tauD).continuousOn.congr
      fun _ h ↦ GP_armD h
  have hB : ContinuousOn GP armB :=
    ((continuous_viaO continuous_armDp armDp_zero).comp continuous_tauB).continuousOn.congr
      fun _ h ↦ GP_armB h
  exact ((((hA.union_of_isClosed hB isClosed_armA isClosed_armB).union_of_isClosed hC
    (isClosed_armA.union isClosed_armB) isClosed_armC).union_of_isClosed hD
    ((isClosed_armA.union isClosed_armB).union isClosed_armC) isClosed_armD).union_of_isClosed hQ
    (((isClosed_armA.union isClosed_armB).union isClosed_armC).union isClosed_armD) isClosed_armQ)

/-! ### Images and fixed points -/

private theorem armA_sub {y : E4} (h : y ∈ armA) : y ∈ fiveOd := Or.inl (Or.inl (Or.inl (Or.inl h)))

private theorem armB_sub {y : E4} (h : y ∈ armB) : y ∈ fiveOd := Or.inl (Or.inl (Or.inl (Or.inr h)))

private theorem armC_sub {y : E4} (h : y ∈ armC) : y ∈ fiveOd := Or.inl (Or.inl (Or.inr h))

private theorem armD_sub {y : E4} (h : y ∈ armD) : y ∈ fiveOd := Or.inl (Or.inr h)

private theorem armQ_sub {y : E4} (h : y ∈ armQ) : y ∈ fiveOd := Or.inr h

private theorem viaO_mem {p : ℝ → E4} (hp : ∀ t ∈ Icc (0 : ℝ) 1, p t ∈ fiveOd) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : viaO p t ∈ fiveOd := by
  unfold viaO
  split_ifs with h
  · exact armQ_sub (armQ_eq ▸ ⟨1 - 2 * t, ⟨by linarith [ht.1], by linarith [ht.1]⟩, rfl⟩)
  · exact hp _ ⟨by linarith, by linarith [ht.2]⟩

private theorem mem_W_two : (2 : ℝ) ∈ W := Or.inr (Or.inr ⟨0, acc_zero⟩)

private theorem mem_W_neg_two : (-2 : ℝ) ∈ W := Or.inr (Or.inr ⟨1, acc_one⟩)

private theorem pt_snd (s w : ℝ) : -1 ≤ (pt s w).2.1 := by
  simp only [pt]; linarith [Real.cos_le_one (π * s)]

private theorem pathQ_mem_ne {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    pathQ t ∈ Xset ∧ pathQ t ≠ armV 2 t := by
  unfold pathQ
  split_ifs with h1 h2
  · refine ⟨mem_Xset_of_line mem_W_two ⟨_, rfl⟩, fun h ↦ ?_⟩
    have := congrArg (fun y : E4 ↦ y.2.1) h
    have hb := pt_snd (3 * t) 2
    simp only [armV] at this hb
    linarith
  · refine ⟨mem_Xset_of_bridge ⟨_, ⟨?_, ?_⟩, rfl⟩, fun h ↦ ?_⟩
    · have := Real.pi_pos; nlinarith
    · have := Real.pi_pos; nlinarith
    · have := congrArg (fun y : E4 ↦ y.2.1) h
      simp only [armV, bridgePt, sk_zero, mul_one, Real.cos_pi] at this
      linarith [ht.2]
  · refine ⟨mem_Xset_of_line mem_W_neg_two ⟨_, rfl⟩, fun h ↦ ?_⟩
    have hb := congrArg (fun y : E4 ↦ y.2.1) h
    have hb' := pt_snd (3 - 3 * t) (-2)
    simp only [armV] at hb hb'
    have ht1 : t = 1 := by linarith [ht.2]
    subst ht1
    have := congrArg (fun y : E4 ↦ y.2.2.1) h
    norm_num [armV, pt, alpha_zero, psi] at this

/-- The self-map maps the 5-od into the continuum, without fixed points. -/
theorem GP_mem_ne {y : E4} (hy : y ∈ fiveOd) : GP y ∈ Xset ∧ GP y ≠ y := by
  have hV : ∀ c, ∀ t ∈ Icc (0 : ℝ) 1, armV c t ∈ armV c '' Icc 0 1 := fun c t ht ↦ ⟨t, ht, rfl⟩
  rcases hy with (((hA | hB) | hC) | hD) | hQ
  · rw [GP_armA hA]
    have hA' := hA
    rw [armA_eq] at hA'
    obtain ⟨t, ht, rfl⟩ := hA'
    rw [GarmA, tauV_armV]
    refine ⟨mem_Xset_of_fiveOd (viaO_mem (fun s hs ↦ armC_sub (armC_eq ▸ hV _ s hs)) ht),
      fun h ↦ ?_⟩
    unfold viaO at h
    split_ifs at h with h1
    · have := armV_armV (by norm_num) ⟨by linarith, by linarith [ht.1]⟩ h
      linarith [this.1, this.2]
    · have := armV_armV (by norm_num) ⟨by linarith, by linarith [ht.2]⟩ h
      linarith [this.1, this.2]
  · rw [GP_armB hB]
    have hB' := hB
    rw [armB_eq] at hB'
    obtain ⟨t, ht, rfl⟩ := hB'
    rw [GarmB, tauB_armBp]
    refine ⟨mem_Xset_of_fiveOd (viaO_mem (fun s hs ↦ armD_sub (armD_eq ▸ ⟨s, hs, rfl⟩)) ht),
      fun h ↦ ?_⟩
    unfold viaO at h
    split_ifs at h with h1
    · have := armV_armBp ht.1 h
      linarith [this.1, this.2]
    · have := armDp_armBp (by linarith) ht.1 h
      linarith [this.1, this.2]
  · rw [GP_armC hC]
    have hC' := hC
    rw [armC_eq] at hC'
    obtain ⟨t, ht, rfl⟩ := hC'
    rw [GarmC, tauV_armV]
    refine ⟨mem_Xset_of_fiveOd (viaO_mem (fun s hs ↦ armA_sub (armA_eq ▸ hV _ s hs)) ht),
      fun h ↦ ?_⟩
    unfold viaO at h
    split_ifs at h with h1
    · have := armV_armV (by norm_num) ⟨by linarith, by linarith [ht.1]⟩ h
      linarith [this.1, this.2]
    · have := armV_armV (by norm_num) ⟨by linarith, by linarith [ht.2]⟩ h
      linarith [this.1, this.2]
  · rw [GP_armD hD]
    have hD' := hD
    rw [armD_eq] at hD'
    obtain ⟨t, ht, rfl⟩ := hD'
    rw [GarmD, tauD_armDp]
    refine ⟨mem_Xset_of_fiveOd (viaO_mem (fun s hs ↦ armB_sub (armB_eq ▸ ⟨s, hs, rfl⟩)) ht),
      fun h ↦ ?_⟩
    unfold viaO at h
    split_ifs at h with h1
    · have := armV_armDp h
      linarith [this.1, this.2]
    · have := armDp_armBp ht.1 (by linarith) h.symm
      linarith [this.1, this.2]
  · rw [GP_armQ hQ]
    have hQ' := hQ
    rw [armQ_eq] at hQ'
    obtain ⟨t, ht, rfl⟩ := hQ'
    rw [GarmQ, tauV_armV]
    exact pathQ_mem_ne ht

/-! ### The ends of the arms -/

private theorem pieceF_snd {y : E4} (hy : y ∈ pieceF) : -1 ≤ y.2.1 := by
  obtain ⟨⟨⟨a, b⟩, w⟩, ⟨⟨-, hb, -⟩, -⟩, rfl⟩ := hy
  exact hb.1

/-- The points of the 5-od have height at most `-1`. -/
theorem fiveOd_snd {y : E4} (hy : y ∈ fiveOd) : y.2.1 ≤ -1 := by
  rcases hy with (((hA | hB) | hC) | hD) | hQ
  · rw [armA_eq] at hA; obtain ⟨t, ht, rfl⟩ := hA; simp only [armV]; linarith [ht.2]
  · rw [armB_eq] at hB; obtain ⟨t, ht, rfl⟩ := hB; simp only [armBp]
    have : max 0 (4 * t - 2) ≤ 2 := max_le (by norm_num) (by linarith [ht.2])
    linarith
  · rw [armC_eq] at hC; obtain ⟨t, ht, rfl⟩ := hC; simp only [armV]; linarith [ht.2]
  · rw [armD_eq] at hD; obtain ⟨t, ht, rfl⟩ := hD; simp only [armDp]
    have : max 0 (4 * t - 2) ≤ 2 := max_le (by norm_num) (by linarith [ht.2])
    linarith
  · rw [armQ_eq] at hQ; obtain ⟨t, ht, rfl⟩ := hQ; simp only [armV]; linarith [ht.2]

private theorem eq_one_of_max {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (h : -1 ≤ -3 + max 0 (4 * t - 2)) :
    t = 1 := by
  rcases le_total 0 (4 * t - 2) with h' | h'
  · rw [max_eq_right h'] at h; linarith [ht.2]
  · rw [max_eq_left h'] at h; linarith

/-- At the ends of the arms, the map of the 5-od agrees with the page map. -/
theorem GP_eq_G1 {y : E4} (hy : y ∈ fiveOd) (hF : y ∈ pieceF) : GP y = G1 y := by
  have hb := pieceF_snd hF
  rcases hy with (((hA | hB) | hC) | hD) | hQ
  · rw [GP_armA hA]
    rw [armA_eq] at hA; obtain ⟨t, ht, rfl⟩ := hA
    simp only [armV] at hb
    obtain rfl : t = 1 := by linarith [ht.2]
    rw [GarmA, tauV_armV, armV_one, G1_pt, sh_one]
    norm_num [viaO, armV_one, fS]
  · rw [GP_armB hB]
    rw [armB_eq] at hB; obtain ⟨t, ht, rfl⟩ := hB
    simp only [armBp] at hb
    obtain rfl := eq_one_of_max ht hb
    rw [GarmB, tauB_armBp, armBp_one, G1_right]
    norm_num [viaO, armDp_one]
  · rw [GP_armC hC]
    rw [armC_eq] at hC; obtain ⟨t, ht, rfl⟩ := hC
    simp only [armV] at hb
    obtain rfl : t = 1 := by linarith [ht.2]
    rw [GarmC, tauV_armV, armV_one, G1_pt, sh_neg_one]
    norm_num [viaO, armV_one, fS]
  · rw [GP_armD hD]
    rw [armD_eq] at hD; obtain ⟨t, ht, rfl⟩ := hD
    simp only [armDp] at hb
    obtain rfl := eq_one_of_max ht hb
    rw [GarmD, tauD_armDp, armDp_one, G1_left]
    norm_num [viaO, armBp_one]
  · rw [GP_armQ hQ]
    rw [armQ_eq] at hQ; obtain ⟨t, ht, rfl⟩ := hQ
    simp only [armV] at hb
    obtain rfl : t = 1 := by linarith [ht.2]
    rw [GarmQ, tauV_armV, armV_one, G1_pt, sh_two]
    norm_num [pathQ, fS]

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf
