/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Line
public import TopologyByExample.Spaces.WindowCone.Basic
public import TopologyByExample.Spaces.WindowCone.Separation
public import TopologyByExample.Spaces.WindowCone.Cover
public import TopologyByExample.Spaces.WindowCone.Cozero
public import TopologyByExample.Spaces.WindowCone.Dimension
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.UniformConeCovering

/-!
# A cone with open windows over an Aronszajn continuum

Retaining the interiors of the blocks at the top gives an uncountable
closed discrete set. The countable gaps property of the base allows
disjoint expansions even when a closed discrete set also has points
below the top.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Filter

namespace TopologyByExample.WindowCone.Concrete

instance : Nonempty (Space W) :=
  ⟨⟨UniformCone.apex, Or.inl (show (0 : ℝ) < 1 from zero_lt_one)⟩⟩

theorem firstCountable : FirstCountableTopology (Space W) := WindowCone.firstCountable

theorem hausdorff : T2Space (Space W) := WindowCone.hausdorff

theorem locallyCompact : LocallyCompactSpace (Space W) := WindowCone.locallyCompact windows

theorem locallyConnected : LocallyConnectedSpace (Space W) := by
  have : LocallyConnectedSpace Line := locallyConnectedSpace_of_orderTopology
  exact WindowCone.locallyConnected windows

theorem contractible : ContractibleSpace (Space W) := WindowCone.contractible

theorem cardinal : #(Space W) ≤ 𝔠 := by
  have : CompactSpace (UniformCone Line) := UniformCone.compactSpace
  have : FirstCountableTopology (UniformCone Line) :=
    UniformCone.firstCountableTopology_iff.mpr inferInstance
  exact (mk_subtype_le _).trans CompactHausdorff.arhangelskii_firstCountable_compact_t2

theorem weaklyLindelof : WeaklyLindelofSpace (Space W) := WindowCone.weaklyLindelof

theorem not_countableExtent :
    ¬ (∀ s : Set (Space W), ¬s.Countable → ∃ z, AccPt z (𝓟 s)) :=
  WindowCone.not_countableExtent windows

theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace (Space W) :=
  WindowCone.collectionwiseHausdorff windows line_gaps

theorem cozero : CozeroComplementedSpace (Space W) := WindowCone.cozero line_gaps W

theorem metacompact : MetacompactSpace (Space W) := WindowCone.metacompact windows

theorem countableDimensional : CountableDimensionalSpace (Space W) :=
  WindowCone.countableDimensional W

theorem finiteDimensional : FiniteDimensionalSpace (Space W) := by
  have : GeneralizedOrderedSpace Line :=
    generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  exact WindowCone.finiteDimensional windows.open_union

end TopologyByExample.WindowCone.Concrete
