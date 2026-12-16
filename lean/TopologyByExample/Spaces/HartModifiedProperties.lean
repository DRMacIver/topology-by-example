/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin022
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin044

/-!
# `TopologyByExample.Spaces.HartModifiedProperties`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.HartModifiedSubspaces
section _Consolidated_001

/-!
# The two pieces of Hart's modified cocountable topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.HartModifiedCocountable

/-- Inclusion of the real line with its cocountable topology. -/
def cocountableInclusion : CocountableTopology ℝ → HartModifiedCocountable :=
  left ∘ CocountableTopology.of.symm

/-- The real-part inclusion is injective. -/
theorem cocountableInclusion_injective : Function.Injective cocountableInclusion :=
  Sum.inl_injective.comp CocountableTopology.of.symm.injective

/-- The real-part inclusion is continuous. -/
theorem continuous_cocountableInclusion : Continuous cocountableInclusion :=
  continuous_def.mpr fun s hs ↦ CocountableTopology.isOpen_iff.mpr fun hne ↦ by
    have hsn : s.Nonempty := by
      obtain ⟨x, hx⟩ := hne
      exact ⟨cocountableInclusion x, hx⟩
    exact ((hs hsn).1).preimage cocountableInclusion_injective

/-- The real-part inclusion is open. -/
theorem isOpenMap_cocountableInclusion : IsOpenMap cocountableInclusion := by
  intro s hs hne
  have hsn : s.Nonempty := by
    obtain ⟨_, a, ha, _⟩ := hne
    exact ⟨a, ha⟩
  have hc := CocountableTopology.isOpen_iff.mp hs hsn
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  refine ⟨((hc.image cocountableInclusion).union (countable_range right)).mono ?_, ?_⟩
  · intro x hx
    cases x with
    | inl a =>
      apply Or.inl
      refine ⟨CocountableTopology.of a, ?_, rfl⟩
      intro ha
      exact hx ⟨CocountableTopology.of a, ha, rfl⟩
    | inr b => exact Or.inr ⟨b, rfl⟩
  · have he : right ⁻¹' (cocountableInclusion '' s) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro x ⟨a, _, ha⟩
      exact Sum.inl_ne_inr ha
    rw [he]
    exact isOpen_empty

/-- The cocountable real part is an open subspace with exactly its original topology. -/
theorem isOpenEmbedding_cocountableInclusion : IsOpenEmbedding cocountableInclusion :=
  .of_continuous_injective_isOpenMap continuous_cocountableInclusion
    cocountableInclusion_injective isOpenMap_cocountableInclusion

/-- Closed subsets of the attached sequence remain closed in the whole space. -/
theorem isClosedMap_right : IsClosedMap right := by
  intro s hs
  apply isOpen_compl_iff.mp
  intro _
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  refine ⟨by simpa using (countable_univ.mono (subset_univ s)).image right, ?_⟩
  have he : right ⁻¹' (right '' s)ᶜ = sᶜ := by
    rw [preimage_compl, preimage_image_eq _ (show Function.Injective right from Sum.inr_injective)]
  rw [he]
  exact hs.isOpen_compl

/-- The attached sequence is a closed subspace with exactly its original topology. -/
theorem isClosedEmbedding_right : IsClosedEmbedding right :=
  .of_continuous_injective_isClosedMap continuous_right Sum.inr_injective isClosedMap_right

end TopologyByExample.HartModifiedCocountable

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.HartModifiedProperties
section _Consolidated_002

/-!
# Properties of Hart's modified cocountable topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HartModifiedCocountable

/-- Compact subsets are countable. -/
theorem countable_of_isCompact {s : Set HartModifiedCocountable} (hs : IsCompact s) :
    s.Countable := by
  have hc := AnticompactSpace.finite_of_isCompact _ (hs.image continuous_collapse)
  exact (countable_preimage_collapse hc.countable).mono (subset_preimage_image _ _)

/-- Every path is constant. -/
instance : TotallyPathDisconnectedSpace HartModifiedCocountable := by
  refine ⟨fun x y h ↦ ?_⟩
  obtain ⟨γ⟩ := h
  have hc := countable_of_isCompact (isCompact_range γ.continuous)
  let : Countable (range γ) := hc.to_subtype
  let f : unitInterval → range γ := fun t ↦ ⟨γ t, mem_range_self t⟩
  have hf : Continuous f := γ.continuous.subtype_mk _
  have he : f 0 = f 1 := PreconnectedSpace.constant_of_countable inferInstance hf
  simpa [f] using congrArg Subtype.val he

/-- Countable complements give a partition into two nontrivial connected sets. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace HartModifiedCocountable :=
  not_biconnected_of_countable_complements fun _ hs hne ↦ (hs hne).1

/-- Hart's space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace HartModifiedCocountable := by
  intro h
  have := countablyCompactSpace_of_countablyMetacompact_of_nonmeagre not_isMeagre_univ
  have : CompactSpace HartModifiedCocountable := LindelofSpace.compactSpace
  exact not_sigmaCompactSpace inferInstance

/-- No point has a compact neighbourhood. -/
theorem not_mem_nhds_of_isCompact {s : Set HartModifiedCocountable} (hs : IsCompact s)
    (x : HartModifiedCocountable) : s ∉ 𝓝 x := by
  intro h
  obtain ⟨u, hus, huo, hxu⟩ := mem_nhds_iff.mp h
  have hc := (countable_of_isCompact hs).union ((huo ⟨x, hxu⟩).1)
  apply not_countable_univ (α := HartModifiedCocountable)
  apply hc.mono
  intro y _
  by_cases hy : y ∈ u
  · exact Or.inl (hus hy)
  · exact Or.inr hy

/-- Hart's space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace HartModifiedCocountable := by
  intro h
  obtain ⟨s, hs, hx⟩ := exists_compact_mem_nhds (left 0)
  exact not_mem_nhds_of_isCompact hs (left 0) hx

/-- The open cocountable real subspace prevents first countability. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology HartModifiedCocountable := by
  intro h
  have : FirstCountableTopology (CocountableTopology ℝ) :=
    isOpenEmbedding_cocountableInclusion.isEmbedding.firstCountableTopology
  have : SequentiallyDiscreteSpace (CocountableTopology ℝ) :=
    AnticompactSpace.sequentiallyDiscreteSpace
  have hc := SequentiallyDiscreteSpace.isLocallyConstant
    (continuous_id : Continuous (id : CocountableTopology ℝ → CocountableTopology ℝ))
  have he := hc.apply_eq_of_preconnectedSpace (CocountableTopology.of 0) (CocountableTopology.of 1)
  exact zero_ne_one (CocountableTopology.of.injective he)

/-- Hart's space has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum HartModifiedCocountable := by
  change Cardinal.mk (ℝ ⊕ Option ℕ) = Cardinal.continuum
  rw [Cardinal.mk_sum, Cardinal.mk_real, Cardinal.mk_option, Cardinal.mk_nat,
    Cardinal.add_one_eq le_rfl]
  simp only [Cardinal.lift_id]
  rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum
      Cardinal.aleph0_le_continuum]

end TopologyByExample.HartModifiedCocountable

end
end _Consolidated_002
