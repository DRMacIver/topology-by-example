/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ClosedDiscreteSubset
public import TopologyByExample.Wip.CollapseDispersion
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties

/-!
# A perfectly normal nonmetrizable dispersion-point space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample
namespace CollapsedErdosInfinity

/-- A suitable set exists by noncompactness and the Lindelöf property. -/
theorem exists_collapsedSet :
    ∃ A : Set CompleteErdosInfinity, CompleteErdosInfinity.point ∈ A ∧
      A.Countable ∧ A.Infinite ∧ IsClosed A ∧ IsDiscrete A := by
  apply exists_countable_infinite_closed_discrete_containing
  intro h
  let := h
  exact CompleteErdosInfinity.not_sigmaCompactSpace inferInstance

/-- A chosen countably infinite closed discrete set containing the dispersion point. -/
def collapsedSet : Set CompleteErdosInfinity := exists_collapsedSet.choose

/-- The chosen set has the properties used in the collapse construction. -/
theorem collapsedSet_spec : CompleteErdosInfinity.point ∈ collapsedSet ∧
    collapsedSet.Countable ∧ collapsedSet.Infinite ∧ IsClosed collapsedSet ∧
    IsDiscrete collapsedSet := exists_collapsedSet.choose_spec

/-- The collapsed set has empty interior. -/
theorem interior_collapsedSet : interior collapsedSet = ∅ := by
  let : Nontrivial CompleteErdosInfinity :=
    ⟨⟨CompleteErdosInfinity.ofErdos 0, CompleteErdosInfinity.point,
      CompleteErdosInfinity.ofErdos_ne_point 0⟩⟩
  let : ConnectedSpace CompleteErdosInfinity := ⟨inferInstance⟩
  exact interior_eq_empty_of_isDiscrete collapsedSet_spec.2.2.2.2

end CollapsedErdosInfinity

/-- The complete Erdős dispersion space with a countable closed discrete set collapsed. -/
abbrev CollapsedErdosInfinity := Collapse CollapsedErdosInfinity.collapsedSet

namespace CollapsedErdosInfinity

instance : T1Space CollapsedErdosInfinity := Collapse.t1Space collapsedSet_spec.2.2.2.1
instance : PerfectlyNormalSpace CollapsedErdosInfinity :=
  Collapse.perfectlyNormalSpace collapsedSet_spec.2.2.2.1
instance : ParacompactSpace CollapsedErdosInfinity :=
  Collapse.paracompactSpace collapsedSet_spec.2.2.2.1
instance : ConnectedSpace CollapsedErdosInfinity := by
  let : ConnectedSpace CompleteErdosInfinity := ⟨inferInstance⟩
  exact Collapse.surjective_mk.connectedSpace Collapse.continuous_mk

instance : SeparableSpace CollapsedErdosInfinity :=
  Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk

instance : BaireSpace CollapsedErdosInfinity :=
  Collapse.baireSpace collapsedSet_spec.2.2.2.1 interior_collapsedSet

instance : HasDispersionPoint CollapsedErdosInfinity where
  exists_point := ⟨Collapse.mk collapsedSet CompleteErdosInfinity.point,
    Collapse.isTotallyDisconnected_compl_collapsed collapsedSet_spec.2.2.2.1
      collapsedSet_spec.1 CompleteErdosInfinity.isTotallyDisconnected_compl_point⟩

/-- The collapsed point has no countable neighbourhood basis. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology CollapsedErdosInfinity := by
  apply Collapse.not_firstCountableTopology collapsedSet_spec.2.2.2.1
    (Set.Subset.refl collapsedSet) collapsedSet_spec.2.2.1
    collapsedSet_spec.2.2.2.1 collapsedSet_spec.2.2.2.2
  rw [interior_collapsedSet]
  exact Set.disjoint_empty _

/-- The collapse is not metrizable. -/
theorem not_metrizableSpace : ¬ MetrizableSpace CollapsedErdosInfinity := by
  intro h
  let := h
  exact not_firstCountableTopology inferInstance

end CollapsedErdosInfinity
end TopologyByExample
