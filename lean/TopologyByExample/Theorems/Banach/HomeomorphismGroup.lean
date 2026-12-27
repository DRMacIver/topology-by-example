/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.ContinuousMap.Compact

/-!
# Homeomorphism groups of compact spaces

The compact-open topology gives a topological group on the homeomorphisms
of a compact Hausdorff space. The graph of inversion embeds this group as
a closed subspace of the square of the continuous mapping space, giving
Polishness for compact metrizable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

/-- The compact-open topology on homeomorphisms, inherited from the
space of continuous maps. -/
@[instance_reducible]
def homeomorphTopology (X : Type*) [TopologicalSpace X] : TopologicalSpace (X ≃ₜ X) :=
  TopologicalSpace.induced (fun h : X ≃ₜ X ↦ h.toContinuousMap) ContinuousMap.compactOpen

attribute [local instance] homeomorphTopology

variable {X : Type*} [TopologicalSpace X]

/-- Compact-open convergence of homeomorphisms is tested on the underlying maps. -/
theorem isEmbedding_toContinuousMap :
    IsEmbedding (fun h : X ≃ₜ X ↦ h.toContinuousMap) :=
  .induced fun _ _ he ↦ Homeomorph.ext (fun x ↦ DFunLike.congr_fun he x)

variable (X) [CompactSpace X] [T2Space X]

/-- Composition and inversion are continuous on the homeomorphism group of
a compact Hausdorff space. -/
theorem isTopologicalGroup_homeomorph : IsTopologicalGroup (X ≃ₜ X) := by
  let e := fun h : X ≃ₜ X ↦ h.toContinuousMap
  have he : IsEmbedding e := isEmbedding_toContinuousMap
  have hm : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1 * p.2) := by
    rw [he.continuous_iff]
    exact ContinuousMap.continuous_comp'.comp <|
      (he.continuous.comp continuous_snd).prodMk (he.continuous.comp continuous_fst)
  have hi : Continuous (fun h : X ≃ₜ X ↦ h⁻¹) := by
    rw [he.continuous_iff, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hU, rfl⟩
    have ha : (e ∘ fun h : X ≃ₜ X ↦ h⁻¹) ⁻¹' {f : C(X, X) | MapsTo f K U} =
        e ⁻¹' {f : C(X, X) | MapsTo f Uᶜ Kᶜ} := by
      ext h
      change MapsTo h.symm K U ↔ MapsTo h Uᶜ Kᶜ
      constructor
      · exact fun hsub x hx hk ↦ hx (h.symm_apply_apply x ▸ hsub hk)
      · intro hsub x hx
        exact of_not_not fun hu ↦ hsub hu (by rwa [h.apply_symm_apply])
    rw [ha]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hU.isClosed_compl.isCompact
      hK.isClosed.isOpen_compl).preimage he.continuous
  exact { continuous_mul := hm, continuous_inv := hi }

/-- The map recording a homeomorphism and its inverse is a closed embedding. -/
theorem isClosedEmbedding_homeomorph_pair :
    IsClosedEmbedding (fun h : X ≃ₜ X ↦ (h.toContinuousMap, h.symm.toContinuousMap)) := by
  let e := fun h : X ≃ₜ X ↦ h.toContinuousMap
  have he : IsEmbedding e := isEmbedding_toContinuousMap
  have := isTopologicalGroup_homeomorph X
  refine ⟨.of_comp (he.continuous.prodMk (he.continuous.comp continuous_inv))
    continuous_fst he, ?_⟩
  let I := ContinuousMap.id X
  have h : range (fun h : X ≃ₜ X ↦ (h.toContinuousMap, h.symm.toContinuousMap)) =
      {p : C(X, X) × C(X, X) | p.2.comp p.1 = I} ∩
      {p : C(X, X) × C(X, X) | p.1.comp p.2 = I} := by
    ext ⟨f, g⟩
    constructor
    · rintro ⟨h, heq⟩
      rw [← heq]
      exact ⟨ContinuousMap.ext h.symm_apply_apply, ContinuousMap.ext h.apply_symm_apply⟩
    · rintro ⟨h₁, h₂⟩
      exact ⟨⟨⟨f, g, DFunLike.congr_fun h₁, DFunLike.congr_fun h₂⟩, f.continuous, g.continuous⟩,
        rfl⟩
  rw [h]
  exact (isClosed_eq ContinuousMap.continuous_comp' continuous_const).inter
    (isClosed_eq (ContinuousMap.continuous_comp'.comp continuous_swap) continuous_const)

/-- The homeomorphism group of a compact metrizable space is Polish. -/
theorem polishSpace_homeomorph [MetrizableSpace X] : PolishSpace (X ≃ₜ X) := by
  let := metrizableSpaceMetric X
  have : PolishSpace C(X, X) := by infer_instance
  exact (isClosedEmbedding_homeomorph_pair X).polishSpace

end TopologyByExample.Banach
