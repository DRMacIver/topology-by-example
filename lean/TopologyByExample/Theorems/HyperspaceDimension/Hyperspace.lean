/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Rectangles
public import TopologyByExample.Theorems.HyperspaceDimension.Level
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic.TypeStar

/-!
# A closed set meeting every decomposition element

Map each piece of a continuous decomposition into the hyperspace by a light map.
A finite-dimensional bound on the hyperspace allows a simultaneous choice of
a closed transversal whose connected subsets have small images.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

/-- The Vietoris hyperspace of nonempty compact connected subsets. -/
abbrev Hyperspace (X : Type*) [TopologicalSpace X] :=
  {K : NonemptyCompacts X // IsConnected (K : Set X)}

namespace Level

variable {Y X : Type*} [TopologicalSpace X] [TopologicalSpace Y] {C D : Set Y}

/-- Images of the decomposition elements give a continuous hyperspace-valued map. -/
def images (L : Level C D) (f : C(Y, X)) : C(Y, Hyperspace X) :=
  ⟨fun y ↦ ⟨(L.q y).map f f.continuous, (L.connected y).image f f.continuous.continuousOn⟩,
    (f.continuous.nonemptyCompacts_map.comp L.q.continuous).subtype_mk _⟩

/-- A light map never collapses a decomposition element to a finite set. -/
theorem images_infinite [T2Space X] (L : Level C D) (f : C(Y, X))
    (ht : ∀ x, IsTotallyDisconnected (f ⁻¹' {x})) (y : Y) :
    ((L.images f y).val : Set X).Infinite := by
  let K := L.images f y
  intro h
  have : Finite (K.val : Set X) := h.to_subtype
  have htot : IsTotallyDisconnected (K.val : Set X) :=
    totallyDisconnectedSpace_subtype_iff.mp inferInstance
  have hs := htot _ Subset.rfl K.property.2
  exact L.large y (ht (f y) _ (fun z hz ↦
    hs (mem_image_of_mem f hz) (mem_image_of_mem f (L.through y))) (L.connected y).2)

/-- Select a closed set meeting the pieces, with each connected subset mapping
into a prescribed neighborhood. -/
theorem select [T2Space X] [RegularSpace X] [CompactSpace Y]
    (L : Level C D) {n : ℕ} (hd : CoveringDimLe (Hyperspace X) n)
    (f : C(Y, X)) (ht : ∀ x, IsTotallyDisconnected (f ⁻¹' {x}))
    (U : X → Set X) (hu : ∀ x, U x ∈ 𝓝 x) :
    ∃ Z : Set Y, IsClosed Z ∧ (∀ y, ∃ z ∈ L.q y, z ∈ Z) ∧
      ∀ A ⊆ Z, IsConnected A → ∃ x, f '' A ⊆ U x := by
  let g := L.images f
  let T := range g
  have hc : IsCompact T := isCompact_range g.continuous
  let : CompactSpace T := isCompact_iff_compactSpace.mp hc
  have hdim : CoveringDimLe T n :=
    PolishSpaces.coveringDimLe_of_isClosedEmbedding hc.isClosed.isClosedEmbedding_subtypeVal hd
  let K : T → Set X := fun t ↦ t.val.val
  have hi : ∀ t, (K t).Infinite := by
    rintro ⟨_, y, rfl⟩
    exact L.images_infinite f ht y
  have hk : ∀ U, IsOpen U → IsOpen {t | (K t ∩ U).Nonempty} :=
    fun _ h ↦ (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen h).preimage
      (continuous_subtypeVal.comp continuous_subtypeVal)
  obtain ⟨W, hw, hhit, hsmall⟩ := rectangles hdim K hi hk U hu
  let r : Y → T := fun y ↦ ⟨g y, mem_range_self _⟩
  let p := fun y ↦ (r y, f y)
  have hp : Continuous p := (g.continuous.subtype_mk _).prodMk f.continuous
  refine ⟨p ⁻¹' W, hw.preimage hp, ?_, ?_⟩
  · intro y
    obtain ⟨x, hx, hm⟩ := hhit (r y)
    obtain ⟨z, hz, rfl⟩ := (show x ∈ f '' (L.q y : Set Y) from hx)
    have he : r z = r y := Subtype.ext (Subtype.ext
      (congrArg (NonemptyCompacts.map f f.continuous) (L.constant y z hz)))
    exact ⟨z, hz, show (r z, f z) ∈ W by rw [he]; exact hm⟩
  · intro A ha hcon
    obtain ⟨x, hx⟩ := hsmall _ (image_subset_iff.mpr ha) (hcon.image p hp.continuousOn)
    exact ⟨x, by rw [image_image] at hx; exact hx⟩

end Level

end TopologyByExample.HyperspaceDimension
