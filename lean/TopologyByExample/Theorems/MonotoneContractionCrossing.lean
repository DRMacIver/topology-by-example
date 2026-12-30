/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionLindelof
public import TopologyByExample.Theorems.Separation

/-!
# Singletons in locally ccc domains

The crossing argument for hereditary Lindelöfness works on the image of
any ccc neighbourhood, including when the injection is not an embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [MonotonicallyNormalSpace X]

/-- Every ccc subspace of a monotonically normal space is perfectly normal. -/
theorem perfectlyNormal_of_ccc (hc : HasCountableChainCondition X) :
    PerfectlyNormalSpace X := by
  have := t4 X
  have := hereditarilyLindelof hc
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- A continuous injection from a locally ccc space into a monotonically
normal one makes all singletons in the domain Gδ sets. -/
theorem gdelta_of_injection [hy : LocallyCCCSpace Y] {e : Y → X} (he : Continuous e)
    (hi : Function.Injective e) (p : Y) : IsGδ ({p} : Set Y) := by
  obtain ⟨V, hv, hc⟩ := hy.out p
  let U := interior V
  have ho : IsOpen U := isOpen_interior
  have hu : p ∈ U := mem_interior_iff_mem_nhds.mpr hv
  have hc' : HasCountableChainCondition U := ccc_of_isOpenEmbedding
    (IsOpenEmbedding.inclusion interior_subset (ho.preimage continuous_subtypeVal)) hc
  let f := e ∘ (Subtype.val : U → Y)
  have hf : Continuous f := he.comp continuous_subtypeVal
  have := monotoneNormal_of_embedding (IsEmbedding.subtypeVal (p := (· ∈ range f)))
  have := perfectlyNormal_of_ccc
    (ccc_of_continuous_surjective hf.rangeFactorization rangeFactorization_surjective hc')
  let z : U := ⟨p, hu⟩
  have hg : IsGδ ({z} : Set U) := by
    have hin : Function.Injective (rangeFactorization f) :=
      rangeFactorization_injective.mpr (hi.comp Subtype.val_injective)
    have h := (isClosed_singleton (x := rangeFactorization f z)).isGδ.preimage
      hf.rangeFactorization
    rwa [← image_singleton, hin.preimage_image] at h
  obtain ⟨W, hw, heq⟩ := hg.eq_iInter_nat
  have h : ({p} : Set Y) = (Subtype.val : U → Y) '' {z} := by simp [z]
  rw [h, heq, Subtype.val_injective.injOn.image_iInter_eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ ho.isOpenMap_subtypeVal _ (hw n)

/-- In particular the local countable chain condition suffices on the
ambient space. -/
theorem gdelta [LocallyCCCSpace X] : ∀ p : X, IsGδ ({p} : Set X) :=
  gdelta_of_injection continuous_id Function.injective_id

end TopologyByExample.MonotoneContraction
