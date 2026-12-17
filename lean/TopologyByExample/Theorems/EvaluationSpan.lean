/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.LeafBundle019
public import TopologyByExample.Theorems.LeafBundle020
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Analysis.Real.Cardinality

/-!
# The linear span of the evaluation map

The span is a countable union of images of finite products. Compact functionally
Hausdorff spaces embed as closed subspaces of their spans.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The subspace of the product of real lines consisting of finite linear combinations
of evaluations at points. -/
abbrev EvaluationSpan (X : Type*) [TopologicalSpace X] :=
  ↥(Submodule.span ℝ (range (realEvaluation (X := X))))

namespace EvaluationSpan
variable {X : Type*} [TopologicalSpace X]

/-- Evaluation, with target restricted to the span. -/
def point (x : X) : EvaluationSpan X :=
  ⟨realEvaluation x,Submodule.subset_span (mem_range_self _)⟩

theorem continuous_point : Continuous (point (X := X)) :=
  continuous_realEvaluation.subtype_mk _

theorem embedding [CompactSpace X] [FunctionallyHausdorffSpace X] :
    IsClosedEmbedding (point (X := X)) := by
  apply continuous_point.isClosedEmbedding
  intro x y he
  by_contra hne
  obtain ⟨f,hf⟩ := functionallyHausdorffSpace_iff_real.mp inferInstance x y hne
  exact hf (congrArg (fun z : EvaluationSpan X ↦ z.val f) he)

theorem tight_seed [CompactSpace X] [FunctionallyHausdorffSpace X]
    [CountablyTightSpace (EvaluationSpan X)] : CountablyTightSpace X :=
  SatV3.countablyTightSpace_of_isEmbedding embedding.isEmbedding

/-- Parametrisation by a list of coefficients and points. -/
def combine (n : ℕ) (v : Fin n → ℝ × X) : EvaluationSpan X :=
  ∑ i, (v i).1 • point (v i).2

theorem continuous_combine (n : ℕ) : Continuous (combine (X := X) n) := by
  apply continuous_finsetSum
  intro i _
  have hc : Continuous (fun v : Fin n → ℝ × X ↦ v i) := continuous_apply i
  exact hc.fst.smul (continuous_point.comp hc.snd)

theorem covered (z : EvaluationSpan X) : ∃ n, ∃ v : Fin n → ℝ × X, combine n v = z := by
  have h := z.property
  change z.val ∈ (Submodule.span ℝ (range (realEvaluation (X := X))) : Set (C(X,ℝ) → ℝ)) at h
  rw [Submodule.span_eq_iUnion_nat] at h
  obtain ⟨n,h⟩ := mem_iUnion.mp h
  obtain ⟨f,hf,he⟩ := h
  choose g hg using (show ∀ i, ∃ x, realEvaluation x = (f i).2 from hf)
  refine ⟨n,fun i ↦ ((f i).1,g i),Subtype.ext ?_⟩
  simpa [combine,Submodule.coe_sum,point,hg] using he

theorem univ_eq : (univ : Set (EvaluationSpan X)) = ⋃ n : ℕ, range (combine n) := by
  symm
  exact eq_univ_of_forall fun z ↦ mem_iUnion.mpr (covered z)

theorem separable [SeparableSpace X] : SeparableSpace (EvaluationSpan X) := by
  rw [← isSeparable_univ_iff,univ_eq]
  exact isSeparable_iUnion.mpr fun n ↦ isSeparable_range (continuous_combine n)

theorem sigmaCompact [SigmaCompactSpace X] : SigmaCompactSpace (EvaluationSpan X) := by
  rw [← isSigmaCompact_univ_iff,univ_eq]
  exact isSigmaCompact_iUnion _ fun n ↦ isSigmaCompact_range (continuous_combine n)

theorem locallyPathConnected : LocallyPathConnectedSpace (EvaluationSpan X) := inferInstance

theorem connected : PreconnectedSpace (EvaluationSpan X) := by
  constructor
  apply isPreconnected_of_forall 0
  intro z _
  let f : ℝ → EvaluationSpan X := fun t ↦ t • z
  exact ⟨range f,subset_univ _,⟨0,zero_smul ℝ z⟩,⟨1,one_smul ℝ z⟩,
    isPreconnected_range (show Continuous f by unfold f; fun_prop)⟩

open Cardinal in
theorem card_le (h : #X ≤ 𝔠) : #(EvaluationSpan X) ≤ 𝔠 := by
  let F : (Σ n : ℕ, Fin n → ℝ × X) → EvaluationSpan X := fun v ↦ combine v.1 v.2
  have hs : Function.Surjective F := by
    intro z
    obtain ⟨n,v,hv⟩ := covered z
    exact ⟨⟨n,v⟩,hv⟩
  have hp : #(ℝ × X) ≤ 𝔠 := by
    simpa [mk_prod,mk_real] using
      (mul_le_mul' le_rfl h).trans_eq continuum_mul_self
  have hn (n : ℕ) : #(Fin n → ℝ × X) ≤ 𝔠 := by
    rw [mk_arrow]
    simp
    simpa using (power_le_power_right hp).trans (power_nat_le (n := n) aleph0_le_continuum)
  calc #(EvaluationSpan X) ≤ #(Σ n : ℕ, Fin n → ℝ × X) := mk_le_of_surjective hs
    _ = Cardinal.sum (fun n : ℕ ↦ #(Fin n → ℝ × X)) := mk_sigma _
    _ ≤ Cardinal.sum (fun _ : ℕ ↦ 𝔠) := Cardinal.sum_le_sum _ _ hn
    _ = ℵ₀ * 𝔠 := by simp [Cardinal.sum_const]
    _ = 𝔠 := mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero

end EvaluationSpan
end TopologyByExample
