/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.AffineRotations.Match

/-!
# Skew-adjoint operators from two matched compressions

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open ContinuousLinearMap
open scoped InnerProduct RealInnerProductSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H] {d : ℕ}


/-- A self-adjoint finite-rank contraction supported in the range of u. -/
structure Cut (u : Model d →ₗᵢ[ℝ] H) where
  /-- The contraction on the ambient Hilbert space. -/
  op : H →L[ℝ] H
  /-- The contraction is self-adjoint. -/
  sa : op.adjoint = op
  /-- The range of the contraction is contained in the coordinate subspace. -/
  range_le : op.range ≤ u.toLinearMap.range
  /-- The operator norm is at most one. -/
  norm_le : ‖op‖ ≤ 1

namespace Cut
variable {u : Model d →ₗᵢ[ℝ] H} (C : Cut u)
/-- The supported contraction applied to the coordinate embedding. -/
noncomputable abbrev lift : Model d →L[ℝ] H := C.op ∘L u.toContinuousLinearMap

lemma coisometry_on_range {x : H} (hx : x ∈ u.toLinearMap.range) :
    u (u.toContinuousLinearMap.adjoint x) = x := by
  obtain ⟨w, rfl⟩ := hx
  exact congrArg u (DFunLike.congr_fun u.adjoint_comp_self w)

lemma left_proj : (u.toContinuousLinearMap ∘L u.toContinuousLinearMap.adjoint) ∘L C.op = C.op := by
  ext x
  exact coisometry_on_range (C.range_le ⟨x,rfl⟩)

lemma right_proj : C.op ∘L (u.toContinuousLinearMap ∘L u.toContinuousLinearMap.adjoint) = C.op := by
  simpa [C.sa] using congrArg ContinuousLinearMap.adjoint C.left_proj

lemma lift_bound : ‖C.lift‖ ≤ 1 := by
  simpa using (opNorm_comp_le C.op u.toContinuousLinearMap).trans <|
    mul_le_mul C.norm_le u.norm_toContinuousLinearMap_le (norm_nonneg _) zero_le_one

lemma intertwine (A : H →L[ℝ] H) :
    ‖A ∘L C.lift - C.lift ∘L compress u A‖ ≤ ‖A * C.op - C.op * A‖ := by
  have h (x : H) : C.op (u (u.toContinuousLinearMap.adjoint x)) = C.op x :=
    DFunLike.congr_fun C.right_proj x
  have e : A ∘L C.lift - C.lift ∘L compress u A =
      (A * C.op - C.op * A) ∘L u.toContinuousLinearMap := by
    ext x
    change A (C.op (u x)) - C.op (u (u.toContinuousLinearMap.adjoint (A (u x)))) = _
    rw [h]; rfl
  rw [e]
  exact (opNorm_comp_le ..).trans (by
    simpa using mul_le_mul_of_nonneg_left u.norm_toContinuousLinearMap_le
      (norm_nonneg (A * C.op - C.op * A)))

lemma intertwine_adj (A : H →L[ℝ] H) :
    ‖C.lift.adjoint ∘L A - compress u A ∘L C.lift.adjoint‖ ≤
      ‖A.adjoint * C.op - C.op * A.adjoint‖ := by
  have e := C.intertwine A.adjoint
  have he := ContinuousLinearMap.adjoint.norm_map
    (A.adjoint ∘L C.lift - C.lift ∘L compress u A.adjoint)
  simpa only [map_sub, adjoint_comp, adjoint_adjoint, compress, comp_assoc] using he.le.trans e

lemma lift_kernel {x : H} (hx : x ∈ u.toLinearMap.rangeᗮ) : C.lift.adjoint x = 0 := by
  change x ∈ C.lift.adjoint.ker
  rw [← C.lift.orthogonal_range]
  exact Submodule.orthogonal_le (show C.lift.range ≤ u.toLinearMap.range from
    (LinearMap.range_comp_le_range ..).trans C.range_le) hx
end Cut

variable {u v : Model d →ₗᵢ[ℝ] H} (P : Cut u) (Q : Cut v)
/-- A finite-rank map transferring the supported contractions between their common coordinates. -/
noncomputable abbrev transport : H →L[ℝ] H := Q.lift ∘L P.lift.adjoint

lemma norm_transport : ‖transport P Q‖ ≤ 1 := by
  apply (opNorm_comp_le ..).trans
  rw [ContinuousLinearMap.adjoint.norm_map]
  simpa using mul_le_mul Q.lift_bound P.lift_bound (norm_nonneg _) zero_le_one

lemma transport_commutator (A : H →L[ℝ] H) :
    ‖A * transport P Q - transport P Q * A‖ ≤ ‖A * Q.op - Q.op * A‖ +
      ‖compress v A - compress u A‖ + ‖A.adjoint * P.op - P.op * A.adjoint‖ := by
  let Aq := compress v A
  let Ap := compress u A
  let Ql := Q.lift
  let Pr := P.lift.adjoint
  have hP : ‖Pr‖ ≤ 1 := by
    rw [show Pr = P.lift.adjoint by rfl, adjoint.norm_map]
    exact P.lift_bound
  have e : A * transport P Q - transport P Q * A =
      (A ∘L Ql - Ql ∘L Aq) ∘L Pr + (Ql ∘L (Aq-Ap)) ∘L Pr -
        Ql ∘L (Pr ∘L A - Ap ∘L Pr) := by
    ext x
    simp [Aq, Ap, Ql, Pr, transport, sub_apply]
  rw [e]
  have rightBound (B : Model d →L[ℝ] H) : ‖B ∘L Pr‖ ≤ ‖B‖ := (opNorm_comp_le ..).trans
    (by simpa using mul_le_mul_of_nonneg_left hP (norm_nonneg B))
  have leftBound (B : Model d →L[ℝ] Model d) :
      ‖Ql ∘L B‖ ≤ ‖B‖ := (opNorm_comp_le ..).trans
        (by simpa using mul_le_mul_of_nonneg_right Q.lift_bound (norm_nonneg B))
  exact (norm_sub_le ..).trans <| add_le_add
    ((norm_add_le ..).trans <| add_le_add ((rightBound _).trans (Q.intertwine A))
      ((rightBound _).trans (leftBound _)))
    ((opNorm_comp_le _ _).trans ((mul_le_mul_of_nonneg_right Q.lift_bound
      (norm_nonneg (Pr ∘L A - Ap ∘L Pr))).trans (by rw [one_mul]; exact P.intertwine_adj A)))


lemma transport_adjoint : (transport P Q).adjoint = transport Q P := by simp [transport]

/-- The difference of the two opposite transfers, giving a skew-adjoint operator. -/
noncomputable abbrev skewPair : H →L[ℝ] H := transport P Q - transport Q P

lemma skewPair_adjoint : (skewPair P Q).adjoint = -skewPair P Q := by
  rw [skewPair, map_sub, transport_adjoint,transport_adjoint]; abel

lemma skewPair_kernel {x : H} (hp : x ∈ u.toLinearMap.rangeᗮ) (hq : x ∈ v.toLinearMap.rangeᗮ) :
    skewPair P Q x = 0 := by
  change Q.lift (P.lift.adjoint x) - P.lift (Q.lift.adjoint x) = 0
  rw [P.lift_kernel hp,Q.lift_kernel hq,map_zero,map_zero,sub_zero]

lemma skewPair_lower {x : H} (hx : ‖x‖ = 1) (hfix : P.op x = x)
    (ho : x ∈ v.toLinearMap.rangeᗮ) :
    1 - ‖compress u P.op - compress v Q.op‖ ≤ ‖skewPair P Q‖ := by
  have hr : x ∈ u.toLinearMap.range := P.range_le ⟨x,hfix⟩
  obtain ⟨w,hw⟩ := hr
  change u w = x at hw
  have h1 : ‖w‖ = 1 := by simpa only [← hw, u.norm_map] using hx
  have h2 : (compress u P.op) w = w := by
    change u.toContinuousLinearMap.adjoint (P.op (u w)) = w
    rw [hw,hfix,← hw]; exact DFunLike.congr_fun u.adjoint_comp_self w
  have h3 : P.lift.adjoint x = w := by
    change (P.op ∘L u.toContinuousLinearMap).adjoint x = w
    rw [adjoint_comp]; change u.toContinuousLinearMap.adjoint (P.op.adjoint x) = _
    rw [P.sa,hfix,← hw]; exact DFunLike.congr_fun u.adjoint_comp_self w
  have h4 : skewPair P Q x = v ((compress v Q.op) w) := by
    change Q.op (v (P.lift.adjoint x)) - P.op (u (Q.lift.adjoint x)) = _
    rw [h3,Q.lift_kernel ho,map_zero,map_zero,sub_zero]
    exact (Cut.coisometry_on_range (Q.range_le ⟨v w,rfl⟩)).symm
  have h := (compress u P.op - compress v Q.op).le_opNorm w
  rw [sub_apply,h2,h1,mul_one] at h
  have hb := (skewPair P Q).le_opNorm x
  rw [h4,v.norm_map,hx,mul_one] at hb
  linarith [norm_sub_norm_le w ((compress v Q.op) w)]


lemma skewPair_norm_le : ‖skewPair P Q‖ ≤ 2 := by
  exact (norm_sub_le ..).trans (by linarith [norm_transport P Q,norm_transport Q P])

lemma skewPair_commutator (A : H →L[ℝ] H) (δ : ℝ)
    (hp : ‖A * P.op - P.op * A‖ ≤ δ) (hq : ‖A * Q.op - Q.op * A‖ ≤ δ)
    (hpa : ‖A.adjoint * P.op - P.op * A.adjoint‖ ≤ δ)
    (hqa : ‖A.adjoint * Q.op - Q.op * A.adjoint‖ ≤ δ)
    (hm : ‖compress u A - compress v A‖ ≤ δ) :
    ‖A * skewPair P Q - skewPair P Q * A‖ ≤ 6 * δ := by
  have e : A * skewPair P Q - skewPair P Q * A =
      (A * transport P Q - transport P Q * A) - (A * transport Q P - transport Q P * A) := by
    unfold skewPair; noncomm_ring
  rw [e]
  have ht := transport_commutator P Q A
  rw [norm_sub_rev (compress v A)] at ht
  exact (norm_sub_le ..).trans (by linarith [ht, transport_commutator Q P A])

end TopologyByExample.OpenProblems.Solutions.AffineRotations
