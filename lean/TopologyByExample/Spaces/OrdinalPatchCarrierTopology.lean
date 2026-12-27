/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchCarrier
public import TopologyByExample.Operators.Sum
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Topology of a closed carrier and its discrete complement

The space splits into a countably compact ordinal subspace and a discrete
part. A Gδ diagonal makes the first part compact and hence countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System.Carrier

open Set Filter Topology TopologicalSpace

variable {P : System} {A : Set OmegaOne} (h : P.Carrier A)

/-- The decomposition into the two clopen pieces. -/
def sum (h : P.Carrier A) :
    ↥(P.point '' A) ⊕ ↥(P.point '' A)ᶜ ≃ₜ P.Space := by
  classical
  exact (Equiv.Set.sumCompl (P.point '' A)).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (h.clopen.isOpen.isOpenMap_subtypeVal.sumElim h.clopen.compl.isOpen.isOpenMap_subtypeVal)

include h

theorem countably_compact : CountablyCompactSpace A :=
  isCountablyCompact_iff_countablyCompactSpace.mp h.closed.isCountablyCompact

theorem countably_paracompact : CountablyParacompactSpace P.Space := by
  have := h.discrete_compl
  have := (Homeomorph.countablyCompactSpace_iff h.homeo).mp h.countably_compact
  exact (Homeomorph.countablyParacompactSpace_iff h.sum).mp
    (countablyParacompactSpace_sum_iff.mpr ⟨.of_countablyCompactSpace, inferInstance⟩)

theorem completely_normal : CompletelyNormalSpace P.Space := by
  have := h.discrete_compl
  have := (Homeomorph.completelyNormalSpace_iff h.homeo).mp inferInstance
  exact (Homeomorph.completelyNormalSpace_iff h.sum).mp
    (completelyNormalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩)

theorem metrizable (hc : A.Countable) : MetrizableSpace P.Space := by
  have := hc.to_subtype
  have := h.discrete_compl
  have := (Homeomorph.metrizableSpace_iff h.homeo).mp inferInstance
  exact (Homeomorph.metrizableSpace_iff h.sum).mp
    (metrizableSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩)

theorem compact_of_diagonal (hd : IsGδ (diagonal P.Space)) : CompactSpace A := by
  have := h.countably_compact
  let f := fun x : A ↦ P.point x
  have hf : Continuous f := continuousOn_iff_continuous_domRestrict.mp h.continuous
  have he : Prod.map f f ⁻¹' diagonal P.Space = diagonal A := by
    ext ⟨x, y⟩
    exact ⟨fun hxy ↦ Subtype.ext (P.point.injective hxy), fun hxy ↦ congrArg f hxy⟩
  exact SatG.compact_of_countablyCompact_gdelta_diagonal (he ▸ hd.preimage (hf.prodMap hf))

theorem diagonal_iff : IsGδ (diagonal P.Space) ↔ A.Countable := by
  refine ⟨fun hd ↦ ?_, fun hc ↦ ?_⟩
  · obtain ⟨a, ha⟩ := (isCompact_iff_compactSpace.mpr (h.compact_of_diagonal hd)).bddAbove
    exact (OmegaOne.countable_Iic a).mono fun y hy ↦ ha hy
  have := h.metrizable hc
  exact isClosed_diagonal.isGδ

theorem metrizable_iff : MetrizableSpace P.Space ↔ A.Countable :=
  ⟨fun _ ↦ h.diagonal_iff.mp isClosed_diagonal.isGδ, h.metrizable⟩

theorem discrete_iff : DiscreteTopology P.Space ↔ A.Finite := by
  constructor
  · intro hd
    have := (Homeomorph.discreteTopology_iff h.homeo).mpr inferInstance
    have := h.compact_of_diagonal isClosed_diagonal.isGδ
    exact finite_coe_iff.mp finite_of_compact_of_discrete
  intro hf
  have := hf.to_subtype
  have := h.discrete_compl
  have := (Homeomorph.discreteTopology_iff h.homeo).mp inferInstance
  exact (Homeomorph.discreteTopology_iff h.sum).mp
    (discreteTopology_sum_iff.mpr ⟨inferInstance, inferInstance⟩)

end TopologyByExample.OrdinalPatches.System.Carrier
