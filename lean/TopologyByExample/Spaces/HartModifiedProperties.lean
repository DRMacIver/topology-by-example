/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HartModifiedSubspaces
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.HyperconnectedMetacompact
public import TopologyByExample.Theorems.CardinalityBounds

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
