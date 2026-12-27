/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Topology.MetricSpace.IsometricSMul
public import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps

/-!
# A bi-invariant metric on a finite-dimensional orthogonal group

The linear norm-preserving operators form a compact set in operator norm. The
pointwise topology agrees with its metric topology by compactness. Multiplication
on either side preserves operator distance.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample.PathAmenability

noncomputable section

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- The orthogonal group presented by its values on vectors, with the pointwise topology. -/
abbrev Orthogonal (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] :=
  {T : E → E // (∀ x y, T (x + y) = T x + T y) ∧ (∀ (c : ℝ) x, T (c • x) = c • T x) ∧
    Bijective T ∧ ∀ x, ‖T x‖ = ‖x‖}

/-- Orthogonal operators as a subspace of the finite-dimensional operator space. -/
def operators (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] :
    Set (E →L[ℝ] E) := {T | ∀ x, ‖T x‖ = ‖x‖}

instance : CompactSpace (operators E) := by
  have hc : IsClosed (operators E) := by
    have he : operators E = ⋂ x : E, {T : E →L[ℝ] E | ‖T x‖ = ‖x‖} := by
      ext T
      simp [operators]
    rw [he]
    exact isClosed_iInter fun x ↦ isClosed_eq
      (continuous_id.clm_apply continuous_const).norm continuous_const
  apply isCompact_iff_compactSpace.mp
  refine (isCompact_closedBall (0 : E →L[ℝ] E) 1).of_isClosed_subset hc fun T hT ↦ ?_
  rw [Metric.mem_closedBall, dist_zero_right]
  exact T.opNorm_le_bound zero_le_one fun x ↦ by rw [hT x, one_mul]

/-- In finite dimension a norm-preserving linear operator is automatically invertible. -/
theorem operator_bijective (T : E →L[ℝ] E) (h : ∀ x, ‖T x‖ = ‖x‖) : Bijective T := by
  have hi := (AddMonoidHomClass.isometry_of_norm T h).injective
  exact ⟨hi, LinearMap.surjective_of_injective (f := T.toLinearMap) hi⟩

/-- Regard a pointwise linear isometry as an orthogonal operator. -/
def asOperator (p : Orthogonal E) : operators E :=
  let f : E →ₗ[ℝ] E := {
    toFun := p.val
    map_add' := p.property.1
    map_smul' := p.property.2.1 }
  ⟨f.toContinuousLinearMap, p.property.2.2.2⟩

/-- Forget the operator structure and retain the pointwise linear isometry. -/
def operatorEquiv : operators E ≃ Orthogonal E where
  toFun T := ⟨T.val, map_add T.val, map_smul T.val,
    operator_bijective T.val T.property, T.property⟩
  invFun := asOperator
  left_inv _ := Subtype.ext <| ContinuousLinearMap.ext fun _ ↦ rfl
  right_inv _ := rfl

/-- The operator norm and pointwise topologies agree on the orthogonal group. -/
def operatorHomeomorph : operators E ≃ₜ Orthogonal E :=
  Continuous.homeoOfEquivCompactToT2 (f := operatorEquiv)
    (Continuous.subtype_mk (continuous_pi fun _ ↦ continuous_subtypeVal.clm_apply
      continuous_const) _)

theorem operatorHomeomorph_apply (T : operators E) (x : E) :
    (operatorHomeomorph T).val x = T.val x := rfl

/-- A group equipped with a surjective isometric realization as the orthogonal group. -/
structure Model (K E : Type) [Group K] [MetricSpace K] [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] where
  /-- The operator representing an element. -/
  op : K → E →L[ℝ] E
  /-- Identity operator. -/
  one : ∀ x, op 1 x = x
  /-- Products act by composition. -/
  mul : ∀ a b x, op (a * b) x = op a (op b x)
  /-- Preservation of the norm. -/
  orth : ∀ a x, ‖op a x‖ = ‖x‖
  /-- Every orthogonal operator occurs. -/
  onto : ∀ T : E →L[ℝ] E, (∀ x, ‖T x‖ = ‖x‖) → ∃ a, op a = T
  /-- Pullback of the operator metric. -/
  iso : Isometry op

namespace Model

variable {K : Type} [Group K] [MetricSpace K] (P : Model K E)

omit [FiniteDimensional ℝ E] in
theorem dist_le {a b : K} {r : ℝ} (hr : 0 ≤ r) :
    dist a b ≤ r ↔ ∀ x, ‖P.op a x - P.op b x‖ ≤ r * ‖x‖ := by
  rw [← P.iso.dist_eq, dist_eq_norm]
  exact ContinuousLinearMap.opNorm_le_iff hr

include P

omit [FiniteDimensional ℝ E] in
theorem dist_left (a b c : K) : dist (a * b) (a * c) = dist b c := by
  have h (x : E) :
      ‖P.op (a * b) x - P.op (a * c) x‖ = ‖P.op b x - P.op c x‖ := by
    rw [P.mul, P.mul, ← map_sub, P.orth]
  apply le_antisymm
  · exact (P.dist_le dist_nonneg).mpr fun x ↦ (h x).trans_le
      ((P.dist_le dist_nonneg).mp le_rfl x)
  · exact (P.dist_le dist_nonneg).mpr fun x ↦ (h x).symm.trans_le
      ((P.dist_le dist_nonneg).mp le_rfl x)

omit [FiniteDimensional ℝ E] in
theorem dist_right (a b c : K) : dist (a * c) (b * c) = dist a b := by
  apply le_antisymm
  · refine (P.dist_le dist_nonneg).mpr fun x ↦ ?_
    rw [P.mul, P.mul, ← P.orth c x]
    exact (P.dist_le dist_nonneg).mp le_rfl _
  · refine (P.dist_le dist_nonneg).mpr fun x ↦ ?_
    have h := (P.dist_le (a := a * c) (b := b * c) dist_nonneg).mp le_rfl (P.op c⁻¹ x)
    rwa [P.mul, P.mul, ← P.mul c c⁻¹, mul_inv_cancel, P.one, P.orth] at h

end Model

end

end TopologyByExample.PathAmenability
