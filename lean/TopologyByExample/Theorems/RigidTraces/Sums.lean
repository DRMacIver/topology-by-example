/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.LocalAtTarget

/-!
# Disjoint sums of nodec spaces and local π-bases

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

variable {I : Type*} {X : I → Type*} [∀ i, TopologicalSpace (X i)]

/-- Each subspace of a sum is naturally a sum of subspaces. -/
def split_sum (A : Set (Σ i, X i)) : (Σ i, ↥(Sigma.mk i ⁻¹' A)) ≃ₜ A := by
  let e : (Σ i, ↥(Sigma.mk i ⁻¹' A)) ≃ A :=
    ⟨fun y ↦ ⟨⟨y.1, y.2.val⟩, y.2.property⟩,
      fun y ↦ ⟨y.val.1, y.val.2, y.property⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have h (i : I) : IsOpenEmbedding (fun a ↦ e ⟨i, a⟩) :=
    A.restrictPreimage_isOpenEmbedding .sigmaMk
  have he := IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_sigma_iff.mpr fun i ↦ (h i).continuous) e.injective
    (isOpenMap_sigma.mpr fun i ↦ (h i).isOpenMap)
  exact e.toHomeomorphOfIsInducing he.isInducing

theorem sum_hereditary (h : ∀ i, HereditarilyParacompactSpace (X i)) :
    HereditarilyParacompactSpace (Σ i, X i) := by
  constructor
  intro A
  have (i : I) : ParacompactSpace ↥(Sigma.mk i ⁻¹' A) := (h i).out _
  exact (split_sum A).paracompactSpace_iff.mp inferInstance

theorem sum_extremal (h : ∀ i, ExtremallyDisconnected (X i)) :
    ExtremallyDisconnected (Σ i, X i) := by
  constructor
  intro U ho
  refine isOpen_sigma_iff.mpr fun i ↦ ?_
  rw [isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk]
  exact (h i).open_closure _ (ho.preimage continuous_sigmaMk)

theorem sum_nodec (h : ∀ i, NodecSpace (X i)) : NodecSpace (Σ i, X i) := by
  refine fun A hn ↦ isClosed_sigma_iff.mpr fun i ↦ h i _ ?_
  unfold IsNowhereDense
  rw [← isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk,
    ← isOpenMap_sigmaMk.preimage_interior_eq_interior_preimage continuous_sigmaMk, hn,
    preimage_empty]

theorem sum_pi (h : ∀ i, CountablePiCharacter (X i)) :
    CountablePiCharacter (Σ i, X i) := by
  constructor
  rintro ⟨i, x⟩
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := (h i).out x
  refine ⟨_, ⟨?_, ?_⟩, hc.image (image (Sigma.mk i))⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨isOpenMap_sigmaMk V (hb _ hv).1, (hb _ hv).2.image _⟩
  intro U ho hx
  obtain ⟨V, hv, hs⟩ := hr _ (ho.preimage continuous_sigmaMk) hx
  exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩

theorem sum_crowded (h : ∀ i, ¬ HasIsolatedPoint (X i)) :
    ¬ HasIsolatedPoint (Σ i, X i) := by
  rintro ⟨⟨i, x⟩, ho⟩
  refine h i ⟨x, ?_⟩
  have he : Sigma.mk i ⁻¹' ({⟨i, x⟩} : Set (Σ i, X i)) = {x} :=
    Set.ext fun _ ↦ sigma_mk_injective.eq_iff
  rw [← he]
  exact ho.preimage continuous_sigmaMk

end TopologyByExample.RigidTraces
