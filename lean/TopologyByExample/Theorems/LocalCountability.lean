/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Networks
import Mathlib.Tactic.TypeStar

/-!
# Countability and covering properties of neighbourhoods

A point needs just one neighbourhood with the given property. The open
neighbourhood formulation is equivalent when the property passes to open
subspaces. No separation assumptions enter the definitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The countable chain condition expressed on families of open sets. -/
abbrev HasCountableChainCondition (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

/-- A space in which every point has a neighbourhood satisfying `P`. -/
class HasNeighbourhoods {X : Type*} [TopologicalSpace X] (P : Set X → Prop) : Prop where
  /-- Choose a neighbourhood at each point. -/
  out : ∀ x : X, ∃ s ∈ 𝓝 x, P s

/-- Each point has a second countable neighbourhood. -/
abbrev LocallySecondCountableSpace (X : Type*) [TopologicalSpace X] : Prop :=
  HasNeighbourhoods fun S : Set X ↦ SecondCountableTopology S

/-- Each point has a neighbourhood with a countable k-network. -/
abbrev LocallyCountableKNetwork (X : Type*) [TopologicalSpace X] : Prop :=
  HasNeighbourhoods fun S : Set X ↦ CountableKNetwork S

/-- Each point has a neighbourhood with a countable network. -/
abbrev LocallyCountableNetwork (X : Type*) [TopologicalSpace X] : Prop :=
  HasNeighbourhoods fun S : Set X ↦ CountableNetwork S

/-- Each point has a separable neighbourhood. -/
abbrev LocallySeparableSpace (X : Type*) [TopologicalSpace X] : Prop :=
  HasNeighbourhoods fun S : Set X ↦ SeparableSpace S

/-- Each point has a neighbourhood satisfying the countable chain condition. -/
abbrev LocallyCCCSpace (X : Type*) [TopologicalSpace X] : Prop :=
  HasNeighbourhoods fun S : Set X ↦ HasCountableChainCondition S

/-- Each point has a Lindelöf neighbourhood. -/
abbrev LocallyLindelofSpace (X : Type*) [TopologicalSpace X] : Prop :=
  HasNeighbourhoods fun S : Set X ↦ IsLindelof S

/-- Each point has a σ-compact neighbourhood. -/
abbrev LocallySigmaCompactSpace (X : Type*) [TopologicalSpace X] : Prop :=
  HasNeighbourhoods fun S : Set X ↦ IsSigmaCompact S

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace HasNeighbourhoods

variable {P P' : Set X → Prop} {Q : Set Y → Prop}

/-- Use the entire space as a neighbourhood. -/
theorem of_univ (h : P univ) : HasNeighbourhoods P :=
  ⟨fun _ ↦ ⟨univ, Filter.univ_mem, h⟩⟩

/-- Weaken the condition on the chosen neighbourhoods. -/
theorem mono (h : HasNeighbourhoods P) (he : ∀ S, P S → P' S) : HasNeighbourhoods P' :=
  ⟨fun x ↦ by
    obtain ⟨S, hs, hp⟩ := h.out x
    exact ⟨S, hs, he S hp⟩⟩

/-- Take images along an open surjection. -/
theorem image {f : X → Y} (h : HasNeighbourhoods P) (ho : IsOpenMap f)
    (hs : Function.Surjective f) (he : ∀ S, P S → Q (f '' S)) : HasNeighbourhoods Q := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨S, hn, hp⟩ := h.out x
  exact ⟨_, ho.image_mem_nhds hn, he S hp⟩

/-- Pull back neighbourhoods by continuity. -/
theorem preimage {f : X → Y} (h : HasNeighbourhoods Q) (hf : Continuous f)
    (he : ∀ S, Q S → P (f ⁻¹' S)) : HasNeighbourhoods P := by
  constructor
  intro x
  obtain ⟨S, hn, hp⟩ := h.out (f x)
  exact ⟨_, hf.continuousAt.preimage_mem_nhds hn, he S hp⟩

/-- A homeomorphism of ambient spaces restricts to homeomorphisms of neighbourhoods. -/
theorem invariant (e : X ≃ₜ Y)
    (he : ∀ (S : Set X) (T : Set Y), S ≃ₜ T → (P S ↔ Q T)) :
    HasNeighbourhoods P ↔ HasNeighbourhoods Q :=
  ⟨fun h ↦ h.image e.isOpenMap e.surjective fun S ↦ (he _ _ (e.image S)).mp,
    fun h ↦ h.image e.symm.isOpenMap e.symm.surjective fun T ↦
      (he _ _ (e.symm.image T).symm).mpr⟩

/-- Products of neighbourhoods are neighbourhoods. -/
theorem prod {R : Set (X × Y) → Prop} (h : HasNeighbourhoods P) (k : HasNeighbourhoods Q)
    (he : ∀ S T, P S → Q T → R (S ×ˢ T)) : HasNeighbourhoods R := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨S, hs, hp⟩ := h.out x
  obtain ⟨T, ht, hq⟩ := k.out y
  exact ⟨_, prod_mem_nhds hs ht, he S T hp hq⟩

/-- In a sum the neighbourhood may be taken inside the relevant summand. -/
theorem sum {R : Set (X ⊕ Y) → Prop} (h : HasNeighbourhoods P) (k : HasNeighbourhoods Q)
    (hl : ∀ S, P S → R (Sum.inl '' S)) (hr : ∀ T, Q T → R (Sum.inr '' T)) :
    HasNeighbourhoods R := by
  constructor
  rintro (x | y)
  · obtain ⟨S, hs, hp⟩ := h.out x
    exact ⟨_, isOpenMap_inl.image_mem_nhds hs, hl S hp⟩
  obtain ⟨T, ht, hq⟩ := k.out y
  exact ⟨_, isOpenMap_inr.image_mem_nhds ht, hr T hq⟩

end HasNeighbourhoods

/-- A homeomorphism preserves the existence of a second countable neighbourhood
at each point. -/
theorem LocallySecondCountableSpace.invariant (e : X ≃ₜ Y) :
    LocallySecondCountableSpace X ↔ LocallySecondCountableSpace Y :=
  HasNeighbourhoods.invariant e fun _ _ ↦ Homeomorph.secondCountableTopology_iff

/-- A homeomorphism preserves the existence of a neighbourhood with a countable k-network
at each point. -/
theorem LocallyCountableKNetwork.invariant (e : X ≃ₜ Y) :
    LocallyCountableKNetwork X ↔ LocallyCountableKNetwork Y :=
  HasNeighbourhoods.invariant e fun _ _ ↦ CountableKNetwork.invariant

/-- A homeomorphism preserves the existence of a neighbourhood with a countable network
at each point. -/
theorem LocallyCountableNetwork.invariant (e : X ≃ₜ Y) :
    LocallyCountableNetwork X ↔ LocallyCountableNetwork Y :=
  HasNeighbourhoods.invariant e fun _ _ ↦ CountableNetwork.invariant

/-- A homeomorphism preserves the existence of a separable neighbourhood
at each point. -/
theorem LocallySeparableSpace.invariant (e : X ≃ₜ Y) :
    LocallySeparableSpace X ↔ LocallySeparableSpace Y :=
  HasNeighbourhoods.invariant e fun _ _ ↦ Homeomorph.separableSpace_iff

/-- A homeomorphism preserves the existence of a neighbourhood satisfying the
countable chain condition at each point. -/
theorem LocallyCCCSpace.invariant (e : X ≃ₜ Y) :
    LocallyCCCSpace X ↔ LocallyCCCSpace Y :=
  HasNeighbourhoods.invariant e fun _ _ ↦ Homeomorph.countableChainCondition_iff

/-- A homeomorphism preserves the existence of a Lindelöf neighbourhood
at each point. -/
theorem LocallyLindelofSpace.invariant (e : X ≃ₜ Y) :
    LocallyLindelofSpace X ↔ LocallyLindelofSpace Y :=
  HasNeighbourhoods.invariant e fun _ _ h ↦ isLindelof_iff_lindelofSpace.trans
    ((Homeomorph.lindelofSpace_iff h).trans isLindelof_iff_lindelofSpace.symm)

/-- A homeomorphism preserves the existence of a σ-compact neighbourhood
at each point. -/
theorem LocallySigmaCompactSpace.invariant (e : X ≃ₜ Y) :
    LocallySigmaCompactSpace X ↔ LocallySigmaCompactSpace Y :=
  HasNeighbourhoods.invariant e fun _ _ h ↦ isSigmaCompact_iff_sigmaCompactSpace.trans
    ((Homeomorph.sigmaCompactSpace_iff h).trans isSigmaCompact_iff_sigmaCompactSpace.symm)

end TopologyByExample
