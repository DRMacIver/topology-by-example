/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.CutPointCharacterisations
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.CountablePerfectClosure
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Homogeneity tests from components and cut points

Transitivity propagates a singleton component everywhere, just as
it propagates a cut point everywhere. The latter is impossible in
a compact Hausdorff space. In the perfect compact metric setting
the former gives the Cantor topology and a compatible group law.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample
 
open PolishSpaces

variable {X : Type*} [TopologicalSpace X]

variable {S : Set X}

/-- A nonempty perfect set contains two distinct points. -/
theorem nontrivial_of_nonempty_perfect_subset (hn : S.Nonempty) (hp : Perfect S) :
    Nontrivial S := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, ⟨-, hy⟩, h⟩ := preperfect_iff_nhds.mp hp.preperfect x hx univ Filter.univ_mem
  exact ⟨⟨⟨y, hy⟩, ⟨x, hx⟩, fun he ↦ h (congrArg Subtype.val he)⟩⟩

/-- A perfect set has no isolated point in its induced topology. -/
theorem not_hasIsolatedPoint_of_perfect_subset (hp : Perfect S) : ¬HasIsolatedPoint S := by
  rintro ⟨x, hx⟩
  exact not_isOpen_singleton_of_preperfect hp.preperfect x hx

/-- One singleton component in a homogeneous space forces total disconnectedness. -/
theorem totallyDisconnectedSpace_of_homogeneous_of_component [HomogeneousSpace X]
    {p : X} (hp : (connectedComponent p).Subsingleton) : TotallyDisconnectedSpace X := by
  apply totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr
  intro x
  obtain ⟨e, he⟩ := HomogeneousSpace.out x p
  have hs := e.continuous.image_connectedComponent_subset x
  rw [he] at hs
  exact Set.subsingleton_of_image e.injective _ (hp.anti hs)

/-- A compact Hausdorff space with a cut point cannot be homogeneous. -/
theorem not_homogeneousSpace_of_compact_of_cutPoint [CompactSpace X] [T2Space X]
    [Nontrivial X] (hh : HasCutPoint X) : ¬HomogeneousSpace X := by
  intro ho
  have := HasCutPoint.cutPointSpace (X := X)
  obtain ⟨a, _, _, ha, -⟩ :=
    Characterisations.exists_two_nonCutPoints_of_compact_connected_t2
      (X := X) (not_subsingleton_iff_nontrivial.mpr inferInstance)
  exact this.cut a ha

/-- A nonempty, perfect, compact, totally disconnected metric space
admits a compatible group structure. -/
theorem admitsTopologicalGroupStructure_of_totallyDisconnectedSpace [CompactSpace X]
    [T2Space X] [SecondCountableTopology X] [Nonempty X] [TotallyDisconnectedSpace X]
    (hn : ¬HasIsolatedPoint X) : AdmitsTopologicalGroupStructure X :=
  compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure
    hn

/-- In particular such a space is homogeneous. -/
theorem homogeneousSpace_of_totallyDisconnectedSpace [CompactSpace X]
    [T2Space X] [SecondCountableTopology X] [Nonempty X] [TotallyDisconnectedSpace X]
    (hn : ¬HasIsolatedPoint X) : HomogeneousSpace X := by
  have := admitsTopologicalGroupStructure_of_totallyDisconnectedSpace hn
  have := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous (X := X)
  exact PolishSpaces.bihomogeneous_homogeneous

/-- For perfect compact metric spaces with a cut point or a singleton
component, homogeneity is equivalent to total disconnectedness. -/
theorem homogeneousSpace_iff_of_cutPoint_or_component [CompactSpace X]
    [T2Space X] [SecondCountableTopology X] [Nontrivial X] (hn : ¬HasIsolatedPoint X)
    (h : HasCutPoint X ∨ ∃ x : X, (connectedComponent x).Subsingleton) :
    HomogeneousSpace X ↔ TotallyDisconnectedSpace X := by
  refine ⟨fun hh ↦ ?_, fun _ ↦ homogeneousSpace_of_totallyDisconnectedSpace hn⟩
  rcases h with hc | ⟨x, hx⟩
  · exact (not_homogeneousSpace_of_compact_of_cutPoint hc hh).elim
  exact totallyDisconnectedSpace_of_homogeneous_of_component hx

end TopologyByExample
