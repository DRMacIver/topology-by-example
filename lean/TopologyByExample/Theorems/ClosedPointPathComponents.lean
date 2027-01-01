/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointTests
public import TopologyByExample.Theorems.CantorCopiesProducts
public import TopologyByExample.Theorems.ArtinianHomotopy
public import TopologyByExample.Theorems.Connectedness
import all TopologyByExample.Theorems.CurveTestsPoints
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.TypeStar

/-!
# Path components with a common specialisation

Project a path to the closed points of the Kolmogorov quotient. Countable
separation gives continuity on the interval. A nonconstant projected path
would give a Cantor copy in the original space. Thus, in its absence, each
path component contracts to a common specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample.CountableClosedPointSeparation

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- Each path component has a focal point if the space contains no Cantor copy. -/
theorem component (h : CountableClosedPointSeparation X) (hc : CompactPointClosures X)
    (hn : ¬ContainsCantorSet X) (x : X) :
    ∃ p ∈ pathComponent x, ∀ y ∈ pathComponent x, y ⤳ p := by
  let Y := ↥(closedPoints (SeparationQuotient X))
  have pts := (CompactPointClosures.quotient_iff.mpr hc).points
  choose p hp hs using fun x : X ↦ pts (mk x)
  let r : X → Y := fun x ↦ ⟨p x, hp x⟩
  have : T2Space Y := by
    refine ⟨fun y z hyz ↦ ?_⟩
    obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := CurveTests.Separates.pair h y.property z.property
      (fun he ↦ hyz (Subtype.ext he))
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hu.preimage continuous_subtypeVal,
      hv.preimage continuous_subtypeVal, hy rfl, hz rfl, hd.preimage Subtype.val⟩
  have : TotallyPathDisconnectedSpace Y := ContainsCantorSet.totallyPathDisconnected fun hc' ↦
    hn ((hc'.embedding IsEmbedding.subtypeVal).embedding isEmbedding_mkSection)
  have spec (a : X) : a ⤳ mkSection (r a).val :=
    (mk_eq_mk.mp (mk_mkSection (mk a)).symm).specializes.trans ((hs a).map continuous_mkSection)
  refine ⟨mkSection (r x).val, ?_, ?_⟩
  · have hh : (ContinuousMap.const X x).Homotopic (ContinuousMap.const X (mkSection (r x).val)) :=
      SpecializationContractions.homotopic_of_specializes fun _ ↦ spec x
    exact mem_pathComponent_iff.mpr ⟨hh.some.evalAt x⟩
  intro y hy
  obtain ⟨q⟩ := mem_pathComponent_iff.mp hy
  have cont : Continuous (r ∘ q) :=
    (CurveTests.Separates.continuous h (continuous_mk.comp q.continuous)
      (fun z _ ↦ pts z) (r := p ∘ q) fun t ↦ ⟨hp _, hs _⟩).subtype_mk _
  have he : r x = r y := TotallyPathDisconnectedSpace.eq_of_joined _ _
    ⟨⟨⟨_, cont⟩, congrArg r q.source, congrArg r q.target⟩⟩
  rw [he]
  exact spec y

variable (h : CountableClosedPointSeparation X) (hc : CompactPointClosures X)
  (hn : ¬ContainsCantorSet X)

include h hc hn

/-- Contract a path component onto its common specialisation. -/
theorem contractible (x : X) : ContractibleSpace (pathComponent x) := by
  obtain ⟨p, hp, hs⟩ := h.component hc hn x
  exact SpecializationContractions.contractible_of_extremum (⟨p, hp⟩ : pathComponent x)
    (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (hs _ y.property))

private theorem weak (x : X) : LocalHomotopy.WeakContractible (pathComponent x) := by
  have := h.contractible hc hn x
  exact LocalHomotopy.weakContractible_of_contractible

/-- Every higher homotopy group is trivial. -/
theorem aspherical : AsphericalSpace X :=
  LocalHomotopy.aspherical_of_weak_components (h.weak hc hn)

/-- The fundamental groups are trivial, hence finite. -/
theorem finite : FiniteFundamentalGroupSpace X :=
  LocalHomotopy.finiteFundamentalGroup_of_weak_components (h.weak hc hn)

/-- The fundamental groups are trivial, hence torsion-free. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace X :=
  LocalHomotopy.torsionFreeFundamentalGroup_of_weak_components (h.weak hc hn)

/-- In a nonempty path connected space the common specialisation is a focal point. -/
theorem focal [PathPreconnectedSpace X] (hne : ¬IsEmpty X) : HasFocalPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨p, -, hp⟩ := h.component hc hn x
  exact ⟨p, fun y ↦ hp y (mem_pathComponent_iff.mpr (PathPreconnectedSpace.joined x y))⟩

end TopologyByExample.CountableClosedPointSeparation
