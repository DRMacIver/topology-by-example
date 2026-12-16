/-
Copyright (c) 2026 The Tau Ceti contributors, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors, Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.GaugeRescale
public import Mathlib.Analysis.Normed.Group.AddTorsor
public import Mathlib.Analysis.Normed.Group.BallSphere
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Analysis.Normed.Module.Ball.Pointwise
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.LinearAlgebra.AffineSpace.Centroid
public import Mathlib.LinearAlgebra.Span.Defs
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.UnitInterval

/-!
# `TauCeti.Analysis.All`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TauCeti.Analysis.Normed.Affine.Centroid
section _Consolidated_001

/-!
# Distances to the centroid of finitely many points

For a nonempty finite family of points `p i`, `i ∈ s`, in a pseudometric affine space over a
real seminormed space, whose pairwise distances are at most `d`, the centroid `s.centroid ℝ p`
lies within `(1 - 1 / #s) * d` of each point `p j`, `j ∈ s`. More precisely, the centroid of a
nonempty subfamily `t ⊆ s` lies within `(1 - #t / #s) * d` of the whole family’s centroid.
These are the estimates behind the shrinking of barycentric subdivision: the vertices of a
simplex of the barycentric subdivision of a `k`-simplex of diameter `d` are centroids of nested
faces, hence lie within `k / (k + 1) * d` of each other.

## Main results

* `Finset.dist_centroid_le_sum_dist`: distance to the centroid is bounded by the average distance.
* `Finset.dist_centroid_le`: the centroid lies in every closed ball containing the points.
* `Finset.dist_centroid_apply_le`: the distance from the centroid to one of the points.
* `Finset.dist_centroid_centroid_le_of_subset`: the distance between the centroids of a family
  and of a nonempty subfamily.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of Proposition 2.21, step (2).

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Finset Metric

namespace Finset

variable {ι : Type*} {s t : Finset ι}

variable {V P : Type*} [SeminormedAddCommGroup V] [NormedSpace ℝ V] [PseudoMetricSpace P]
  [NormedAddTorsor V P] {p : ι → P}

/-- Distance to the centroid is at most the average distance to the points. -/
theorem dist_centroid_le_sum_dist (hs : s.Nonempty) (q : P) :
    dist (s.centroid ℝ p) q ≤ (#s : ℝ)⁻¹ * ∑ i ∈ s, dist (p i) q := by
  rw [dist_eq_norm_vsub V, centroid_def,
    ← s.sum_smul_vsub_const_eq_affineCombination_vsub _ _ _
      (s.sum_centroidWeights_eq_one_of_nonempty ℝ hs)]
  calc
    _ ≤ ∑ i ∈ s, ‖s.centroidWeights ℝ i • (p i -ᵥ q)‖ := norm_sum_le _ _
    _ = (#s : ℝ)⁻¹ * ∑ i ∈ s, dist (p i) q := by
      simp [norm_smul, dist_eq_norm_vsub V, ← mul_sum]

/-- The centroid of a nonempty family of points lies in every closed ball containing all of
them. -/
theorem dist_centroid_le (hs : s.Nonempty) {q : P} {r : ℝ} (h : ∀ i ∈ s, dist (p i) q ≤ r) :
    dist (s.centroid ℝ p) q ≤ r := by
  refine (dist_centroid_le_sum_dist hs q).trans ?_
  calc
    _ ≤ (#s : ℝ)⁻¹ * (#s * r) := by
      gcongr
      simpa using sum_le_card_nsmul s (fun i => dist (p i) q) r h
    _ = r := by
      rw [← mul_assoc, inv_mul_cancel₀ (by exact_mod_cast hs.card_pos.ne'), one_mul]

/-- If the distances from points outside a nonempty subfamily to points inside it are at most `d`,
the centroids are at distance at most `(1 - #t / #s) * d`. In particular, the bound is zero when
the two index sets agree. -/
theorem dist_centroid_centroid_le_of_subset [DecidableEq ι] {d : ℝ}
    (hd : ∀ i ∈ s \ t, ∀ j ∈ t, dist (p i) (p j) ≤ d) (hts : t ⊆ s) (ht : t.Nonempty) :
    dist (t.centroid ℝ p) (s.centroid ℝ p) ≤ (1 - (#t : ℝ) / #s) * d := by
  classical
  have hs := ht.mono hts
  have hcard : (#s : ℝ) ≠ 0 := by exact_mod_cast hs.card_pos.ne'
  -- The displacements within the smaller family sum to zero at its own centroid.
  have htzero : ∑ i ∈ t, (p i -ᵥ t.centroid ℝ p) = 0 := by
    have h := t.sum_smul_vsub_const_eq_affineCombination_vsub
      (t.centroidWeights ℝ) p (t.centroid ℝ p)
      (t.sum_centroidWeights_eq_one_of_nonempty ℝ ht)
    rw [← centroid_def, vsub_self] at h
    simp only [centroidWeights_apply, ← smul_sum] at h
    exact (smul_eq_zero.mp h).resolve_left (inv_ne_zero (by exact_mod_cast ht.card_pos.ne'))
  have hdist : ∀ i ∈ s \ t, dist (p i) (t.centroid ℝ p) ≤ d := fun i hi => by
    rw [dist_comm]
    exact dist_centroid_le ht fun j hj => by simpa [dist_comm] using hd i hi j hj
  calc
    dist (t.centroid ℝ p) (s.centroid ℝ p)
        = ‖(#s : ℝ)⁻¹ • ∑ i ∈ s \ t, (p i -ᵥ t.centroid ℝ p)‖ := by
      rw [dist_comm, dist_eq_norm_vsub V, centroid_def,
        ← s.sum_smul_vsub_const_eq_affineCombination_vsub _ _ _
          (s.sum_centroidWeights_eq_one_of_nonempty ℝ hs)]
      simp only [centroidWeights_apply, ← smul_sum, ← sum_sdiff hts, htzero, smul_zero, add_zero]
    _ ≤ (#s : ℝ)⁻¹ * ∑ i ∈ s \ t, dist (p i) (t.centroid ℝ p) := by
      rw [norm_smul, Real.norm_of_nonneg (by positivity)]
      simp_rw [dist_eq_norm_vsub V]
      exact mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by positivity)
    _ ≤ (#s : ℝ)⁻¹ * (#(s \ t) * d) := by
      gcongr
      simpa using sum_le_card_nsmul (s \ t) (fun i => dist (p i) (t.centroid ℝ p)) d
        hdist
    _ = (1 - (#t : ℝ) / #s) * d := by
      rw [card_sdiff_of_subset hts, Nat.cast_sub (card_le_card hts)]
      field_simp

/-- If `j ∈ s` and the other points `p i`, `i ∈ s.erase j`, are at distance at most `d` from `p j`,
then the centroid lies within `(1 - 1 / #s) * d` of `p j`. -/
theorem dist_centroid_apply_le [DecidableEq ι] {d : ℝ} {j : ι}
    (hd : ∀ i ∈ s.erase j, dist (p i) (p j) ≤ d)
    (hj : j ∈ s) : dist (s.centroid ℝ p) (p j) ≤ (1 - (#s : ℝ)⁻¹) * d := by
  have h := dist_centroid_centroid_le_of_subset (t := {j})
    (fun i hi k hk => by
      have hi' : i ∈ s.erase j := by simpa only [sdiff_singleton_eq_erase] using hi
      simpa only [mem_singleton.mp hk] using hd i hi')
    (singleton_subset_iff.mpr hj) (singleton_nonempty j)
  simpa [dist_comm] using h

end Finset

end

end _Consolidated_001

-- Source: TauCeti.Analysis.Normed.Module.Ball
section _Consolidated_002

/-!
# Metric balls and spheres in normed spaces

This file records how the affine map `y ↦ c • y +ᵥ x` pulls metric balls, closed balls, and
spheres back to their corresponding sets centered at zero.

The preimage formulas need only `[Norm 𝕜] [SMul 𝕜 E] [NormSMulClass 𝕜 E]` on the
scalars and their action. Balls and closed balls require `0 < ‖c‖`; spheres only require
`‖c‖ ≠ 0`. Over a normed division ring these conditions are equivalent to `c ≠ 0`, via
`norm_pos_iff` and `norm_ne_zero_iff` respectively.

The range formula identifies a positive real scaling of the unit sphere with the sphere
of that radius in a seminormed real vector space. Two points on a sphere of nonzero radius
centered at zero lie on the same line exactly when they are equal or antipodal.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TauCeti

section Preimage

variable {𝕜 E P : Type*} [Norm 𝕜] [SeminormedAddCommGroup E]
  [SMul 𝕜 E] [NormSMulClass 𝕜 E] [PseudoMetricSpace P] [NormedAddTorsor E P]

/-- The affine normalization map `y ↦ c • y +ᵥ x` pulls the ball `Metric.ball x (‖c‖ * r)` back
to `Metric.ball 0 r`, for a scale `c` of positive norm. -/
@[simp]
theorem preimage_smul_vadd_ball_norm (x : P) {c : 𝕜} (hc : 0 < ‖c‖) (r : ℝ) :
    ((fun y : E ↦ c • y +ᵥ x) ⁻¹' Metric.ball x (‖c‖ * r)) = Metric.ball 0 r := by
  ext y
  simp only [Set.mem_preimage, Metric.mem_ball, dist_vadd_left, dist_zero_right, norm_smul]
  exact mul_lt_mul_iff_right₀ hc

/-- The affine map `y ↦ c • y +ᵥ x` pulls the closed ball of radius `‖c‖ * r` about `x`
back to the closed ball of radius `r` about `0`. -/
@[simp]
theorem preimage_smul_vadd_closedBall (x : P) {c : 𝕜} (hc : 0 < ‖c‖) (r : ℝ) :
    ((fun y : E ↦ c • y +ᵥ x) ⁻¹' Metric.closedBall x (‖c‖ * r)) =
      Metric.closedBall 0 r := by
  ext y
  simp only [Set.mem_preimage, Metric.mem_closedBall, dist_vadd_left, dist_zero_right, norm_smul]
  exact mul_le_mul_iff_right₀ hc

/-- The affine map `y ↦ c • y +ᵥ x` pulls the sphere of radius `‖c‖ * r` about `x`
back to the sphere of radius `r` about `0`, provided `‖c‖ ≠ 0`. -/
@[simp]
theorem preimage_smul_vadd_sphere (x : P) {c : 𝕜} (hc : ‖c‖ ≠ 0) (r : ℝ) :
    ((fun y : E ↦ c • y +ᵥ x) ⁻¹' Metric.sphere x (‖c‖ * r)) = Metric.sphere 0 r := by
  ext y
  simp only [Set.mem_preimage, Metric.mem_sphere, dist_vadd_left, dist_zero_right, norm_smul]
  exact mul_right_inj' hc

end Preimage

section Sphere

variable {E : Type*} [SeminormedAddCommGroup E] [NormedSpace ℝ E]

/-- The image of the unit sphere under scaling by a positive real `c` is the sphere of radius
`c`. -/
@[simp]
theorem range_smul_coe_sphere {c : ℝ} (hc : 0 < c) :
    Set.range (fun u : Metric.sphere (0 : E) 1 ↦ c • (u : E)) = Metric.sphere 0 c := by
  rw [Set.range_comp' (c • ·) Subtype.val, Subtype.range_coe, Set.image_smul,
    smul_sphere' hc.ne', smul_zero, Real.norm_of_nonneg hc.le, mul_one]

/-- Two points of a sphere of nonzero radius centered at zero in a real seminormed space
lie on the same line exactly when they are equal or antipodal. -/
@[simp]
theorem coe_mem_span_singleton_iff {r : ℝ} (hr : r ≠ 0) {x p : Metric.sphere (0 : E) r} :
    (x : E) ∈ ℝ ∙ (p : E) ↔ x = p ∨ x = -p := by
  refine ⟨fun h => ?_, ?_⟩
  · obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.1 h
    have habs : |a| = 1 := by
      apply (mul_eq_right₀ hr).1
      simpa [← ha, norm_smul] using norm_eq_of_mem_sphere x
    rcases (abs_eq zero_le_one).1 habs with rfl | rfl
    · exact Or.inl (Subtype.ext (by rw [← ha, one_smul]))
    · exact Or.inr (Subtype.ext (by rw [← ha, coe_neg_sphere, neg_one_smul]))
  · rintro (rfl | rfl)
    · exact Submodule.mem_span_singleton_self _
    · rw [coe_neg_sphere]
      exact Submodule.neg_mem _ (Submodule.mem_span_singleton_self _)

/-- The unit sphere minus `p` and `-p` is the set of its points off the line through `p`. -/
theorem compl_singleton_inter_compl_singleton_neg_eq (p : Metric.sphere (0 : E) 1) :
    ({p}ᶜ ∩ {-p}ᶜ : Set (Metric.sphere (0 : E) 1)) =
      ({x | (x : E) ∉ ℝ ∙ (p : E)} : Set (Metric.sphere (0 : E) 1)) := by
  ext x
  simp [not_or]

end Sphere

section Normalization

variable {E : Type*} [SeminormedAddCommGroup E] [NormedSpace ℝ E]

/-- A point inside a ball of positive radius has normalized coordinate in the unit ball. -/
theorem norm_inv_smul_sub_lt_one {c z : E} {R : ℝ} (hR : 0 < R)
    (hz : ‖z - c‖ < R) : ‖R⁻¹ • (z - c)‖ < 1 := by
  rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_of_pos hR]
  exact (inv_mul_lt_iff₀ hR).2 (by simpa using hz)

/-- A boundary point of a ball of positive radius has unit norm in normalized coordinates. -/
theorem norm_inv_smul_sub_eq_one_of_norm_sub_eq {c z : E} {R : ℝ}
    (hR : 0 < R) (hz : ‖z - c‖ = R) : ‖R⁻¹ • (z - c)‖ = 1 := by
  rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_of_pos hR, hz]
  exact inv_mul_cancel₀ hR.ne'

end Normalization

end TauCeti

end

end _Consolidated_002

-- Source: TauCeti.Analysis.Normed.Module.Ball.Homeomorph
section _Consolidated_003

/-!
# Homeomorphisms onto the unit balls of normed spaces

A continuous linear equivalence `L : E ≃L[ℝ] F` of real normed spaces carries the closed unit ball
of `E` onto a convex body of `F`, which is usually not the closed unit ball of `F`.  Rescaling
each ray through the origin by the ratio of the gauges of the two convex bodies, which is Mathlib's
`gaugeRescaleHomeomorph`, corrects this: the result
`ContinuousLinearEquiv.unitBallHomeomorph L : E ≃ₜ F` is a homeomorphism carrying the open unit
ball, the closed unit ball and the unit sphere of `E` onto those of `F`.

The typical use compares the closed unit ball of the sup norm on `Fin n → ℝ`, which is the domain
of the characteristic maps of a CW complex, with the Euclidean unit disk.

Mathlib's radial homeomorphism `Homeomorph.unitBall : E ≃ₜ ball 0 1` of a real normed space onto
its open unit ball, followed by the inclusion of the open unit ball in the closed unit ball, is an
open embedding of `E` into the closed unit ball. It lets a chart valued in `E` be read as a chart
valued in the closed unit ball.

## Main declarations

* `ContinuousLinearEquiv.unitBallHomeomorph`: the rescaled homeomorphism.
* `ContinuousLinearEquiv.image_unitBallHomeomorph_closedBall`,
  `ContinuousLinearEquiv.image_unitBallHomeomorph_ball` and
  `ContinuousLinearEquiv.image_unitBallHomeomorph_sphere`: it matches the closed unit balls, the
  open unit balls and the unit spheres.
* `TauCeti.isOpenEmbedding_inclusion_comp_unitBall`: `E` embeds openly in its closed unit ball.
* `TauCeti.nonempty_homeomorph_cube_closedBall`: the closed unit ball of a real normed space of
  finite dimension `k` is homeomorphic to the cube `Iᵏ`.
* `TauCeti.sphereHomeomorphOfFinrankEq`: the unit spheres of two finite-dimensional real normed
  spaces of the same dimension are homeomorphic.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open Metric Set Topology

namespace ContinuousLinearEquiv

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] (L : E ≃L[ℝ] F)

/-- The homeomorphism `E ≃ₜ F` obtained from a continuous linear equivalence `L : E ≃L[ℝ] F` by
rescaling each ray through the origin so that the image `L '' closedBall 0 1` of the closed unit
ball of `E` lands on the closed unit ball of `F` (`gaugeRescaleHomeomorph`). -/
def unitBallHomeomorph : E ≃ₜ F :=
  L.toHomeomorph.trans <| gaugeRescaleHomeomorph (L '' closedBall 0 1) (closedBall 0 1)
    ((convex_closedBall 0 1).linear_image L.toLinearMap)
    (by simpa using
      L.toHomeomorph.isOpenMap.image_mem_nhds (closedBall_mem_nhds (0 : E) one_pos))
    ((NormedSpace.isVonNBounded_closedBall ℝ E 1).image L.toContinuousLinearMap)
    (convex_closedBall 0 1) (closedBall_mem_nhds 0 one_pos)
    (NormedSpace.isVonNBounded_closedBall ℝ F 1)

lemma unitBallHomeomorph_apply (x : E) :
    L.unitBallHomeomorph x = gaugeRescale (L '' closedBall 0 1) (closedBall 0 1) (L x) :=
  (rfl)

/-- `ContinuousLinearEquiv.unitBallHomeomorph L` carries the closed unit ball onto the closed unit
ball. -/
@[simp]
theorem image_unitBallHomeomorph_closedBall :
    L.unitBallHomeomorph '' closedBall 0 1 = closedBall 0 1 := by
  have h := image_gaugeRescaleHomeomorph_closure
    (s := L '' closedBall 0 1) (t := closedBall (0 : F) 1)
    ((convex_closedBall 0 1).linear_image L.toLinearMap)
    (by simpa using
      L.toHomeomorph.isOpenMap.image_mem_nhds (closedBall_mem_nhds (0 : E) one_pos))
    ((NormedSpace.isVonNBounded_closedBall ℝ E 1).image L.toContinuousLinearMap)
    (convex_closedBall 0 1)
    (closedBall_mem_nhds (0 : F) one_pos) (NormedSpace.isVonNBounded_closedBall ℝ F 1)
  have hcl : IsClosed (L '' closedBall (0 : E) 1) :=
    L.toHomeomorph.isClosedMap _ isClosed_closedBall
  rw [hcl.closure_eq, closure_closedBall] at h
  rw [← h, image_image]
  -- `unitBallHomeomorph L` is by definition `L` followed by the gauge rescaling.
  rfl

/-- `ContinuousLinearEquiv.unitBallHomeomorph L` carries the open unit ball onto the open unit
ball. -/
@[simp]
theorem image_unitBallHomeomorph_ball :
    L.unitBallHomeomorph '' ball 0 1 = ball 0 1 := by
  simpa only [interior_closedBall _ one_ne_zero, image_unitBallHomeomorph_closedBall] using
    L.unitBallHomeomorph.image_interior (closedBall 0 1)

/-- `ContinuousLinearEquiv.unitBallHomeomorph L` carries the unit sphere onto the unit sphere. -/
@[simp]
theorem image_unitBallHomeomorph_sphere :
    L.unitBallHomeomorph '' sphere 0 1 = sphere 0 1 := by
  simpa only [frontier_closedBall _ one_ne_zero, image_unitBallHomeomorph_closedBall] using
    L.unitBallHomeomorph.image_frontier (closedBall 0 1)

end ContinuousLinearEquiv

namespace TauCeti

variable {E : Type*} [SeminormedAddCommGroup E] [NormedSpace ℝ E]

/-- The radial homeomorphism `Homeomorph.unitBall` of `E` onto its open unit ball, followed by the
inclusion of the open unit ball in the closed unit ball, is an open embedding of `E` into the
closed unit ball. -/
theorem isOpenEmbedding_inclusion_comp_unitBall :
    IsOpenEmbedding (inclusion (ball_subset_closedBall (x := (0 : E)) (ε := 1)) ∘
      Homeomorph.unitBall) :=
  (IsOpenEmbedding.inclusion _ (isOpen_ball.preimage continuous_subtypeVal)).comp
    Homeomorph.unitBall.isOpenEmbedding

open unitInterval in
/-- **The closed unit ball of a finite-dimensional real normed space is a cube.** The closed unit
ball of a real normed space of finite dimension `k` is homeomorphic to the cube `Iᵏ`. -/
theorem nonempty_homeomorph_cube_closedBall (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] :
    Nonempty ((Fin (Module.finrank ℝ F) → I) ≃ₜ closedBall (0 : F) 1) := by
  set k := Module.finrank ℝ F
  let L : (Fin k → ℝ) ≃L[ℝ] F := ContinuousLinearEquiv.ofFinrankEq (by simp [k])
  let e : closedBall (0 : Fin k → ℝ) 1 ≃ₜ closedBall (0 : F) 1 :=
    (L.unitBallHomeomorph.image _).trans
      (Homeomorph.setCongr L.image_unitBallHomeomorph_closedBall)
  -- The affine change `t ↦ 2t - 1` identifies `Iᵏ` with the closed unit ball of the sup norm.
  have hmem (c : Fin k → I) : (fun i ↦ 2 * (c i : ℝ) - 1) ∈ closedBall (0 : Fin k → ℝ) 1 :=
    mem_closedBall_zero_iff.2 <| (pi_norm_le_iff_of_nonneg zero_le_one).2 fun i ↦ by
      rw [Real.norm_eq_abs, abs_le]
      constructor <;> linarith [(c i).2.1, (c i).2.2]
  let a : (Fin k → I) → closedBall (0 : Fin k → ℝ) 1 := fun c ↦ ⟨_, hmem c⟩
  have ha : Continuous a := (continuous_pi fun i ↦ by fun_prop).subtype_mk hmem
  have hai : Function.Injective a := fun c c' hcc' ↦ funext fun i ↦ Subtype.ext <| by
    have := congr_fun (congrArg Subtype.val hcc') i
    simp only [a] at this
    linarith
  have has : Function.Surjective a := by
    rintro ⟨x, hx⟩
    have hxi (i : Fin k) : |x i| ≤ 1 := by
      simpa [Real.norm_eq_abs] using
        (pi_norm_le_iff_of_nonneg zero_le_one).1 (mem_closedBall_zero_iff.1 hx) i
    refine ⟨fun i ↦ ⟨(x i + 1) / 2, ?_, ?_⟩, Subtype.ext (funext fun i ↦ ?_)⟩
    · linarith [(abs_le.1 (hxi i)).1]
    · linarith [(abs_le.1 (hxi i)).2]
    · simp only [a]
      ring
  exact ⟨(e.continuous.comp ha).homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ (e.bijective.comp ⟨hai, has⟩))⟩

section Sphere

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

/-- The unit spheres of two finite-dimensional real normed spaces of the same dimension are
homeomorphic, through `ContinuousLinearEquiv.unitBallHomeomorph` applied to
`ContinuousLinearEquiv.ofFinrankEq`. -/
def sphereHomeomorphOfFinrankEq (hEF : Module.finrank ℝ E = Module.finrank ℝ F) :
    sphere (0 : E) 1 ≃ₜ sphere (0 : F) 1 :=
  let L : E ≃L[ℝ] F := ContinuousLinearEquiv.ofFinrankEq hEF
  (L.unitBallHomeomorph.image _).trans (Homeomorph.setCongr L.image_unitBallHomeomorph_sphere)

/-- `TauCeti.sphereHomeomorphOfFinrankEq` is the restriction of
`ContinuousLinearEquiv.unitBallHomeomorph` to the unit sphere. -/
@[simp]
theorem coe_sphereHomeomorphOfFinrankEq_apply (hEF : Module.finrank ℝ E = Module.finrank ℝ F)
    (x : sphere (0 : E) 1) :
    (sphereHomeomorphOfFinrankEq hEF x : F) =
      (ContinuousLinearEquiv.ofFinrankEq hEF).unitBallHomeomorph x := by
  unfold sphereHomeomorphOfFinrankEq
  rfl

end Sphere

end TauCeti

end
end

end _Consolidated_003

-- Source: TauCeti.Analysis.Normed.Module.Normalize
section _Consolidated_004

/-!
# Radial projection to the unit sphere

This file packages pointwise normalization of a continuous nowhere-zero map as a continuous map
to the unit sphere.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open Metric NormedSpace

namespace TauCeti

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Radial projection sends a continuous nowhere-zero map into a real normed space continuously
to its unit sphere. -/
noncomputable def normalizeToSphere {Y : Type*} [TopologicalSpace Y] (f : Y → E)
    (hf : Continuous f) (h0 : ∀ y, f y ≠ 0) : C(Y, sphere (0 : E) 1) where
  toFun y := ⟨normalize (f y), mem_sphere_zero_iff_norm.mpr (norm_normalize (h0 y))⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    simp only [NormedSpace.normalize]
    exact ((continuous_norm.comp hf).inv₀
      (fun y => norm_ne_zero_iff.mpr (h0 y))).smul hf

/-- The underlying vector of `normalizeToSphere f hf h0 y` is the normalization of `f y`. -/
@[simp]
theorem coe_normalizeToSphere_apply {Y : Type*} [TopologicalSpace Y] (f : Y → E)
    (hf : Continuous f) (h0 : ∀ y, f y ≠ 0) (y : Y) :
    ((normalizeToSphere f hf h0 y : sphere (0 : E) 1) : E) = normalize (f y) :=
  (rfl)

end TauCeti

end

end

end _Consolidated_004
