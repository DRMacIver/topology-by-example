/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.OrbitTriangles
public import TopologyByExample.Theorems.ComplexDynamics.RotatingBranch
import TopologyByExample.Theorems.ComplexDynamics.EscapeTail

/-!
# Retracts of the escaping pairs with a circle factor

Prescribe the direction of a long chord as well as the sum of its endpoints.
The first endpoint then supplies the moving centre for the inverse branch. All
earlier and all later sums miss the unit disc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function

namespace TopologyByExample

open EscapeParabola

namespace EscapeChord

/-- A large length depending only on the desired sum. -/
def length (p : ℂ) : ℝ := 2 * (radius p + 8) + ‖p‖

/-- The chosen length is positive. -/
theorem length_pos (p : ℂ) : 0 < length p := by
  unfold length
  have := radius_pos p
  positivity

/-- The first endpoint when the sum and direction are prescribed. -/
def start (t : TwoPunctures.Space × Circle) : ℂ := (t.1.val - length t.1.val • (t.2 : ℂ)) / 2

/-- The parameter determined by the desired chord. -/
def parameterAt (t : TwoPunctures.Space × Circle) : ℂ := parameter t.1.val (start t)

/-- The starting point varies continuously even as the direction goes all the way round. -/
theorem continuous_start : Continuous start := by
  have h : Continuous (fun t : TwoPunctures.Space × Circle ↦ radius t.1.val) :=
    continuous_radius.comp continuous_fst
  unfold start length
  fun_prop

/-- The parameter varies continuously. -/
theorem continuous_parameterAt : Continuous parameterAt := by
  unfold parameterAt parameter
  have := continuous_start
  fun_prop

variable (t : TwoPunctures.Space × Circle)

/-- The first endpoint lies beyond the escape radius with room for inverse steps. -/
theorem large : radius t.1.val + 8 ≤ ‖start t‖ := by
  let v := length t.1.val • (t.2 : ℂ)
  have he : t.1.val - 2 * start t = v := by unfold start v; ring
  have h := norm_sub_le t.1.val (2 * start t)
  rw [he, norm_mul, Complex.norm_ofNat] at h
  unfold v at h
  rw [norm_smul, t.2.norm_coe, mul_one, Real.norm_eq_abs, abs_of_pos (length_pos _)] at h
  unfold length at h
  linarith

/-- The first endpoint escapes. -/
theorem radius_le : radius t.1.val ≤ ‖start t‖ := by linarith [large t]

/-- The first endpoint is a good centre for the moving inverse branch. -/
theorem domain : QuadraticBranchDomain (start t) (parameterAt t) := by
  have he : quadraticMap (parameterAt t) (start t) = t.1.val - start t :=
    eq_sub_of_add_eq' (sum_eq t.1.val (start t))
  refine ⟨by linarith [large t, radius_pos t.1.val], ?_⟩
  rw [he]
  exact (norm_sub_le _ _).trans (by linarith [lt_radius t.1.val, radius_le t])

/-- The prescribed circle coordinate is realised with a positive scale factor. -/
theorem displacement :
    quadraticMap (parameterAt t) (start t) - start t = length t.1.val • (t.2 : ℂ) := by
  change (start t) ^ 2 + (t.1.val - (start t) ^ 2 - start t) - start t = _
  unfold start
  ring

end EscapeChord

open EscapeChord

/-- Realise the two coordinates at time `n` by taking `n` inverse steps
in the direction of the first endpoint of the chord. -/
def escapeTriangleSection (n : ℕ) :
    C(TwoPunctures.Space × Circle, ↥(quadraticFilledJuliaGraphᶜ)) where
  toFun t :=
    ⟨(parameterAt t, (quadraticBranch (start t) (parameterAt t))^[n] (start t)), by
      intro h
      have hm := (iterate_mem_boundedOrbitSet_iff (f := quadraticMap (parameterAt t)) n).mpr
        (show (quadraticBranch (start t) (parameterAt t))^[n] (start t) ∈
          filledJuliaSet (parameterAt t) from h)
      rw [(domain t).cancel le_rfl, Nat.sub_self, iterate_zero_apply] at hm
      exact escapes t.1.property (radius_le t) hm⟩
  continuous_toFun := (continuous_parameterAt.prodMk
    (continuous_iterate_quadraticBranch continuous_start continuous_parameterAt
      domain n)).subtype_mk _

/-- Prescribed starting point at time `n`. -/
theorem escapeTerm_section (n : ℕ) (t : TwoPunctures.Space × Circle) :
    escapeTerm n (escapeTriangleSection n t) = start t :=
  (rightInverse_quadraticBranch (domain t).ne_zero (parameterAt t)).iterate n _

/-- The chord at the prescribed time is exactly the chosen one. -/
theorem escapeDifference_section (n : ℕ) (t : TwoPunctures.Space × Circle) :
    escapeDifference n (escapeTriangleSection n t) = length t.1.val • (t.2 : ℂ) := by
  unfold escapeDifference
  rw [ContinuousMap.sub_apply, escapeTerm_succ, escapeTerm_section]
  exact displacement t

/-- The ratio and direction map has a continuous section at every time. -/
theorem leftInverse_escapeTriangle (n : ℕ) :
    LeftInverse (escapeTriangle n) (escapeTriangleSection n) := by
  intro t
  apply Prod.ext
  · apply Subtype.ext
    change escapeTerm n (escapeTriangleSection n t) +
      escapeTerm (n + 1) (escapeTriangleSection n t) = t.1.val
    rw [escapeTerm_succ, escapeTerm_section]
    exact sum_eq _ _
  apply Circle.ext
  change NormedSpace.normalize (escapeDifference n (escapeTriangleSection n t)) = (t.2 : ℂ)
  rw [escapeDifference_section, NormedSpace.normalize_smul_of_pos (length_pos _),
    NormedSpace.normalize_eq_self_of_norm_eq_one t.2.norm_coe]

/-- The sum has norm greater than one at every other time. -/
theorem escapeTriangleSection_large {i n : ℕ} (h : i ≠ n) (t : TwoPunctures.Space × Circle) :
    1 < ‖(escapeSum i (escapeTriangleSection n t)).val‖ := by
  let c := parameterAt t
  let b := start t
  let z := (quadraticBranch b c)^[n] b
  change 1 < ‖(quadraticMap c)^[i] z + (quadraticMap c)^[i+1] z‖
  rcases h.lt_or_gt with h | h
  · unfold z
    rw [(domain t).cancel h.le, (domain t).cancel (show i + 1 ≤ n from h)]
    exact (domain t).one_lt_norm_sum _ _
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h.le
  rw [add_assoc, Nat.add_comm n j, Nat.add_comm n (j + 1), iterate_add_apply, iterate_add_apply,
    show (quadraticMap c)^[n] z = b from escapeTerm_section n t]
  exact later_sum_large t.1.property (radius_le t) (by omega : 0 < j)

end TopologyByExample
