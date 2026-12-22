/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle017
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Strong local homogeneity of powers of connected locally Euclidean spaces

Every power `ι → X` of a connected, completely regular, locally Euclidean space `X` is strongly
locally homogeneous. On a basic open cylinder fixing finitely many coordinates `F`, we first use
strong local homogeneity of the finite product `F → X` to match the `F`-coordinates inside the
cylinder, and then deform the remaining coordinates along ambient isotopies of `X` tapered by a
Urysohn function on `F → X` supported inside the base open set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.PowerLocallyEuclideanSLH

/-- A continuous isotopy of self-homeomorphisms of `X` ending at the identity at `t = 1`. -/
private structure Isotopy (X : Type*) [TopologicalSpace X] where
  toFun : I × X → X
  invFun : I × X → X
  continuous_toFun : Continuous toFun
  continuous_invFun : Continuous invFun
  left_inv : ∀ t z, invFun (t, toFun (t, z)) = z
  right_inv : ∀ t z, toFun (t, invFun (t, z)) = z
  at_one : ∀ z, toFun (1, z) = z

namespace Isotopy

variable {X : Type*} [TopologicalSpace X]

private def refl (X : Type*) [TopologicalSpace X] : Isotopy X where
  toFun p := p.2
  invFun p := p.2
  continuous_toFun := continuous_snd
  continuous_invFun := continuous_snd
  left_inv _ _ := rfl
  right_inv _ _ := rfl
  at_one _ := rfl

private def trans (h₁ h₂ : Isotopy X) : Isotopy X where
  toFun p := h₂.toFun (p.1, h₁.toFun p)
  invFun p := h₁.invFun (p.1, h₂.invFun p)
  continuous_toFun := h₂.continuous_toFun.comp (continuous_fst.prodMk h₁.continuous_toFun)
  continuous_invFun := h₁.continuous_invFun.comp (continuous_fst.prodMk h₂.continuous_invFun)
  left_inv t z := by simp only [h₂.left_inv, h₁.left_inv]
  right_inv t z := by simp only [h₁.right_inv, h₂.right_inv]
  at_one z := by simp only [h₁.at_one, h₂.at_one]

private def symm (h : Isotopy X) : Isotopy X where
  toFun := h.invFun
  invFun := h.toFun
  continuous_toFun := h.continuous_invFun
  continuous_invFun := h.continuous_toFun
  left_inv := h.right_inv
  right_inv := h.left_inv
  at_one z := by
    have := h.left_inv 1 z
    rwa [h.at_one] at this

end Isotopy

private lemma bump_lipschitz {n : ℕ} {r : ℝ} (hr : 0 < r) :
    ∀ v w : Fin n → ℝ,
      |max 0 (1 - ‖v‖ / r) - max 0 (1 - ‖w‖ / r)| ≤ (1 / r) * dist v w := by
  intro v w
  have h1 : |max 0 (1 - ‖v‖ / r) - max 0 (1 - ‖w‖ / r)| ≤
      |(1 - ‖v‖ / r) - (1 - ‖w‖ / r)| := by
    rw [max_comm 0, max_comm 0]
    exact abs_max_sub_max_le_abs _ _ _
  have h2 : |(1 - ‖v‖ / r) - (1 - ‖w‖ / r)| = |‖v‖ - ‖w‖| / r := by
    rw [show (1 - ‖v‖ / r) - (1 - ‖w‖ / r) = -(‖v‖ - ‖w‖) / r by ring, abs_div, abs_neg,
      abs_of_pos hr]
  calc |max 0 (1 - ‖v‖ / r) - max 0 (1 - ‖w‖ / r)|
      ≤ |‖v‖ - ‖w‖| / r := h2 ▸ h1
    _ ≤ dist v w / r := div_le_div_of_nonneg_right (abs_norm_sub_norm_le v w) hr.le
    _ = (1 / r) * dist v w := by ring

/-- A continuous isotopy of `Fin n → ℝ` supported inside `ball 0 r` moving `0` to `a` at `t = 0`. -/
private noncomputable def originBallIsotopy {n : ℕ} (a : Fin n → ℝ) {r : ℝ} (hr : 0 < r)
    (ha : ‖a‖ ≤ r / 2) :
    { H : Isotopy (Fin n → ℝ) // H.toFun (0, 0) = a ∧
      ∀ t z, z ∉ ball (0 : Fin n → ℝ) r → H.toFun (t, z) = z } := by
  let b : (Fin n → ℝ) → ℝ := fun v ↦ max 0 (1 - ‖v‖ / r)
  have hb_nonneg (v) : 0 ≤ b v := le_max_left _ _
  have hb_le_one (v) : b v ≤ 1 := by
    refine max_le zero_le_one ?_
    have : 0 ≤ ‖v‖ / r := div_nonneg (norm_nonneg v) hr.le
    linarith
  let s : I → ℝ := fun t ↦ 1 - (t : ℝ)
  have hs_nonneg (t : I) : 0 ≤ s t := sub_nonneg.mpr t.property.2
  have hs_le_one (t : I) : s t ≤ 1 := by
    have : 0 ≤ (t : ℝ) := t.property.1
    dsimp only [s]; linarith
  let φ : I × (Fin n → ℝ) → (Fin n → ℝ) := fun p ↦ p.2 + (b p.2 * s p.1) • a
  let stepFn (t : I) (w : Fin n → ℝ) : (Fin n → ℝ) → (Fin n → ℝ) :=
    fun v ↦ w - (b v * s t) • a
  have hcontr : ∀ t w, ContractingWith (1 / 2 : NNReal) (stepFn t w) := by
    intro t w
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun v₁ v₂ ↦ ?_⟩
    rw [dist_eq_norm]
    have hsub : stepFn t w v₁ - stepFn t w v₂ = ((b v₂ - b v₁) * s t) • a := by
      dsimp only [stepFn]; rw [sub_mul, sub_smul]; abel
    rw [hsub, norm_smul, Real.norm_eq_abs, abs_mul, abs_sub_comm, abs_of_nonneg (hs_nonneg t)]
    have h1 : |b v₁ - b v₂| * s t * ‖a‖ ≤ ((1 / r) * dist v₁ v₂) * 1 * (r / 2) := by
      refine mul_le_mul (mul_le_mul (bump_lipschitz hr v₁ v₂) (hs_le_one t) (hs_nonneg t)
        (by positivity)) ha (norm_nonneg a) (by positivity)
    calc |b v₁ - b v₂| * s t * ‖a‖
        ≤ ((1 / r) * dist v₁ v₂) * 1 * (r / 2) := h1
      _ = ↑(1 / 2 : NNReal) * dist v₁ v₂ := by
          push_cast
          field_simp [ne_of_gt hr]
  let inv : I × (Fin n → ℝ) → (Fin n → ℝ) :=
    fun p ↦ ContractingWith.fixedPoint (stepFn p.1 p.2) (hcontr p.1 p.2)
  have hright : ∀ t w, φ (t, inv (t, w)) = w := fun t w ↦ by
    have hfp : w - (b (inv (t, w)) * s t) • a = inv (t, w) :=
      (hcontr t w).fixedPoint_isFixedPt
    have := congrArg (· + (b (inv (t, w)) * s t) • a) hfp.symm
    simpa only [sub_add_cancel] using this
  have hleft : ∀ t v, inv (t, φ (t, v)) = v := fun t v ↦ by
    have hfix : Function.IsFixedPt (stepFn t (φ (t, v))) v := by
      change (v + (b v * s t) • a) - (b v * s t) • a = v
      exact add_sub_cancel_right v _
    exact ((hcontr t (φ (t, v))).fixedPoint_unique hfix).symm
  have hcont_φ : Continuous φ := by
    have hb_cont : Continuous b :=
      continuous_const.max (continuous_const.sub (continuous_norm.div_const r))
    have hs_cont : Continuous s := continuous_const.sub continuous_subtypeVal
    exact continuous_snd.add (((hb_cont.comp continuous_snd).mul
      (hs_cont.comp continuous_fst)).smul continuous_const)
  have hcont_inv : Continuous inv := by
    refine Metric.continuous_iff.mpr fun p ε hε ↦ ?_
    let C : ℝ := 2 * ‖a‖ + 1
    have hC : 0 < C := by positivity
    refine ⟨min (ε / 4) (ε / (4 * C)), lt_min (by positivity) (by positivity), fun q hq ↦ ?_⟩
    rw [Prod.dist_eq] at hq
    have hq1 : dist q.1 p.1 < ε / (4 * C) :=
      lt_of_le_of_lt (le_max_left _ _) (lt_of_lt_of_le hq (min_le_right _ _))
    have hq2 : dist q.2 p.2 < ε / 4 :=
      lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hq (min_le_left _ _))
    let v₁ := inv q
    let v₂ := inv p
    have h1 : v₁ + (b v₁ * s q.1) • a = q.2 := hright q.1 q.2
    have h2 : v₂ + (b v₂ * s p.1) • a = p.2 := hright p.1 p.2
    have hdiff : v₁ - v₂ = (q.2 - p.2) - ((b v₁ - b v₂) * s q.1) • a -
        (b v₂ * (s q.1 - s p.1)) • a := by
      have hsub : (v₁ + (b v₁ * s q.1) • a) - (v₂ + (b v₂ * s p.1) • a) = q.2 - p.2 := by
        rw [h1, h2]
      have hcoef : b v₁ * s q.1 - b v₂ * s p.1 =
          (b v₁ - b v₂) * s q.1 + b v₂ * (s q.1 - s p.1) := by ring
      have := eq_sub_of_add_eq (show (v₁ - v₂) + ((b v₁ * s q.1 - b v₂ * s p.1) • a) = q.2 - p.2 by
        rw [sub_smul]; rw [← hsub]; abel)
      rw [this, hcoef, add_smul, sub_add_eq_sub_sub]
    have hterm1 : ‖((b v₁ - b v₂) * s q.1) • a‖ ≤ (1 / 2) * dist v₁ v₂ := by
      rw [norm_smul, Real.norm_eq_abs, abs_mul, abs_of_nonneg (hs_nonneg q.1)]
      have hl := mul_le_mul (mul_le_mul (bump_lipschitz hr v₁ v₂) (hs_le_one q.1)
        (hs_nonneg q.1) (by positivity)) ha (norm_nonneg a) (by positivity)
      calc |b v₁ - b v₂| * s q.1 * ‖a‖
          ≤ ((1 / r) * dist v₁ v₂) * 1 * (r / 2) := hl
        _ = (1 / 2) * dist v₁ v₂ := by field_simp [ne_of_gt hr]
    have hterm2 : ‖(b v₂ * (s q.1 - s p.1)) • a‖ ≤ ‖a‖ * dist q.1 p.1 := by
      rw [norm_smul, Real.norm_eq_abs, abs_mul, abs_of_nonneg (hb_nonneg v₂)]
      have hs_eq : |s q.1 - s p.1| = dist q.1 p.1 := by
        change |(1 - (q.1 : ℝ)) - (1 - (p.1 : ℝ))| = |(q.1 : ℝ) - (p.1 : ℝ)|
        rw [show (1 - (q.1 : ℝ)) - (1 - (p.1 : ℝ)) = -((q.1 : ℝ) - (p.1 : ℝ)) by ring, abs_neg]
      rw [hs_eq]
      calc b v₂ * dist q.1 p.1 * ‖a‖
          ≤ 1 * dist q.1 p.1 * ‖a‖ :=
            mul_le_mul_of_nonneg_right
              (mul_le_mul_of_nonneg_right (hb_le_one v₂) dist_nonneg) (norm_nonneg a)
        _ = ‖a‖ * dist q.1 p.1 := by ring
    have hnorm : dist v₁ v₂ ≤ dist q.2 p.2 + (1 / 2) * dist v₁ v₂ + ‖a‖ * dist q.1 p.1 := by
      calc dist v₁ v₂ = ‖v₁ - v₂‖ := dist_eq_norm v₁ v₂
        _ = ‖(q.2 - p.2) - ((b v₁ - b v₂) * s q.1) • a -
            (b v₂ * (s q.1 - s p.1)) • a‖ := by rw [hdiff]
        _ ≤ ‖(q.2 - p.2) - ((b v₁ - b v₂) * s q.1) • a‖ +
            ‖(b v₂ * (s q.1 - s p.1)) • a‖ := norm_sub_le _ _
        _ ≤ (‖q.2 - p.2‖ + ‖((b v₁ - b v₂) * s q.1) • a‖) +
            ‖(b v₂ * (s q.1 - s p.1)) • a‖ := add_le_add (norm_sub_le _ _) le_rfl
        _ ≤ dist q.2 p.2 + (1 / 2) * dist v₁ v₂ + ‖a‖ * dist q.1 p.1 := by
            rw [← dist_eq_norm]; linarith
    have hbound : dist v₁ v₂ ≤ 2 * dist q.2 p.2 + 2 * ‖a‖ * dist q.1 p.1 := by linarith
    have hterm_a : 2 * ‖a‖ * dist q.1 p.1 ≤ ε / 4 := by
      have hle : 2 * ‖a‖ ≤ C := by dsimp only [C]; linarith
      calc 2 * ‖a‖ * dist q.1 p.1
          ≤ C * (ε / (4 * C)) :=
            mul_le_mul hle hq1.le dist_nonneg hC.le
        _ = ε / 4 := by field_simp [ne_of_gt hC]
    calc dist (inv q) (inv p)
        ≤ 2 * dist q.2 p.2 + 2 * ‖a‖ * dist q.1 p.1 := hbound
      _ < 2 * (ε / 4) + ε / 4 := by linarith
      _ < ε := by linarith
  refine ⟨⟨φ, inv, hcont_φ, hcont_inv, hleft, hright, fun z ↦ ?_⟩, ?_, ?_⟩
  · change z + (b z * (1 - (1 : ℝ))) • a = z
    simp
  · change 0 + (max 0 (1 - ‖(0 : Fin n → ℝ)‖ / r) * (1 - (0 : ℝ))) • a = a
    simp
  · intro t z hz
    have hge : r ≤ ‖z‖ := by
      simpa [mem_ball, dist_zero_right] using not_lt.mp (mt mem_ball.mpr hz)
    have h1 : 1 - ‖z‖ / r ≤ 0 := by
      have : 1 ≤ ‖z‖ / r := (one_le_div hr).mpr hge
      linarith
    have hb0 : b z = 0 := max_eq_left h1
    change z + (b z * s t) • a = z
    simp [hb0]

/-- Shifted Euclidean ball isotopy moving `x` to `y ∈ ball x (r / 2)` supported in `ball x r`. -/
private noncomputable def shiftBallIsotopy {n : ℕ} {x y : Fin n → ℝ} {r : ℝ} (hr : 0 < r)
    (hy : y ∈ ball x (r / 2)) :
    { H : Isotopy (Fin n → ℝ) // H.toFun (0, x) = y ∧
      ∀ t z, z ∉ ball x r → H.toFun (t, z) = z } := by
  have ha : ‖y - x‖ ≤ r / 2 := by
    simpa [mem_ball, dist_eq_norm] using (mem_ball.mp hy).le
  obtain ⟨H₀, h0, hfix⟩ := originBallIsotopy (y - x) hr ha
  let H : Isotopy (Fin n → ℝ) :=
    { toFun := fun p ↦ H₀.toFun (p.1, p.2 - x) + x
      invFun := fun p ↦ H₀.invFun (p.1, p.2 - x) + x
      continuous_toFun :=
        (H₀.continuous_toFun.comp (continuous_fst.prodMk (continuous_snd.sub continuous_const))).add
          continuous_const
      continuous_invFun :=
        (H₀.continuous_invFun.comp
          (continuous_fst.prodMk (continuous_snd.sub continuous_const))).add continuous_const
      left_inv := fun t z ↦ by
        simp only [add_sub_cancel_right, H₀.left_inv, sub_add_cancel]
      right_inv := fun t z ↦ by
        simp only [add_sub_cancel_right, H₀.right_inv, sub_add_cancel]
      at_one := fun z ↦ by
        simp only [H₀.at_one, sub_add_cancel] }
  refine ⟨H, ?_, fun t z hz ↦ ?_⟩
  · change H₀.toFun (0, x - x) + x = y
    rw [sub_self, h0, sub_add_cancel]
  · change H₀.toFun (t, z - x) + x = z
    have hz' : z - x ∉ ball (0 : Fin n → ℝ) r := by
      simpa [mem_ball, dist_zero_right, dist_eq_norm] using hz
    rw [hfix t (z - x) hz', sub_add_cancel]

/-- In a connected regular locally Euclidean space, any two points are linked by an ambient
isotopy ending at the identity. -/
private theorem exists_isotopy_connected {X : Type*} [TopologicalSpace X] [RegularSpace X]
    [PreconnectedSpace X] (he : LocalModels.Variable false X) (a b : X) :
    ∃ H : Isotopy X, H.toFun (0, a) = b := by
  classical
  let V : Set X := {x : X | ∃ H : Isotopy X, H.toFun (0, a) = x}
  have local_step : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, x ∈ V ↔ y ∈ V := by
    intro x
    obtain ⟨n, hn⟩ := he.out x
    obtain ⟨e, hxe⟩ := (show LocalModels.At x (Fin n → ℝ) from hn)
    obtain ⟨F, hF_nhds, hFcl, hFsub⟩ := exists_mem_nhds_isClosed_subset (e.open_source.mem_nhds hxe)
    obtain ⟨W, hWF, hWo, hxW⟩ := mem_nhds_iff.mp hF_nhds
    have hWcl : closure W ⊆ e.source := (closure_minimal hWF hFcl).trans hFsub
    have hWpre_open : IsOpen (e.symm ⁻¹' W ∩ e.target) := by
      rw [inter_comm]
      exact e.continuousOn_invFun.isOpen_inter_preimage e.open_target hWo
    have hWpre_mem : e x ∈ e.symm ⁻¹' W ∩ e.target :=
      ⟨by simpa [e.left_inv hxe] using hxW, e.map_source hxe⟩
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hWpre_open (e x) hWpre_mem
    let U : Set X := e.source ∩ e ⁻¹' ball (e x) (r / 2)
    have hUo : IsOpen U :=
      e.continuousOn_toFun.isOpen_inter_preimage e.open_source isOpen_ball
    have hxU : x ∈ U := ⟨hxe, mem_ball_self (half_pos hr)⟩
    refine ⟨U, hUo, hxU, fun y hyU ↦ ?_⟩
    obtain ⟨G, hG0, hGfix⟩ := shiftBallIsotopy hr hyU.2
    have hGfix_inv : ∀ t u, u ∉ ball (e x) r → G.invFun (t, u) = u := fun t u hu ↦ by
      have := G.left_inv t u
      rwa [hGfix t u hu] at this
    have hGmaps : ∀ t u, u ∈ ball (e x) r → G.toFun (t, u) ∈ ball (e x) r := fun t u hu ↦ by
      by_contra hnot
      have := hGfix_inv t (G.toFun (t, u)) hnot
      rw [G.left_inv] at this
      exact hnot (this ▸ hu)
    have hGmaps_inv : ∀ t u, u ∈ ball (e x) r → G.invFun (t, u) ∈ ball (e x) r := fun t u hu ↦ by
      by_contra hnot
      have := hGfix t (G.invFun (t, u)) hnot
      rw [G.right_inv] at this
      exact hnot (this ▸ hu)
    have hGtar : ∀ t z, z ∈ e.source → G.toFun (t, e z) ∈ e.target := fun t z hz ↦ by
      by_cases hb : e z ∈ ball (e x) r
      · exact (hball (hGmaps t (e z) hb)).2
      · rw [hGfix t (e z) hb]; exact e.map_source hz
    have hGtar_inv : ∀ t z, z ∈ e.source → G.invFun (t, e z) ∈ e.target := fun t z hz ↦ by
      by_cases hb : e z ∈ ball (e x) r
      · exact (hball (hGmaps_inv t (e z) hb)).2
      · rw [hGfix_inv t (e z) hb]; exact e.map_source hz
    let toF : I × X → X := fun p ↦ if p.2 ∈ e.source then e.symm (G.toFun (p.1, e p.2)) else p.2
    let invF : I × X → X := fun p ↦ if p.2 ∈ e.source then e.symm (G.invFun (p.1, e p.2)) else p.2
    have hK_sub : closure (e.symm '' ball (e x) r) ⊆ e.source := by
      refine (closure_mono ?_).trans hWcl
      rintro _ ⟨u, hu, rfl⟩
      exact (hball hu).1
    let O₁ : Set (I × X) := univ ×ˢ e.source
    let O₂ : Set (I × X) := univ ×ˢ (closure (e.symm '' ball (e x) r))ᶜ
    have hO₁ : IsOpen O₁ := isOpen_univ.prod e.open_source
    have hO₂ : IsOpen O₂ := isOpen_univ.prod isClosed_closure.isOpen_compl
    have hOcov : ∀ p : I × X, p ∈ O₁ ∨ p ∈ O₂ := fun p ↦ by
      by_cases hp : p.2 ∈ e.source
      · exact Or.inl ⟨trivial, hp⟩
      · exact Or.inr ⟨trivial, fun hcl ↦ hp (hK_sub hcl)⟩
    have hcont_toF : Continuous toF := by
      refine continuous_iff_continuousAt.mpr fun p ↦ ?_
      rcases hOcov p with hp₁ | hp₂
      · have heq : toF =ᶠ[𝓝 p] fun q ↦ e.symm (G.toFun (q.1, e q.2)) :=
          Filter.eventuallyEq_of_mem (hO₁.mem_nhds hp₁) fun q hq ↦ by
            simp only [toF, hq.2, ↓reduceIte]
        refine ContinuousAt.congr ?_ heq.symm
        have he_at : ContinuousAt (fun q : I × X ↦ e q.2) p :=
          (e.continuousOn_toFun.continuousAt (e.open_source.mem_nhds hp₁.2)).comp
            continuous_snd.continuousAt
        have hG_at : ContinuousAt (fun q : I × X ↦ G.toFun (q.1, e q.2)) p :=
          G.continuous_toFun.continuousAt.comp (continuous_fst.continuousAt.prodMk he_at)
        exact ContinuousAt.comp (g := e.symm) (f := fun q : I × X ↦ G.toFun (q.1, e q.2))
          (e.continuousOn_invFun.continuousAt (e.open_target.mem_nhds (hGtar p.1 p.2 hp₁.2))) hG_at
      · have heq : toF =ᶠ[𝓝 p] Prod.snd := by
          refine Filter.eventuallyEq_of_mem (hO₂.mem_nhds hp₂) fun q hq ↦ ?_
          dsimp only [toF]
          split_ifs with hqs
          · have hnot : e q.2 ∉ ball (e x) r := fun hb ↦
              hq.2 (subset_closure ⟨e q.2, hb, e.left_inv hqs⟩)
            rw [hGfix q.1 (e q.2) hnot, e.left_inv hqs]
          · rfl
        exact continuous_snd.continuousAt.congr heq.symm
    have hcont_invF : Continuous invF := by
      refine continuous_iff_continuousAt.mpr fun p ↦ ?_
      rcases hOcov p with hp₁ | hp₂
      · have heq : invF =ᶠ[𝓝 p] fun q ↦ e.symm (G.invFun (q.1, e q.2)) :=
          Filter.eventuallyEq_of_mem (hO₁.mem_nhds hp₁) fun q hq ↦ by
            simp only [invF, hq.2, ↓reduceIte]
        refine ContinuousAt.congr ?_ heq.symm
        have he_at : ContinuousAt (fun q : I × X ↦ e q.2) p :=
          (e.continuousOn_toFun.continuousAt (e.open_source.mem_nhds hp₁.2)).comp
            continuous_snd.continuousAt
        have hG_at : ContinuousAt (fun q : I × X ↦ G.invFun (q.1, e q.2)) p :=
          G.continuous_invFun.continuousAt.comp (continuous_fst.continuousAt.prodMk he_at)
        exact ContinuousAt.comp (g := e.symm) (f := fun q : I × X ↦ G.invFun (q.1, e q.2))
          (e.continuousOn_invFun.continuousAt (e.open_target.mem_nhds (hGtar_inv p.1 p.2 hp₁.2)))
          hG_at
      · have heq : invF =ᶠ[𝓝 p] Prod.snd := by
          refine Filter.eventuallyEq_of_mem (hO₂.mem_nhds hp₂) fun q hq ↦ ?_
          dsimp only [invF]
          split_ifs with hqs
          · have hnot : e q.2 ∉ ball (e x) r := fun hb ↦
              hq.2 (subset_closure ⟨e q.2, hb, e.left_inv hqs⟩)
            rw [hGfix_inv q.1 (e q.2) hnot, e.left_inv hqs]
          · rfl
        exact continuous_snd.continuousAt.congr heq.symm
    let Hloc : Isotopy X :=
      { toFun := toF
        invFun := invF
        continuous_toFun := hcont_toF
        continuous_invFun := hcont_invF
        left_inv := fun t z ↦ by
          dsimp only [toF, invF]
          by_cases hzs : z ∈ e.source
          · have hmem : e.symm (G.toFun (t, e z)) ∈ e.source := e.map_target (hGtar t z hzs)
            simp only [hzs, hmem, ↓reduceIte, e.right_inv (hGtar t z hzs), G.left_inv,
              e.left_inv hzs]
          · simp only [hzs, ↓reduceIte]
        right_inv := fun t z ↦ by
          dsimp only [toF, invF]
          by_cases hzs : z ∈ e.source
          · have hmem : e.symm (G.invFun (t, e z)) ∈ e.source := e.map_target (hGtar_inv t z hzs)
            simp only [hzs, hmem, ↓reduceIte, e.right_inv (hGtar_inv t z hzs), G.right_inv,
              e.left_inv hzs]
          · simp only [hzs, ↓reduceIte]
        at_one := fun z ↦ by
          dsimp only [toF]
          split_ifs with hzs
          · rw [G.at_one, e.left_inv hzs]
          · rfl }
    have hHxy : Hloc.toFun (0, x) = y := by
      simp only [Hloc, toF, hxe, ↓reduceIte, hG0, e.left_inv hyU.1]
    constructor
    · rintro ⟨H, hHa⟩
      exact ⟨H.trans Hloc, by change Hloc.toFun (0, H.toFun (0, a)) = y; rw [hHa, hHxy]⟩
    · rintro ⟨H, hHa⟩
      refine ⟨H.trans Hloc.symm, ?_⟩
      change Hloc.invFun (0, H.toFun (0, a)) = x
      rw [hHa, ← hHxy, Hloc.left_inv]
  have hVo : IsOpen V := isOpen_iff_forall_mem_open.mpr fun x hx ↦ by
    obtain ⟨U, hUo, hxU, hU⟩ := local_step x
    exact ⟨U, fun y hy ↦ (hU y hy).mp hx, hUo, hxU⟩
  have hVco : IsOpen Vᶜ := isOpen_iff_forall_mem_open.mpr fun x hx ↦ by
    obtain ⟨U, hUo, hxU, hU⟩ := local_step x
    exact ⟨U, fun y hy hyV ↦ hx ((hU y hy).mpr hyV), hUo, hxU⟩
  have hclopen : IsClopen V := ⟨isOpen_compl_iff.mp hVco, hVo⟩
  have hVne : V.Nonempty := ⟨a, Isotopy.refl X, rfl⟩
  have hVuniv : V = univ := (isClopen_iff.mp hclopen).resolve_left hVne.ne_empty
  exact show b ∈ V from hVuniv.symm ▸ mem_univ b

private theorem cylinder_isotopy {A X : Type*} {J : Type*} [TopologicalSpace A]
    [TopologicalSpace X] [CompletelyRegularSpace A] [RegularSpace X] [PreconnectedSpace X]
    (he : LocalModels.Variable false X) {U : Set A} (ho : IsOpen U)
    (hs : ∀ a ∈ U, ∀ b ∈ U, ∃ e : A ≃ₜ A, e a = b ∧ ∀ z ∉ U, e z = z)
    (x y : A × (J → X)) (hx : x.1 ∈ U) (hy : y.1 ∈ U) :
    ∃ e : A × (J → X) ≃ₜ A × (J → X), e x = y ∧ ∀ z, z.1 ∉ U → e z = z := by
  obtain ⟨eA, heA, hfixA⟩ := hs x.1 hx y.1 hy
  obtain ⟨u, hu, hz, ho'⟩ := completelyRegularSpace_iff_isOpen.mp inferInstance y.1 U ho hy
  choose H hH using fun j : J ↦ exists_isotopy_connected he (x.2 j) (y.2 j)
  let Φ : A × (J → X) ≃ₜ A × (J → X) :=
    { toFun := fun p ↦ (p.1, fun j ↦ (H j).toFun (u p.1, p.2 j))
      invFun := fun p ↦ (p.1, fun j ↦ (H j).invFun (u p.1, p.2 j))
      left_inv := fun p ↦ Prod.ext rfl (funext fun j ↦ (H j).left_inv (u p.1) (p.2 j))
      right_inv := fun p ↦ Prod.ext rfl (funext fun j ↦ (H j).right_inv (u p.1) (p.2 j))
      continuous_toFun := continuous_fst.prodMk (continuous_pi fun j ↦
        (H j).continuous_toFun.comp
          ((hu.comp continuous_fst).prodMk ((continuous_apply j).comp continuous_snd)))
      continuous_invFun := continuous_fst.prodMk (continuous_pi fun j ↦
        (H j).continuous_invFun.comp
          ((hu.comp continuous_fst).prodMk ((continuous_apply j).comp continuous_snd))) }
  refine ⟨(eA.prodCongr (_root_.Homeomorph.refl (J → X))).trans Φ, ?_, ?_⟩
  · refine Prod.ext heA (funext fun j ↦ ?_)
    change (H j).toFun (u (eA x.1), x.2 j) = y.2 j
    rw [heA, hz, hH j]
  · intro z hzn
    refine Prod.ext (hfixA z.1 hzn) (funext fun j ↦ ?_)
    change (H j).toFun (u (eA z.1), z.2 j) = z.2 j
    have ht : u z.1 = 1 := ho' hzn
    rw [hfixA z.1 hzn, ht, (H j).at_one]

/-- Every power of a connected, completely regular, locally Euclidean space is strongly locally
homogeneous. -/
theorem slh {ι X : Type*} [TopologicalSpace X] (hc : PreconnectedSpace X)
    (hcr : CompletelyRegularSpace X) (he : LocalModels.Variable false X) :
    StronglyLocallyHomogeneousSpace (ι → X) := by
  classical
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw x hx
  let A := (↥F → X)
  let e := _root_.Homeomorph.piEquivPiSubtypeProd (· ∈ F) (fun _ ↦ X)
  let B : Set A := univ.pi fun i ↦ V i.val
  have hb : IsOpen B := isOpen_set_pi finite_univ fun i _ ↦ (hv i i.property).1
  have ha : (e x).1 ∈ B := fun i _ ↦ (hv i i.property).2
  have hsl : StronglyLocallyHomogeneousSpace A :=
    LocalModels.slh (GroupPowerCharts.finitePower he)
  obtain ⟨U, hu, hxu, hub, ht⟩ := hsl.out _ _ hb ha
  let r := Prod.fst ∘ e
  refine ⟨r ⁻¹' U, hu.preimage (continuous_fst.comp e.continuous), hxu, ?_, ?_⟩
  · exact fun v hv' ↦ hs fun i hi ↦ hub hv' ⟨i, hi⟩ trivial
  · intro a ha b hb
    obtain ⟨k, hk, hfix⟩ := cylinder_isotopy he hu ht (e a) (e b) ha hb
    exact ⟨e.trans (k.trans e.symm), by simp [hk], fun z hz ↦ by simp [hfix (e z) hz]⟩

end TopologyByExample.PowerLocallyEuclideanSLH
