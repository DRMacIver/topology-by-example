/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.SparseTwin028
public import TopologyByExample.Theorems.SparseTwin044

/-!
# `TopologyByExample.Theorems.UpperPlaneMetacompactExamples`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LocallyCompactRemainderMetacompact
section _Consolidated_001

/-!
# Countable metacompactness with a locally compact open part

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A Hausdorff space with a closed discrete remainder and a locally compact,
second-countable open part is countably metacompact. -/
theorem countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
    {X : Type*} [TopologicalSpace X] [T2Space X] {D : Set X}
    (hDc : IsClosed D) (hDd : IsDiscrete D)
    [LocallyCompactSpace (Dᶜ : Set X)] [SecondCountableTopology (Dᶜ : Set X)] :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_closed_gdelta
  intro A hA
  let U : Set (Dᶜ : Set X) := Subtype.val ⁻¹' Aᶜ
  have hU : IsOpen U := hA.isOpen_compl.preimage continuous_subtypeVal
  let : LocallyCompactSpace U := hU.locallyCompactSpace
  have hs : IsSigmaCompact U := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  have hi : Subtype.val '' U = Aᶜ ∩ Dᶜ := by
    ext x
    simp only [mem_image, Subtype.exists, mem_inter_iff]
    constructor
    · rintro ⟨_, hxD, hxU, rfl⟩
      exact ⟨hxU, hxD⟩
    · rintro ⟨hxA, hxD⟩
      exact ⟨x, hxD, hxA, rfl⟩
  have hs' : IsSigmaCompact (Aᶜ ∩ Dᶜ) := by
    rw [← hi]
    exact hs.image continuous_subtypeVal
  obtain ⟨K, hK, hKU⟩ := hs'
  have he : IsClosed (Aᶜ ∩ D) :=
    isClosed_of_subset_discrete_closed inter_subset_right hDd hDc
  have hG : IsGδ ((Aᶜ ∩ D)ᶜ ∩ ⋂ n, (K n)ᶜ) :=
    he.isOpen_compl.isGδ.inter (IsGδ.iInter_of_isOpen fun n ↦ (hK n).isClosed.isOpen_compl)
  convert hG using 1
  rw [← compl_iUnion, hKU]
  ext x
  simp only [mem_inter_iff, mem_compl_iff]
  tauto

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.UpperPlaneMetacompactExamples
section _Consolidated_002

/-!
# Countable metacompactness of two upper half-plane topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The Niemytzki plane is countably metacompact. -/
theorem Niemytzki.countablyMetacompactSpace : CountablyMetacompactSpace Niemytzki := by
  let : LocallyCompactSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd).locallyCompactSpace
  let e : {q : ℝ × ℝ // 0 < q.2} ≃ₜ (axisᶜ : Set Niemytzki) :=
    isOpenEmbedding_ofUpper.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr range_ofUpper)
  let : LocallyCompactSpace (axisᶜ : Set Niemytzki) := e.symm.isOpenEmbedding.locallyCompactSpace
  let : SecondCountableTopology (axisᶜ : Set Niemytzki) :=
    e.symm.isInducing.secondCountableTopology
  exact countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
    isClosed_discreteTopology_mk_axis.1
    (isDiscrete_iff_discreteTopology.mpr isClosed_discreteTopology_mk_axis.2.1)

/-- The HalfDisc plane is countably metacompact. -/
theorem HalfDisc.countablyMetacompactSpace : CountablyMetacompactSpace HalfDisc := by
  let : LocallyCompactSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd).locallyCompactSpace
  let e : {q : ℝ × ℝ // 0 < q.2} ≃ₜ (axisᶜ : Set HalfDisc) :=
    isOpenEmbedding_ofUpper.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr range_ofUpper)
  let : LocallyCompactSpace (axisᶜ : Set HalfDisc) := e.symm.isOpenEmbedding.locallyCompactSpace
  let : SecondCountableTopology (axisᶜ : Set HalfDisc) :=
    e.symm.isInducing.secondCountableTopology
  exact countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
    isClosed_discreteTopology_mk_axis.1
    (isDiscrete_iff_discreteTopology.mpr isClosed_discreteTopology_mk_axis.2.1)

end TopologyByExample

end
end _Consolidated_002
