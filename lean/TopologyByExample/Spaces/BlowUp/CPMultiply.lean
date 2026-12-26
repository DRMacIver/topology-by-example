/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.CPPolynomial
public import TopologyByExample.Spaces.BlowUp.BlowProj

/-!
# Multiplying polynomials on complex projective spaces

Polynomial multiplication descends to a continuous operation from
the product of two complex projective spaces to the space whose
dimension is the sum of theirs. On either axis through the highest
monomial the operation is iterated hyperplane inclusion.

The descent through the product quotient adapts the projective-plane
argument written by Codex under the direction of Lucas Wiman.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BlowUp.CP

open Projectivization

variable {m n : ℕ}

/-- The coordinate hyperplane inclusion. -/
def hyperplane (m : ℕ) : C(CP m, CP (m + 1)) :=
  (mvInclUToX _).comp (hyperplaneEquiv m).invFun

theorem hyperplane_mk (v : E (m + 1)) (hv : v ≠ 0) :
    hyperplane m (mk ℂ v hv) = mk ℂ (vec 0 v) (vec_ne (Or.inr hv)) := by
  change mk ℂ (vec 0 (mk ℂ v hv).rep) _ = _
  obtain ⟨a, ha⟩ := exists_smul_eq_mk_rep ℂ v hv
  exact (mk_vec_eq_iff _ _).mpr ⟨a.val, mul_zero _, ha⟩

/-- Include a projective space by prepending n zero coordinates. -/
def pad (m : ℕ) : ∀ n, C(CP m, CP (m + n))
  | 0 => ContinuousMap.id _
  | n + 1 => (hyperplane (m + n)).comp (pad m n)

/-- Padding the vector corresponds to multiplication by a monomial. -/
theorem pad_mk (n : ℕ) (v : E (m + 1)) (hv : v ≠ 0) :
    pad m n (mk ℂ v hv) =
      mk ℂ (convolution v (last n)) (convolution_ne hv (last_ne n)) := by
  induction n with
  | zero =>
    change mk ℂ v hv = _
    congr 1
    exact (convolution_last_zero v).symm
  | succ n ih =>
    rw [pad, ContinuousMap.comp_apply, ih, hyperplane_mk]
    congr 1
    exact (convolution_last_succ v n).symm

/-- The projective point given by multiplication of representatives. -/
def productPoint (p : CP m × CP n) : CP (m + n) :=
  mk ℂ (convolution p.1.rep p.2.rep) (convolution_ne p.1.rep_ne_zero p.2.rep_ne_zero)

theorem productPoint_mk (v : E (m + 1)) (w : E (n + 1)) (hv : v ≠ 0) (hw : w ≠ 0) :
    productPoint (mk ℂ v hv, mk ℂ w hw) =
      mk ℂ (convolution v w) (convolution_ne hv hw) := by
  obtain ⟨a, ha⟩ := exists_smul_eq_mk_rep ℂ v hv
  obtain ⟨b, hb⟩ := exists_smul_eq_mk_rep ℂ w hw
  refine (mk_eq_mk_iff' ℂ _ _ _ _).mpr ⟨a.val * b.val, ?_⟩
  dsimp only
  rw [← ha, ← hb, Units.smul_def, Units.smul_def, convolution_smul]

/-- Multiplication of polynomial representatives on projective spaces. -/
def multiply (m n : ℕ) : C(CP m × CP n, CP (m + n)) := by
  refine ⟨productPoint, ?_⟩
  have hq (k : ℕ) := isOpenQuotientMap_mk' (K := ℂ) (V := E (k + 1))
  rw [((hq m).prodMap (hq n)).isQuotientMap.continuous_iff]
  let V (k : ℕ) := {v : E (k + 1) // v ≠ 0}
  have h : Continuous (fun s : V m × V n ↦ convolution s.1.val s.2.val) :=
    continuous_convolution.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))
  convert continuous_mk (K := ℂ) h (fun s ↦ convolution_ne s.1.property s.2.property) using 1
  funext s
  exact productPoint_mk _ _ s.1.property s.2.property

theorem multiply_mk (v : E (m + 1)) (w : E (n + 1)) (hv : v ≠ 0) (hw : w ≠ 0) :
    multiply m n (mk ℂ v hv, mk ℂ w hw) =
      mk ℂ (convolution v w) (convolution_ne hv hw) :=
  productPoint_mk v w hv hw

/-- The point represented by the highest monomial. -/
def pole (n : ℕ) : CP n := mk ℂ (last n) (last_ne n)

theorem multiply_pole (n : ℕ) (x : CP m) : multiply m n (x, pole n) = pad m n x := by
  induction x using Projectivization.ind with
  | h v hv => rw [pole, multiply_mk, pad_mk]

theorem pole_multiply (x : CP m) : multiply m m (pole m, x) = pad m m x := by
  rw [← multiply_pole]
  change productPoint (pole m, x) = productPoint (x, pole m)
  unfold productPoint
  congr 1
  funext i
  exact congrArg (fun p : Polynomial ℂ ↦ p.coeff i) (mul_comm _ _)

end TopologyByExample.BlowUp.CP
