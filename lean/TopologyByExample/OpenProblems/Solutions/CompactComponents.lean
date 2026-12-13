/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Theorems.CompactPerfectlyNormalSeparable

/-!
# Metrizability of locally connected perfectly normal compacta

Pass to the separation quotient, then take one of its finitely many clopen components.
This reduces the three existence questions to the connected Hausdorff case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CompactComponents

open FrontierMined

private theorem component {X : Type} [TopologicalSpace X] [CompactSpace X]
    [LocallyConnectedSpace X] (hn : ¬ SecondCountableTopology X) :
    ∃ x : X, ¬ SecondCountableTopology (connectedComponent x) := by
  by_contra! h
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun x : X ↦ connectedComponent x) (fun _ ↦ isOpen_connectedComponent)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_connectedComponent⟩)
  have : ∀ i : s, SecondCountableTopology (connectedComponent (i : X)) := fun i ↦ h i
  apply hn
  apply secondCountableTopology_of_countable_cover
    (U := fun i : s ↦ connectedComponent (i : X)) (fun _ ↦ isOpen_connectedComponent)
  apply eq_univ_of_forall
  intro x
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact mem_iUnion.mpr ⟨⟨y, hy⟩, hm⟩

/-- Taking one component suffices to recover the connected version of 5012. -/
theorem op5012_iff_1781 :
    ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 ↔
      Vol1ZfcCompactT6LocallyConnectedNonMetrizable := by
  constructor
  · rintro ⟨X, _, _, _, hn, _, _⟩
    obtain ⟨x, hx⟩ := component (X := X) (fun _ ↦ hn inferInstance)
    have := isCompact_iff_compactSpace.mp (isClosed_connectedComponent (x := x)).isCompact
    exact ⟨↥(connectedComponent x), inferInstance, inferInstance, inferInstance,
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent,
      isOpen_connectedComponent.locallyConnectedSpace, inferInstance, fun _ ↦ hx inferInstance⟩
  · rintro ⟨X, _, hc, _, -, hl, hp, hn⟩
    exact ⟨X, _, hc, hl, hn, hp, inferInstance⟩

/-- The separation quotient removes the missing separation hypothesis in 5226. -/
theorem op5226_iff_5012 :
    OtherPropertiesRowMUA4x098PerfectlyNormalAndLocallyConnectedAndNotSecondCHC85853 ↔
      ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 := by
  constructor
  · rintro ⟨X, _, _, _, _, hn⟩
    have hl : LocallyConnectedSpace (SeparationQuotient X) :=
      SeparationQuotient.isQuotientMap_mk.isCoinducing.locallyConnectedSpace
    refine ⟨SeparationQuotient X, inferInstance, inferInstance, hl, ?_, inferInstance,
      inferInstance⟩
    intro hm
    have : SecondCountableTopology (SeparationQuotient X) := inferInstance
    exact hn SeparationQuotient.isInducing_mk.secondCountableTopology
  · rintro ⟨X, _, hc, hl, hn, hp, _⟩
    exact ⟨X, _, hc, hl, hp, fun _ ↦ hn inferInstance⟩

/-- A normal binary Souslin tree gives a single connected witness for the three questions. -/
theorem op1781_of_tree (h : SuslinLine.ExistsBinarySouslinTree) :
    Vol1ZfcCompactT6LocallyConnectedNonMetrizable := by
  refine ⟨SuslinProductCone.Interval h, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, ?_⟩
  intro hm
  have : SecondCountableTopology (SuslinProductCone.Interval h) := inferInstance
  exact SuslinProductCone.interval_not_separable h inferInstance

end TopologyByExample.OpenProblems.Solutions.CompactComponents
