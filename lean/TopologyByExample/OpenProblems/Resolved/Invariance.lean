/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Pseudo.Pi
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Invariance of domain

A continuous injective map from `ℝⁿ` to itself is open (`isOpenMap_of_injective`). This is Brouwer's
theorem on the invariance of domain. The proof is the one of W. Kulpa in the form given by T. Tao:
if the image of the centre of a cube were not an inner point of the image of the cube, then the
inverse map could be approximated by a map without zeros, and this contradicts Brouwer's fixed point
theorem.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Metric MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.Invariance

variable {n : ℕ}

/-- Brouwer's theorem for the unit ball of the maximum norm. -/
theorem brouwer {F : (Fin n → ℝ) → (Fin n → ℝ)} (hF : ContinuousOn F (closedBall 0 1))
    (hm : MapsTo F (closedBall 0 1) (closedBall 0 1)) : ∃ x ∈ closedBall 0 1, F x = x := by
  have hmem : ∀ x : Fin n → ℝ, x ∈ closedBall 0 1 ↔ ∀ i, |x i| ≤ 1 := by
    intro x
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
    rfl
  let φ : (Fin n → unitInterval) → (Fin n → ℝ) := fun t i ↦ 2 * (t i : ℝ) - 1
  have hφ : Continuous φ := by fun_prop
  have hφm : ∀ t, φ t ∈ closedBall 0 1 := fun t ↦ (hmem _).2 fun i ↦ by
    have := (t i).property
    rw [abs_le]
    constructor <;> dsimp only [φ] <;> linarith [this.1, this.2]
  let ψ : (Fin n → ℝ) → (Fin n → unitInterval) := fun x i ↦
    projIcc 0 1 zero_le_one ((x i + 1) / 2)
  have hψ : Continuous ψ := continuous_pi fun i ↦
    continuous_projIcc.comp (((continuous_apply i).add continuous_const).div_const 2)
  have hφψ : ∀ x ∈ closedBall (0 : Fin n → ℝ) 1, φ (ψ x) = x := by
    intro x hx
    funext i
    have h1 := abs_le.1 ((hmem x).1 hx i)
    have h2 : (x i + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith [h1.1], by linarith [h1.2]⟩
    change 2 * ((projIcc 0 1 zero_le_one ((x i + 1) / 2) : unitInterval) : ℝ) - 1 = x i
    rw [projIcc_of_mem zero_le_one h2]
    ring
  obtain ⟨t, ht⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval n).out (ψ ∘ F ∘ φ)
    (hψ.comp (hF.comp_continuous hφ hφm))
  refine ⟨φ t, hφm t, ?_⟩
  rw [← hφψ _ (hm (hφm t))]
  exact congrArg φ ht

/-- The image of the centre of the unit cube under an injective map is an inner point of the
image. -/
theorem mem_interior_image {f : (Fin n → ℝ) → (Fin n → ℝ)} (hf : Continuous f)
    (hinj : Function.Injective f) : f 0 ∈ interior (f '' closedBall 0 1) := by
  set K : Set (Fin n → ℝ) := f '' closedBall 0 1 with hK
  have hKc : IsCompact K := (isCompact_closedBall 0 1).image hf
  -- an extension of the inverse map
  obtain ⟨G, hGc, hG⟩ : ∃ G : (Fin n → ℝ) → (Fin n → ℝ), Continuous G ∧
      ∀ x ∈ closedBall 0 1, G (f x) = x := by
    have : CompactSpace (closedBall (0 : Fin n → ℝ) 1) :=
      isCompact_iff_compactSpace.1 (isCompact_closedBall 0 1)
    have he : IsClosedEmbedding fun x : closedBall (0 : Fin n → ℝ) 1 ↦ f x :=
      (hf.comp continuous_subtypeVal).isClosedEmbedding
        (hinj.comp Subtype.val_injective)
    obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' he
      (⟨Subtype.val, continuous_subtypeVal⟩ : C(closedBall (0 : Fin n → ℝ) 1, Fin n → ℝ))
    exact ⟨g, g.continuous, fun x hx ↦ congrFun hg ⟨x, hx⟩⟩
  -- a map close to `G` has a zero
  have hzero : ∀ G' : (Fin n → ℝ) → (Fin n → ℝ), ContinuousOn G' K →
      (∀ y ∈ K, ‖G y - G' y‖ ≤ 1) → ∃ y ∈ K, G' y = 0 := by
    intro G' hG' hclose
    have hfK : MapsTo f (closedBall 0 1) K := mapsTo_image _ _
    obtain ⟨x, hx, hx2⟩ := brouwer (F := fun x ↦ x - G' (f x))
      (continuousOn_id.sub (hG'.comp hf.continuousOn hfK)) (fun x hx ↦ by
        rw [mem_closedBall_zero_iff]
        have := hclose _ (hfK hx)
        rwa [hG x hx] at this)
    exact ⟨f x, hfK hx, by simpa using hx2⟩
  by_contra hint
  have hf0 : f 0 ∈ K := mem_image_of_mem _ (mem_closedBall_self zero_le_one)
  have hG0 : G (f 0) = 0 := hG 0 (mem_closedBall_self zero_le_one)
  -- `G` is small near `f 0`
  obtain ⟨r, hr, hGr⟩ : ∃ r > 0, ∀ y ∈ ball (f 0) r, ‖G y‖ < 1 / 4 := by
    have h1 : ∀ᶠ y in 𝓝 (f 0), ‖G y‖ < 1 / 4 := by
      refine (hGc.norm.tendsto _).eventually_lt_const ?_
      rw [hG0, norm_zero]
      norm_num
    exact Metric.eventually_nhds_iff_ball.1 h1
  -- a point outside `K` near `f 0`
  obtain ⟨c, hcK, hcr⟩ : ∃ c, c ∉ K ∧ dist c (f 0) < r / 2 := by
    by_contra hcon
    push Not at hcon
    exact hint (mem_interior.2 ⟨ball (f 0) (r / 2), fun y hy ↦ by
      by_contra h
      exact (hcon y h).not_gt hy, isOpen_ball, mem_ball_self (half_pos hr)⟩)
  set ε : ℝ := r / 2 with hε
  have hε0 : 0 < ε := half_pos hr
  have hcb : ∀ y ∈ closedBall c ε, ‖G y‖ < 1 / 4 := fun y hy ↦ hGr y (by
    rw [mem_ball]
    linarith [dist_triangle y c (f 0), mem_closedBall.1 hy])
  -- `G` does not vanish on the part of `K` far from `c`
  have hG1 : ∀ y ∈ K, ε ≤ dist y c → G y ≠ 0 := by
    rintro _ ⟨x, hx, rfl⟩ hy h0
    rw [hG x hx] at h0
    rw [h0, dist_comm] at hy
    exact absurd hcr hy.not_gt
  obtain ⟨δ, hδ, hδ1, hGδ⟩ : ∃ δ > 0, δ ≤ 1 / 4 ∧ ∀ y ∈ K, ε ≤ dist y c → δ ≤ ‖G y‖ := by
    have hc : IsCompact (K ∩ {y | ε ≤ dist y c}) :=
      hKc.inter_right (isClosed_le continuous_const (continuous_id.dist continuous_const))
    rcases (K ∩ {y | ε ≤ dist y c}).eq_empty_or_nonempty with h1 | h1
    · exact ⟨1 / 4, by norm_num, le_rfl, fun y hy hy2 ↦ absurd (h1 ▸ ⟨hy, hy2⟩ :
        y ∈ (∅ : Set (Fin n → ℝ))) (notMem_empty y)⟩
    · obtain ⟨y₀, hy₀, hmin⟩ := hc.exists_isMinOn h1 hGc.norm.continuousOn
      exact ⟨min (1 / 4) ‖G y₀‖, lt_min (by norm_num) (norm_pos_iff.2 (hG1 y₀ hy₀.1 hy₀.2)),
        min_le_left _ _, fun y hy hy2 ↦ (min_le_right _ _).trans (hmin ⟨hy, hy2⟩)⟩
  -- a smooth map near `G` without zeros on the sphere around `c`
  obtain ⟨P, hPc, hPG, hPs⟩ : ∃ P : (Fin n → ℝ) → (Fin n → ℝ), Continuous P ∧
      (∀ y, ‖P y - G y‖ < δ) ∧ ∀ y ∈ sphere c ε, P y ≠ 0 := by
    obtain ⟨Q, hQ, hQG, -⟩ := hGc.exists_contDiff_approx 1 (ε := fun _ ↦ δ / 2) continuous_const
      (fun _ ↦ half_pos hδ)
    have hQd : Differentiable ℝ Q := hQ.differentiable one_ne_zero
    have hnull : (volume : Measure (Fin n → ℝ)) (Q '' sphere c ε) = 0 :=
      addHaar_image_eq_zero_of_differentiableOn_of_addHaar_eq_zero volume hQd.differentiableOn
        (Measure.addHaar_sphere_of_ne_zero volume c hε0.ne')
    obtain ⟨v, hv, hvQ⟩ : ∃ v ∈ ball (0 : Fin n → ℝ) (δ / 2), v ∉ Q '' sphere c ε := by
      by_contra hcon
      push Not at hcon
      exact (measure_ball_pos volume (0 : Fin n → ℝ) (half_pos hδ)).ne'
        (measure_mono_null hcon hnull)
    refine ⟨fun y ↦ Q y - v, hQ.continuous.sub continuous_const, fun y ↦ ?_, fun y hy h0 ↦
      hvQ ⟨y, hy, sub_eq_zero.1 h0⟩⟩
    have h1 := hQG y
    rw [dist_eq_norm] at h1
    rw [mem_ball_zero_iff] at hv
    calc ‖Q y - v - G y‖ = ‖(Q y - G y) - v‖ := by congr 1; abel
      _ ≤ ‖Q y - G y‖ + ‖v‖ := norm_sub_le _ _
      _ < δ := by linarith
  -- push `K` off the ball around `c`
  let Φ : (Fin n → ℝ) → (Fin n → ℝ) := fun y ↦ c + max (ε / dist y c) 1 • (y - c)
  have hΦfar : ∀ y, ε ≤ dist y c → Φ y = y := by
    intro y hy
    have h1 : ε / dist y c ≤ 1 := (div_le_one (hε0.trans_le hy)).2 hy
    change c + max (ε / dist y c) 1 • (y - c) = y
    rw [max_eq_right h1, one_smul, add_sub_cancel]
  have hΦnear : ∀ y, y ≠ c → dist y c ≤ ε → dist (Φ y) c = ε := by
    intro y hy hyε
    have h0 : 0 < dist y c := dist_pos.2 hy
    have h1 : 1 ≤ ε / dist y c := (one_le_div h0).2 hyε
    change dist (c + max (ε / dist y c) 1 • (y - c)) c = ε
    rw [max_eq_left h1, dist_eq_norm, add_sub_cancel_left, norm_smul, ← dist_eq_norm y c,
      Real.norm_of_nonneg (by positivity), div_mul_cancel₀ _ h0.ne']
  have hne : ∀ y ∈ K, y ≠ c := fun y hy h ↦ hcK (h ▸ hy)
  have hΦc : ContinuousOn Φ K := by
    have h1 : ContinuousOn (fun y ↦ ε / dist y c) K := continuousOn_const.div
      (continuous_id.dist continuous_const).continuousOn fun y hy ↦ (dist_pos.2 (hne y hy)).ne'
    have h2 : ContinuousOn (fun y ↦ max (ε / dist y c) 1 • (y - c)) K :=
      (h1.sup continuousOn_const).smul (continuousOn_id.sub continuousOn_const)
    exact continuousOn_const.add h2
  obtain ⟨y, hy, hy0⟩ := hzero (P ∘ Φ) (hPc.comp_continuousOn hΦc) (fun y hy ↦ by
    have h1 := (hPG (Φ y)).le
    rw [norm_sub_rev] at h1
    rcases le_total ε (dist y c) with h2 | h2
    · rw [Function.comp_apply, hΦfar y h2] at *
      linarith
    · have h3 := hcb y (mem_closedBall.2 h2)
      have h4 := hcb (Φ y) (mem_closedBall.2 (hΦnear y (hne y hy) h2).le)
      calc ‖G y - P (Φ y)‖ = ‖(G y - G (Φ y)) + (G (Φ y) - P (Φ y))‖ := by congr 1; abel
        _ ≤ ‖G y - G (Φ y)‖ + ‖G (Φ y) - P (Φ y)‖ := norm_add_le _ _
        _ ≤ (‖G y‖ + ‖G (Φ y)‖) + ‖G (Φ y) - P (Φ y)‖ := by gcongr; exact norm_sub_le _ _
        _ ≤ 1 := by linarith)
  rw [Function.comp_apply] at hy0
  rcases le_total ε (dist y c) with h2 | h2
  · rw [hΦfar y h2] at hy0
    have h1 := hPG y
    rw [hy0, zero_sub, norm_neg] at h1
    exact absurd (hGδ y hy h2) h1.not_ge
  · exact hPs (Φ y) (mem_sphere.2 (hΦnear y (hne y hy) h2)) hy0

/-- **Invariance of domain.** A continuous injective map of `ℝⁿ` to itself is open. -/
public theorem isOpenMap_of_injective {f : (Fin n → ℝ) → (Fin n → ℝ)} (hf : Continuous f)
    (hinj : Function.Injective f) : IsOpenMap f := by
  rw [isOpenMap_iff_nhds_le]
  intro x U hU
  obtain ⟨r, hr, h1⟩ := Metric.mem_nhds_iff.1 (mem_map.1 hU)
  have hr2 : r / 2 ≠ 0 := (half_pos hr).ne'
  have h2 := mem_interior_image (f := fun z ↦ f (x + (r / 2) • z))
    (hf.comp (continuous_const.add (continuous_const_smul _)))
    (fun a b h ↦ smul_right_injective _ hr2 (add_left_cancel (hinj h)))
  rw [smul_zero, add_zero] at h2
  refine mem_of_superset (mem_interior_iff_mem_nhds.1 h2) ?_
  rintro _ ⟨z, hz, rfl⟩
  refine h1 (mem_ball_iff_norm.2 ?_)
  rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg (half_pos hr).le]
  have := mem_closedBall_zero_iff.1 hz
  nlinarith

end TopologyByExample.OpenProblems.Resolved.Invariance
