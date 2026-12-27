/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.FewOperators
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Finite powers in the scalar plus separable-range case

For a nonseparable normed space with scalar plus separable-range
operators, the scalar matrix of a bounded linear map between powers
is surjective if the map has dense range. It is injective if the map
is an embedding. Thus both embedding and quotient compare the number
of factors, in opposite directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace

namespace TopologyByExample.Banach.HasScalarPlusSeparableOperators

variable {𝕜 E I J : Type*} [RCLike 𝕜] [SeparableSpace 𝕜] [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] [Fintype I] [Fintype J]
  (h : HasScalarPlusSeparableOperators 𝕜 E) (hn : ¬SeparableSpace E)

/-- The scalar matrix taking inputs indexed by I to outputs indexed by J. -/
private noncomputable def matrix (c : I → J → 𝕜) : (I → 𝕜) →ₗ[𝕜] (J → 𝕜) where
  toFun x j := ∑ i, c i j * x i
  map_add' x y := by
    funext j
    simp [mul_add, Finset.sum_add_distrib]
  map_smul' r x := by
    funext j
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ ↦ mul_left_comm _ _ _

include h hn in
/-- A dense-range linear map cannot increase the number of factors. -/
theorem card_le_of_denseRange (T : (I → E) →L[𝕜] (J → E)) (ht : DenseRange T) :
    Fintype.card J ≤ Fintype.card I := by
  obtain ⟨c, S, hc, hs, he⟩ := h.exists_matrix T
  obtain ⟨u, z, hz, hu⟩ := exists_annihilator_of_not_separable hn S hc hs
  let p : (J → E) → (J → 𝕜) := fun y j ↦ u (y j)
  have hp : Continuous p := continuous_pi fun j ↦ u.continuous.comp (continuous_apply j)
  have hps : Surjective p := by
    intro y
    exact ⟨fun j ↦ y j • z, funext fun j ↦ by simp [p, hz]⟩
  have hd : DenseRange (p ∘ T) := hps.denseRange.comp ht hp
  have hsub : range (p ∘ T) ⊆ (LinearMap.range (matrix c) : Set (J → 𝕜)) := by
    rintro _ ⟨x, rfl⟩
    refine ⟨fun i ↦ u (x i), funext fun j ↦ ?_⟩
    have h' := hu _ (he x j)
    rw [map_sub, sub_eq_zero, map_sum] at h'
    exact (Finset.sum_congr rfl fun i _ ↦ (map_smul u (c i j) (x i)).symm).trans h'.symm
  have hm : Surjective (matrix c) := by
    have hm := closure_minimal hsub (LinearMap.range (matrix c)).isClosed_of_finiteDimensional
    rw [hd.closure_range] at hm
    exact fun y ↦ hm (mem_univ y)
  simpa only [Module.finrank_pi] using LinearMap.finrank_le_finrank_of_surjective hm

include h hn in
/-- A linear topological embedding cannot decrease the number of factors. -/
theorem card_le_of_isEmbedding (T : (I → E) →L[𝕜] (J → E)) (ht : IsEmbedding T) :
    Fintype.card I ≤ Fintype.card J := by
  obtain ⟨c, S, -, hs, he⟩ := h.exists_matrix T
  have hm : Injective (matrix c) := by
    refine (injective_iff_map_eq_zero _).mpr fun v hv ↦ ?_
    by_contra hne
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    let f : E → I → E := fun x i ↦ v i • x
    have hf : IsEmbedding f := by
      have hl : LeftInverse (fun y : I → E ↦ (v i)⁻¹ • y i) f :=
        fun x ↦ inv_smul_smul₀ hi x
      exact hl.isEmbedding (continuous_const.smul (continuous_apply i))
        (continuous_pi fun _ ↦ continuous_const.smul continuous_id)
    have hmem (x : E) (j : J) : T (f x) j ∈ S := by
      have hz : ∑ i, c i j * v i = 0 := congrFun hv j
      have h' := he (f x) j
      simpa only [f, smul_smul, ← Finset.sum_smul, hz, zero_smul, sub_zero] using h'
    let g : E → J → S := fun x j ↦ ⟨T (f x) j, hmem x j⟩
    let r : (J → S) → J → E := fun y j ↦ y j
    have hg : Continuous g := continuous_pi fun j ↦
      ((continuous_apply j).comp (T.continuous.comp hf.continuous)).subtype_mk _
    have hr : Continuous r := continuous_pi fun j ↦ continuous_subtypeVal.comp (continuous_apply j)
    have : SeparableSpace S := hs.separableSpace
    exact hn (IsEmbedding.of_comp hg hr (ht.comp hf)).separableSpace
  simpa only [Module.finrank_pi] using LinearMap.finrank_le_finrank_of_injective hm

include h hn in
/-- Any Banach isomorphism between finite powers preserves their number of factors. -/
theorem card_eq_of_equiv (e : (I → E) ≃L[𝕜] (J → E)) :
    Fintype.card I = Fintype.card J :=
  le_antisymm (h.card_le_of_isEmbedding hn e.toContinuousLinearMap e.toHomeomorph.isEmbedding)
    (h.card_le_of_denseRange hn e.toContinuousLinearMap e.surjective.denseRange)

end TopologyByExample.Banach.HasScalarPlusSeparableOperators
