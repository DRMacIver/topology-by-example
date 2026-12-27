/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorOperator
import TopologyByExample.Theorems.BanachCK.TensorApproximation
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Analysis.Normed.Module.Normalize

/-!
# Dense range and scalar copies under vectorization

Finite sums of elementary functions are dense. Approximating their
coefficients separately shows that vectorization preserves dense range.
When the coefficient space is nontrivial, one fixed elementary copy of
the scalar functions and a retraction onto it recover the scalar operator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Insert the scalar functions along a fixed vector. -/
def elementaryCLM (v : E) : C₀(X, ℝ) →L[ℝ] C₀(X, E) :=
  LinearMap.mkContinuous
    { toFun := fun a ↦ elementary a v
      map_add' a b := ZeroAtInftyContinuousMap.ext fun x ↦ add_smul (a x) (b x) v
      map_smul' r a := ZeroAtInftyContinuousMap.ext fun x ↦ mul_smul r (a x) v }
    ‖v‖ fun a ↦ by
      change ‖elementary a v‖ ≤ _
      rw [norm_elementary, mul_comm]

/-- Evaluation as an elementary function. -/
@[simp] theorem elementaryCLM_apply (v : E) (a : C₀(X, ℝ)) :
    elementaryCLM v a = elementary a v := rfl

variable (E) [CompleteSpace E] {T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)}

/-- Dense range passes to arbitrary Banach coefficients. -/
theorem denseRange_vectorize (h : DenseRange T) : DenseRange (vectorize E T) := by
  let S := LinearMap.range (vectorize E T).toLinearMap
  have he (a : C₀(Y, ℝ)) (v : E) : elementary a v ∈ S.topologicalClosure := by
    have hs : range T ⊆ elementaryCLM v ⁻¹' (S.topologicalClosure : Set C₀(Y, E)) := by
      rintro _ ⟨b, rfl⟩
      exact S.le_topologicalClosure ⟨elementary b v, vectorize_elementary E T b v⟩
    exact closure_minimal hs (S.isClosed_topologicalClosure.preimage
      (elementaryCLM v).continuous) (h a)
  intro f
  change f ∈ S.topologicalClosure
  apply S.isClosed_topologicalClosure.closure_subset
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨t, c, hc⟩ := exists_elementary_approximation f hε
  exact ⟨_, S.topologicalClosure.sum_mem fun i _ ↦ he (c i) i.val, (dist_comm _ _).trans_lt hc⟩

variable [Nontrivial E]

omit [CompleteSpace E] in
/-- A unit vector and a norming functional exhibit the scalar field as a retract. -/
theorem exists_scalar_copy :
    ∃ v : E, ∃ u : E →L[ℝ] ℝ, ‖u‖ ≤ 1 ∧ ‖v‖ = 1 ∧ u v = 1 := by
  obtain ⟨x, hx⟩ := exists_ne (0 : E)
  let v := NormedSpace.normalize x
  have hv : ‖v‖ = 1 := NormedSpace.norm_normalize hx
  obtain ⟨u, hu, h⟩ := exists_dual_vector'' ℝ v
  exact ⟨v, u, hu, hv, (show u v = ‖v‖ from h).trans hv⟩

/-- For nontrivial coefficients, vectorization preserves and reflects dense range. -/
theorem denseRange_vectorize_iff : DenseRange (vectorize E T) ↔ DenseRange T := by
  refine ⟨fun h ↦ ?_, denseRange_vectorize E⟩
  obtain ⟨v, u, -, -, hv⟩ := exists_scalar_copy E
  have hq : Surjective (postcompose (X := Y) u) := fun a ↦
    ⟨elementary a v, by rw [postcompose_elementary, hv, one_smul]⟩
  have hd := hq.denseRange.comp h (postcompose u).continuous
  have hs : range (postcompose u ∘ vectorize E T) ⊆ range T := by
    rintro _ ⟨f, rfl⟩
    exact ⟨postcompose u f, (postcompose_vectorize T u f).symm⟩
  exact fun a ↦ closure_mono hs (hd a)

end TopologyByExample.BanachCK.C0
