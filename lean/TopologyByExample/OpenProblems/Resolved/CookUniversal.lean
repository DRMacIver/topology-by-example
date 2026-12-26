/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.UniversalHI.Space
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37

/-!
# Cook's universal hereditarily indecomposable continuum

The inverse limit of the three-sheet refinements of the Hilbert cube contains
a copy of every hereditarily indecomposable metric continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

/-- On a continuum, hereditary indecomposability is equivalent to the nesting
of intersecting subcontinua. -/
theorem hereditarilyIndecomposable_iff_nested {X : Type*} [TopologicalSpace X] (h : IsContinuum X) :
    IsHereditarilyIndecomposable X ↔ HasNestedSubcontinua X := by
  refine ⟨Bellamy.nested_of_hi, fun hn ↦ ⟨h, ?_⟩⟩
  intro K hk hk' hnK
  have := h.2.2.2
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hk'
  have hK : HasNestedSubcontinua K :=
    hn.of_injective continuous_subtypeVal Subtype.val_injective
  refine ⟨⟨nontrivial_coe_sort.mpr hnK, inferInstance, inferInstance, inferInstance⟩, ?_⟩
  rintro ⟨_, A, B, ha, hca, ha', hb, hcb, hb', he⟩
  obtain ⟨z, _, hz⟩ := isPreconnected_closed_iff.mp isPreconnected_univ A B ha.isClosed
    hb.isClosed he.ge (by simpa using hca.nonempty) (by simpa using hcb.nonempty)
  rcases hK A B ha hca.isPreconnected hb hcb.isPreconnected ⟨z, hz⟩ with hab | hba
  · exact hb' ((union_eq_self_of_subset_left hab).symm.trans he)
  · exact ha' ((union_eq_self_of_subset_right hba).symm.trans he)

/-- TBE-OP-2086. A universal hereditarily indecomposable metric continuum exists. -/
theorem rudinG8UniversalHereditarilyIndecomposableContinuum :
    PearlTopologyProceedings2.RudinG8UniversalHereditarilyIndecomposableContinuum := by
  have hc : IsContinuum UniversalHI.Space :=
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  refine ⟨UniversalHI.Space, inferInstance, ⟨hc, inferInstance⟩,
    (hereditarilyIndecomposable_iff_nested hc).mpr UniversalHI.hasNestedSubcontinua, ?_⟩
  intro X _ hm hn
  have := hm.1.2.1
  have := hm.1.2.2.1
  have := hm.2
  exact UniversalHI.universal (Bellamy.nested_of_hi hn)

end TopologyByExample.OpenProblems.Solutions
