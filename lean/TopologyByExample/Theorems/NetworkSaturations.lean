/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SingletonSaturations

/-!
# Singleton saturations in almost P-spaces with local countable networks

For each network member not contained in the saturation of a point x,
one open neighbourhood of x witnesses that failure. The interior of
the intersection of these neighbourhoods then lies in the saturation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AlmostPSpace

variable {X : Type*} [TopologicalSpace X] [h : LocallyCountableNetwork X]

/-- A countable network near each point suffices to force each
singleton saturation to have nonempty interior. -/
theorem interior_saturation_of_localNetwork (ha : AlmostPSpace X) (x : X) :
    (interior (saturation ({x} : Set X))).Nonempty := by
  obtain ⟨S, hs, hS⟩ := h.out x
  obtain ⟨N, hn, hr⟩ := hS.out
  let B := {A ∈ N | ¬ Subtype.val '' A ⊆ saturation ({x} : Set X)}
  have hc : B.Countable := hn.mono fun _ hy ↦ hy.1
  let : Countable B := hc.to_subtype
  have aux (A : B) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ¬ Subtype.val '' A.val ⊆ U := by
    by_contra! hk
    exact A.property.2 fun _ hy U hu ↦ hk U hu.1 (singleton_subset_iff.mp hu.2) hy
  choose U ho hx hm using aux
  let G := interior S ∩ ⋂ A, U A
  have hg : IsGδ G := isOpen_interior.isGδ.inter (IsGδ.iInter_of_isOpen ho)
  have hi : (interior G).Nonempty :=
    ha G hg ⟨x, mem_interior_iff_mem_nhds.mpr hs, mem_iInter.mpr hx⟩
  refine hi.mono (interior_maximal ?_ isOpen_interior)
  intro y hy
  have hyS : y ∈ S := interior_subset (interior_subset hy).1
  obtain ⟨A, hA, hyA, hu⟩ := hr ⟨y, hyS⟩ _ (isOpen_interior.preimage continuous_subtypeVal) hy
  suffices hh : Subtype.val '' A ⊆ saturation ({x} : Set X) from
    hh (mem_image_of_mem Subtype.val hyA)
  by_contra hns
  let a : B := ⟨A, hA, hns⟩
  exact hm a (image_subset_iff.mpr fun _ hz ↦ mem_iInter.mp (interior_subset (hu hz)).2 a)

omit [LocallyCountableNetwork X] in
/-- A single nonempty open subset of each singleton saturation
serves as a local π-base. -/
private theorem countablePiCharacter_of_saturations
    (hs : ∀ x : X, (interior (saturation ({x} : Set X))).Nonempty) :
    CountablePiCharacter X := by
  refine ⟨fun x ↦ ⟨{interior (saturation {x})}, ⟨?_, ?_⟩, countable_singleton _⟩⟩
  · rintro _ rfl
    exact ⟨isOpen_interior, hs x⟩
  exact fun U hu hx ↦ ⟨_, rfl, fun _ hy ↦
    interior_subset hy U ⟨hu, singleton_subset_iff.mpr hx⟩⟩

/-- Local countable networks suffice for countable π-character. -/
theorem countablePiCharacter_of_localNetwork (ha : AlmostPSpace X) :
    CountablePiCharacter X :=
  countablePiCharacter_of_saturations ha.interior_saturation_of_localNetwork

omit [LocallyCountableNetwork X] in
/-- A σ-locally finite π-base suffices in place of local countable networks. -/
theorem countablePiCharacter_of_piBase (ha : AlmostPSpace X)
    (hp : SigmaLocallyFinitePiBase X) : CountablePiCharacter X :=
  countablePiCharacter_of_saturations (hp.almostP_iff.mp ha)

end TopologyByExample.AlmostPSpace
