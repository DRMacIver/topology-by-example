/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinementSupports
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Tactic.TypeStar

/-!
# Countability conditions in cocountable refinements

Countable deletions allow a countable neighbourhood to be thinned
to one point. A countable cover by the original supports can be
completed by covering the countably many exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CocountableRefinement

variable {X : Type*} [TopologicalSpace X]

/-- The refinement is discrete precisely for locally countable spaces. -/
theorem discrete_iff : DiscreteTopology (CocountableRefinement X) ↔ LocallyCountableSpace X := by
  rw [discreteTopology_iff_isOpen_singleton]
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨U, ho, C, hc, hx, hs⟩ := isOpen_iff.mp (h (ofOrig x)) _ rfl
    refine ⟨U, ho.mem_nhds hx.1, (hc.insert x).mono fun y hy ↦ ?_⟩
    by_cases hm : y ∈ C
    · exact .inr hm
    exact .inl (congrArg toOrig (show ofOrig y = ofOrig x from hs _ ⟨hy, hm⟩))
  intro h x
  obtain ⟨U, hu, hc⟩ := h.out x.val
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have he : {x} = {y : CocountableRefinement X | y.val ∈ V \ (U \ {x.val})} := by
    ext y
    refine ⟨?_, ?_⟩
    · rintro rfl
      exact ⟨hx, fun hn ↦ hn.2 rfl⟩
    intro hy
    exact toOrig_injective (show y.val = x.val from
      of_not_not fun hn ↦ hy.2 ⟨hv hy.1, hn⟩)
  rw [he]
  exact isOpen_sdiff_countable ho (hc.mono sdiff_subset)

/-- Both topologies induce the same collection of Lindelöf subspaces. -/
theorem isLindelof_iff {K : Set (CocountableRefinement X)} :
    IsLindelof K ↔ IsLindelof (toOrig '' K) := by
  refine ⟨fun h ↦ h.image continuous_toOrig, fun h ↦ isLindelof_of_countable_subcover ?_⟩
  intro ι W ho hc
  choose i hi using fun x : K ↦ mem_iUnion.mp (hc x.property)
  choose U hu C hC hx hs using fun x ↦ isOpen_iff.mp (ho (i x)) _ (hi x)
  have hcov : toOrig '' K ⊆ ⋃ x, U x := by
    rintro _ ⟨x, hxK, rfl⟩
    exact mem_iUnion.mpr ⟨⟨x, hxK⟩, (hx _).1⟩
  obtain ⟨s, hsc, hsu⟩ := h.elim_countable_subcover U hu hcov
  let D := ⋃ x ∈ s, C x
  have hd : D.Countable := hsc.biUnion fun x _ ↦ hC x
  have hd' : {x : K | x.val.val ∈ D}.Countable :=
    hd.preimage (toOrig_injective.comp Subtype.val_injective)
  refine ⟨i '' (s ∪ {x : K | x.val.val ∈ D}), (hsc.union hd').image _, fun x hxK ↦ ?_⟩
  by_cases hxD : x.val ∈ D
  · let z : K := ⟨x, hxK⟩
    exact mem_iUnion₂.mpr ⟨i z, mem_image_of_mem i (.inr hxD), hi z⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hsu (mem_image_of_mem toOrig hxK))
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem i (.inl hy),
    hs y x ⟨hxy, fun hz ↦ hxD (mem_iUnion₂.mpr ⟨y, hy, hz⟩)⟩⟩

/-- The Lindelöf property passes both ways with no hypothesis on the space. -/
theorem lindelof_iff : LindelofSpace (CocountableRefinement X) ↔ LindelofSpace X := by
  rw [← isLindelof_univ_iff, isLindelof_iff, image_univ, toOrig_surjective.range_eq,
    isLindelof_univ_iff]

/-- Hereditary Lindelöfness is unchanged. -/
theorem hereditarilyLindelof_iff :
    HereditarilyLindelofSpace (CocountableRefinement X) ↔ HereditarilyLindelofSpace X := by
  constructor
  · intro h
    refine ⟨fun T _ ↦ ?_⟩
    have ht := isLindelof_iff.mp (h.isHereditarilyLindelof_univ (toOrig ⁻¹' T) (subset_univ _))
    rwa [image_preimage_eq _ toOrig_surjective] at ht
  exact fun h ↦ ⟨fun _ _ ↦ isLindelof_iff.mpr (h.isHereditarilyLindelof_univ _ (subset_univ _))⟩

/-- Lindelöf neighbourhoods pass both ways. -/
theorem locallyLindelof_iff :
    LocallyLindelofSpace (CocountableRefinement X) ↔ LocallyLindelofSpace X := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨S, hs, hl⟩ := h.out (ofOrig x)
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨U, hu, C, hc, hm, he⟩ := isOpen_iff.mp ho _ hx
    refine ⟨toOrig '' S ∪ C, mem_of_superset (hu.mem_nhds hm.1) ?_,
      (isLindelof_iff.mp hl).union hc.isLindelof⟩
    intro y hy
    exact or_iff_not_imp_right.mpr fun hy' ↦ ⟨ofOrig y, hw (he _ ⟨hy, hy'⟩), rfl⟩
  intro h
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨S, hs, hl⟩ := h.out x.val
  refine ⟨toOrig ⁻¹' S, continuous_toOrig.continuousAt hs, isLindelof_iff.mpr ?_⟩
  rwa [image_preimage_eq _ toOrig_surjective]

end CocountableRefinement

end TopologyByExample
