/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.GDeltaLindelof
public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# The Gδ Lindelöf degree under maps and sums

Pull back covers by Gδ sets to the source, or lift them from a
closed subspace and include the open complement. Together these
calculations give the maximum rule for sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Select from an ambient Gδ cover to cover the image of a map. -/
theorem gdeltaLindelofDegree_select_image {f : X → Y} (hf : Continuous f)
    {U : Set (Set Y)} (ho : ∀ u ∈ U, IsGδ u) (he : ⋃₀ U = univ) :
    ∃ V ⊆ U, #V ≤ gdeltaLindelofDegree X ∧ ∀ x, f x ∈ ⋃₀ V := by
  have hc : ⋃₀ (Set.preimage f '' U) = univ := by
    rw [sUnion_image, ← preimage_sUnion, he, preimage_univ]
  obtain ⟨A, ha, hm, hd⟩ := (gdeltaLindelofDegree_le_iff (aleph0_le_gdeltaLindelofDegree X)).mp
    le_rfl _ (forall_mem_image.mpr fun u hu ↦ (ho u hu).preimage hf) hc
  obtain ⟨V, hv, hn, rfl⟩ := lift_subfamily ha
  rw [sUnion_image, ← preimage_sUnion] at hd
  exact ⟨V, hv, hn.trans hm, fun x ↦ hd.symm.subset (mem_univ x)⟩

/-- Continuous surjections do not raise the Gδ Lindelöf degree. -/
theorem gdeltaLindelofDegree_le_of_continuous_surjective {f : X → Y}
    (hf : Continuous f) (hs : Function.Surjective f) :
    gdeltaLindelofDegree Y ≤ gdeltaLindelofDegree X := by
  refine (gdeltaLindelofDegree_le_iff (aleph0_le_gdeltaLindelofDegree X)).mpr fun U ho he ↦ ?_
  obtain ⟨V, hv, hm, hc⟩ := gdeltaLindelofDegree_select_image hf ho he
  exact ⟨V, hv, hm, eq_univ_of_forall (hs.forall.mpr hc)⟩

private theorem gdelta_trace {f : X → Y} (hi : IsInducing f)
    {s : Set X} (hs : IsGδ s) : ∃ G : Set Y, IsGδ G ∧ f ⁻¹' G = s := by
  obtain ⟨U, ho, hc, he⟩ := hs
  choose V hv heq using fun u : U ↦ hi.isOpen_iff.mp (ho _ u.property)
  have : Countable U := hc.to_subtype
  refine ⟨⋂₀ range V, ⟨_, forall_mem_range.mpr hv, countable_range V, rfl⟩, ?_⟩
  rw [preimage_sInter, he]
  ext x
  simp only [mem_iInter, mem_sInter, forall_mem_range, heq]
  exact ⟨fun h u hu ↦ h ⟨u, hu⟩, fun h u ↦ h u u.property⟩


/-- Lift each Gδ set to the ambient space and add the open complement of the range. -/
theorem gdeltaLindelofDegree_le_of_inducing {f : X → Y}
    (hi : IsInducing f) (hc : IsClosed (range f)) :
    gdeltaLindelofDegree X ≤ gdeltaLindelofDegree Y := by
  refine (gdeltaLindelofDegree_le_iff (aleph0_le_gdeltaLindelofDegree Y)).mpr fun U ho he ↦ ?_
  rcases U.eq_empty_or_nonempty with rfl | ⟨u, hu⟩
  · exact ⟨∅, Subset.rfl, by simp, he⟩
  choose V hv ht using fun a : U ↦ gdelta_trace hi (ho _ a.property)
  let W (a : U) := V a ∪ (range f)ᶜ
  have hw : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨a, ha, hx⟩ := mem_sUnion.mp (he.symm.subset (mem_univ x))
      refine mem_sUnion.mpr ⟨_, mem_range_self (⟨a, ha⟩ : U), Or.inl ?_⟩
      exact (ht ⟨a, ha⟩).symm.subset hx
    exact mem_sUnion.mpr ⟨_, mem_range_self (⟨u, hu⟩ : U), Or.inr hy⟩
  obtain ⟨D, hd, hm, hd'⟩ := (gdeltaLindelofDegree_le_iff (aleph0_le_gdeltaLindelofDegree Y)).mp
    le_rfl _ (forall_mem_range.mpr fun i ↦ (hv i).union hc.isOpen_compl.isGδ) hw
  choose g hg using fun d : D ↦ hd d.property
  refine ⟨range (Subtype.val ∘ g), forall_mem_range.mpr fun i ↦ (g i).property,
    mk_range_le.trans hm, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨w, hw, hx⟩ := mem_sUnion.mp (hd'.symm.subset (mem_univ (f x)))
  let d : D := ⟨w, hw⟩
  have ht' : f x ∈ W (g d) := (hg d).symm.subset hx
  exact mem_sUnion.mpr ⟨_, mem_range_self d, (ht _).subset
    (ht'.resolve_right fun h ↦ h (mem_range_self x))⟩


/-- A closed subspace has no larger Gδ Lindelöf degree. -/
theorem gdeltaLindelofDegree_le_of_closedEmbedding {f : X → Y} (hf : IsClosedEmbedding f) :
    gdeltaLindelofDegree X ≤ gdeltaLindelofDegree Y :=
  gdeltaLindelofDegree_le_of_inducing hf.isInducing hf.isClosed_range

/-- The degree of a binary sum is exactly the maximum of the component degrees. -/
theorem gdeltaLindelofDegree_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    gdeltaLindelofDegree (X ⊕ Y) = max (gdeltaLindelofDegree X) (gdeltaLindelofDegree Y) := by
  refine le_antisymm ?_ (max_le
    (gdeltaLindelofDegree_le_of_closedEmbedding IsClosedEmbedding.inl)
    (gdeltaLindelofDegree_le_of_closedEmbedding IsClosedEmbedding.inr))
  have hκ := (aleph0_le_gdeltaLindelofDegree X).trans (le_max_left _ (gdeltaLindelofDegree Y))
  refine (gdeltaLindelofDegree_le_iff hκ).mpr fun U ho he ↦ ?_
  obtain ⟨A, ha, hm, hc⟩ := gdeltaLindelofDegree_select_image continuous_inl ho he
  obtain ⟨B, hb, hn, hd⟩ := gdeltaLindelofDegree_select_image continuous_inr ho he
  refine ⟨A ∪ B, union_subset ha hb,
    mk_union_le_of_bounds hκ (hm.trans (le_max_left ..)) (hn.trans (le_max_right ..)),
    eq_univ_of_forall ?_⟩
  rintro (x | y)
  · exact sUnion_mono subset_union_left (hc x)
  exact sUnion_mono subset_union_right (hd y)

/-- P-spaces have the same Lindelöf degree even when Gδ covers are allowed. -/
theorem gdeltaLindelofDegree_le_lindelofDegree (X : Type u) [TopologicalSpace X] [PSpace X] :
    gdeltaLindelofDegree X ≤ lindelofDegree X :=
  (gdeltaLindelofDegree_of_pSpace X).le

/-- The floored cardinality bounds the degree. -/
theorem gdeltaLindelofDegree_le_card (X : Type u) [TopologicalSpace X] :
    gdeltaLindelofDegree X ≤ card X := gdeltaLindelofDegree_le_size X

/-- Gδ singletons make the degree maximal. -/
theorem card_le_gdeltaLindelofDegree (h : ∀ x : X, IsGδ ({x} : Set X)) :
    card X ≤ gdeltaLindelofDegree X :=
  (gdeltaLindelofDegree_of_gdeltaPoints h).ge

end TopologyByExample.Cardinals
