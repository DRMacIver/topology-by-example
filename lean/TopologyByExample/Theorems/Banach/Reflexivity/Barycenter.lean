/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.WeakCluster
public import Mathlib.Topology.ContinuousMap.Compact
import TopologyByExample.Theorems.Banach.Reflexivity.Riesz
import TopologyByExample.Theorems.Banach.Reflexivity.Measurable
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# Barycenters of weakly continuous maps

For a weakly continuous function on a compact Hausdorff space with
norm-separable range, each real functional on C(K) integrates the
function to a vector in the target Banach space. The barycenter map
is continuous from the weak-star dual to the weak space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.Banach

variable {E K : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Relative weak compactness implies norm boundedness. -/
theorem isBounded_of_isCompact_weak_closure {s : Set E}
    (h : IsCompact (closure (toWeakSpace ℝ E '' s))) : Bornology.IsBounded s := by
  have hb := isBounded_of_forall_weak_cluster (isCompact_weak_closure_iff_forall_cluster.mp h)
  rwa [(toWeakSpace ℝ E).injective.preimage_image] at hb

variable [TopologicalSpace K] {f : K → E} (h : Continuous (toWeakSpace ℝ E ∘ f))

/-- Composition of a weakly continuous map with a continuous functional. -/
def weakScalar (φ : StrongDual ℝ E) : C(K, ℝ) :=
  ⟨φ ∘ f, (LinearMap.IsWeak.continuous_eval (WeakSpace.pairing ℝ E) φ).comp h⟩

variable [CompactSpace K] [T2Space K] [CompleteSpace E] (hs : IsSeparable (range f))

include hs in
/-- Existence of a vector representing the integral against a dual element. -/
theorem exists_barycenter (Λ : WeakDual ℝ C(K, ℝ)) :
    ∃ x : E, ∀ φ : StrongDual ℝ E, φ x = Λ (weakScalar h φ) := by
  let _ := borel K
  let : BorelSpace K := ⟨rfl⟩
  have hc : IsCompact (toWeakSpace ℝ E '' range f) := by
    rw [← range_comp]
    exact isCompact_range h
  obtain ⟨C, hb⟩ := isBounded_iff_forall_norm_le.mp
    (isBounded_of_isCompact_weak_closure (hc.isClosed.closure_eq.symm ▸ hc))
  have hi (μ : Measure K) [IsFiniteMeasure μ] : Integrable f μ :=
    (integrable_const C).mono' (stronglyMeasurable_of_continuous_weak h hs).aestronglyMeasurable
      (Eventually.of_forall fun x ↦ hb _ (mem_range_self x))
  obtain ⟨μ, ν, _, _, hμ, hν, he⟩ := exists_integral_sub_integral Λ.toStrongDual
  refine ⟨(∫ x, f x ∂μ) - ∫ x, f x ∂ν, fun φ ↦ ?_⟩
  rw [map_sub, ← φ.integral_comp_comm (hi μ), ← φ.integral_comp_comm (hi ν)]
  exact (he (weakScalar h φ)).symm

/-- The barycenter map for a weakly continuous map of norm-separable range. -/
def barycenter : WeakDual ℝ C(K, ℝ) →L[ℝ] WeakSpace ℝ E where
  toFun Λ := toWeakSpace ℝ E (exists_barycenter h hs Λ).choose
  map_add' Λ Ψ := by
    rw [← map_add]
    apply congrArg (toWeakSpace ℝ E)
    apply (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).mpr
    intro φ
    rw [map_add, (exists_barycenter h hs _).choose_spec φ,
      (exists_barycenter h hs Λ).choose_spec φ, (exists_barycenter h hs Ψ).choose_spec φ]
    rfl
  map_smul' a Λ := by
    rw [RingHom.id_apply, ← map_smul]
    apply congrArg (toWeakSpace ℝ E)
    apply (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).mpr
    intro φ
    rw [map_smul, (exists_barycenter h hs _).choose_spec φ,
      (exists_barycenter h hs Λ).choose_spec φ]
    rfl
  cont := WeakSpace.continuous_of_continuous_eval fun φ ↦ by
    simp only [WeakSpace.pairing_apply_toWeakSpace_apply,
      fun Λ ↦ (exists_barycenter h hs Λ).choose_spec φ]
    exact WeakDual.continuous_eval continuous_id _

theorem pairing_barycenter (Λ : WeakDual ℝ C(K, ℝ)) (φ : StrongDual ℝ E) :
    WeakSpace.pairing ℝ E (barycenter h hs Λ) φ = Λ (weakScalar h φ) :=
  (exists_barycenter h hs Λ).choose_spec φ

end TopologyByExample.Banach
