/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Kernel
public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Topology.Algebra.Module.Basic

/-!
# Functoriality of Hilbert realization

A kernel-preserving map between two index sets induces a unique complex
linear isometry of the corresponding Hilbert spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach

universe u v w z

open UniformSpace TopologicalSpace
open scoped ComplexOrder

namespace PositiveKernel

variable {X : Type u} {Y : Type v} (K : PositiveKernel X)

/-- The kernel vectors have dense complex span. -/
theorem dense_span : Dense (Submodule.span ℂ (range K.vector) : Set K.Space) := by
  intro p
  induction p using Completion.induction_on with
  | hp => exact isClosed_closure
  | ih a =>
    apply subset_closure
    obtain ⟨f, rfl⟩ := K.coords.symm.surjective a
    induction f using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb =>
      rw [map_add, Completion.coe_add]
      exact Submodule.add_mem _ ha hb
    | single x c =>
      rw [← Finsupp.smul_single_one, map_smul, Completion.coe_smul]
      exact Submodule.smul_mem _ _ (Submodule.subset_span (mem_range_self x : K.vector x ∈ _))

/-- A kernel on a countable set generates a separable Hilbert space. -/
instance [Countable X] : SeparableSpace K.Space := by
  apply isSeparable_univ_iff.mp
  exact ((countable_range K.vector).isSeparable.span (R := ℂ)).closure.mono fun x _ ↦ K.dense_span x

/-- Two continuous linear maps that agree on the kernel vectors are equal. -/
theorem ext_on_vectors {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {f g : K.Space →L[ℂ] E} (h : ∀ x, f (K.vector x) = g (K.vector x)) : f = g := by
  apply ContinuousLinearMap.ext
  intro p
  have hs : (Submodule.span ℂ (range K.vector) : Set K.Space) ⊆ {v | f v = g v} := by
    intro v hv
    change f v = g v
    induction hv using Submodule.span_induction with
    | mem v hv => obtain ⟨x, rfl⟩ := hv; exact h x
    | zero => simp
    | add a b _ _ ha hb => rw [map_add, map_add, ha, hb]
    | smul c x _ hx => rw [map_smul, map_smul, hx]
  exact closure_minimal hs (isClosed_eq f.continuous g.continuous) (K.dense_span p)

variable {K} {L : PositiveKernel Y}
  (f : X → Y) (hf : ∀ x y, L.gram (f x) (f y) = K.gram x y)

include hf in
theorem form_map (a b : X →₀ ℂ) :
    L.form (a.mapDomain f) (b.mapDomain f) = K.form a b := by
  unfold form
  rw [Finsupp.sum_mapDomain_index (by simp) (by intros; simp [add_mul, Finsupp.sum_add])]
  refine Finsupp.sum_congr fun i _ ↦ ?_
  rw [Finsupp.sum_mapDomain_index (by simp) (by intros; simp [mul_add])]
  simp only [hf]

/-- Move the indices in a formal combination. -/
def formalMap (K : PositiveKernel X) (L : PositiveKernel Y) (f : X → Y) :
    K.Formal →ₗ[ℂ] L.Formal :=
  L.coords.symm.toLinearMap ∘ₗ Finsupp.lmapDomain ℂ ℂ f ∘ₗ K.coords.toLinearMap

include hf in
theorem norm_formalMap (v : K.Formal) : ‖formalMap K L f v‖ = ‖v‖ := by
  rw [norm_eq_sqrt_re_inner (𝕜 := ℂ), norm_eq_sqrt_re_inner (𝕜 := ℂ)]
  exact congrArg Real.sqrt (congrArg Complex.re (form_map f hf (K.coords v) (K.coords v)))

/-- The map induced on the completed spaces. -/
def mapCLM (_h : ∀ x y, L.gram (f x) (f y) = K.gram x y) : K.Space →L[ℂ] L.Space :=
  ((formalMap K L f).mkContinuous 1 (fun v ↦ by rw [norm_formalMap f _h, one_mul])).completion

theorem mapCLM_coe (v : K.Formal) :
    mapCLM f hf (v : K.Space) = (formalMap K L f v : L.Space) := by
  rw [mapCLM, ContinuousLinearMap.completion_apply_coe]
  rfl

/-- The induced map preserves the Hilbert norm. -/
def map (hf : ∀ x y, L.gram (f x) (f y) = K.gram x y) : K.Space →ₗᵢ[ℂ] L.Space where
  toLinearMap := (mapCLM f hf).toLinearMap
  norm_map' v := by
    change ‖mapCLM f hf v‖ = ‖v‖
    induction v using Completion.induction_on with
    | hp => exact isClosed_eq (mapCLM f hf).continuous.norm continuous_norm
    | ih a => rw [mapCLM_coe, Completion.norm_coe, Completion.norm_coe, norm_formalMap f hf]

@[simp] theorem map_vector (x : X) : map f hf (K.vector x) = L.vector (f x) := by
  change mapCLM f hf (K.vector x) = _
  rw [vector, mapCLM_coe]
  simp [formalMap, vector]

end PositiveKernel

end TopologyByExample.Banach
