/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Cardinals.Operators

/-!
# Cardinal functions on a discrete tail extension

The rows account for the full cardinality in both extent and cellularity.
Only countably many tails have to be added to a neighbourhood base at an
original point. The same observation bounds tightness by using one
closure witness in each of the tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample.DiscreteTailExtension

open Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- The cardinality, with its countable floor, is unchanged. -/
theorem card_eq : card (DiscreteTailExtension X) = card X := by
  have hk := aleph0_le_card X
  have h : range (root : X → DiscreteTailExtension X) ∪
      (⋃ n, range (fun x ↦ leaf x n)) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    induction z using induction with
    | root x => exact Or.inl (mem_range_self _)
    | leaf x n => exact Or.inr (mem_iUnion.mpr ⟨n, mem_range_self _⟩)
  refine le_antisymm ((card_le_iff hk).mpr ?_)
    ((card_le_iff (aleph0_le_card _)).mpr ((mk_le_of_injective leftInverse.injective).trans
      (mk_le_card _)))
  rw [← Cardinal.mk_univ, ← h]
  exact mk_union_le_of_bounds hk (mk_range_le.trans (mk_le_card _))
    (mk_iUnion_nat_le_of_bounds hk (fun _ ↦ mk_range_le.trans (mk_le_card _)))

/-- A single row is a closed discrete subspace as large as the original space. -/
theorem extent_eq : extent (DiscreteTailExtension X) = card X := by
  refine le_antisymm ((extent_le_lindelofDegree _).trans
    ((lindelofDegree_le_card _).trans_eq card_eq)) ((card_le_iff (aleph0_le_extent _)).mpr ?_)
  let f : X → DiscreteTailExtension X := fun x ↦ leaf x 0
  have hf : Injective f := fun _ _ h ↦ (leaf_inj h).1
  rw [← mk_range_eq f hf]
  refine mk_le_extent (closed_row_subset 0 Subset.rfl)
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨x, rfl⟩
  exact ⟨_, open_leaf x 0, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self x))⟩

/-- A single row witnesses the cellularity of the extension. -/
theorem cellularity_eq : cellularity (DiscreteTailExtension X) = card X :=
  le_antisymm ((cellularity_le_card _).trans_eq card_eq)
    ((card_le_iff (aleph0_le_cellularity _)).mpr
      (Standard.mk_le_cellularity_of_isolated (f := fun x ↦ leaf x 0)
        (fun _ _ h ↦ (leaf_inj h).1) (fun _ ↦ open_leaf _ _)))

/-- Intersect each pullback of a basic neighbourhood with the countably many tails. -/
theorem character_eq : character (DiscreteTailExtension X) = character X := by
  have hk := aleph0_le_character X
  refine le_antisymm ((character_le_iff hk).mpr ?_)
    ((character_homeomorph embedding.isEmbedding.toHomeomorph).trans_le (character_subtype_le _))
  intro z
  induction z using induction with
  | leaf x n =>
    refine ⟨{{leaf x n}}, ?_, ?_, mk_le_aleph0.trans hk⟩
    · rintro _ rfl
      exact ⟨open_leaf x n, rfl⟩
    exact fun _ _ h ↦ ⟨_, rfl, singleton_subset_iff.mpr h⟩
  | root x =>
    obtain ⟨B, ho, hr, hc⟩ := (character_le_iff hk).mp le_rfl x
    let F (n : ℕ) (U : Set X) := proj ⁻¹' U ∩ tail n
    refine ⟨⋃ n, F n '' B, ?_, ?_, mk_iUnion_nat_le_of_bounds hk
      (fun _ ↦ mk_image_le.trans hc)⟩
    · intro W hw
      obtain ⟨n, U, hu, rfl⟩ := mem_iUnion.mp hw
      exact ⟨((ho _ hu).1.preimage continuous_proj).inter (isOpen_tail n),
        (ho _ hu).2, root_mem_tail x n⟩
    intro W hw hx
    obtain ⟨V, hv, hxv, n, hs⟩ := isOpen_iff.mp hw x hx
    obtain ⟨U, hu, ht⟩ := hr _ hv hxv
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hu⟩,
      (inter_subset_inter_left _ (preimage_mono ht)).trans hs⟩

/-- The weight of the extension is the maximum of the original cardinality and character. -/
theorem weight_eq : weight (DiscreteTailExtension X) = max (card X) (character X) := by
  rw [← card_eq (X := X), ← character_eq (X := X)]
  refine le_antisymm (weight_le_max_card_character _) (max_le ?_ (character_le_weight _))
  rw [card_eq, ← cellularity_eq]
  exact (cellularity_le_density _).trans (density_le_weight _)

/-- Pull a small closure witness in the projected tail back to that tail. -/
private theorem closure_in_tail {A : Set (DiscreteTailExtension X)} {x : X}
    (hx : root x ∈ closure A) (n : ℕ) :
    ∃ C ⊆ A ∩ tail n, #C ≤ tightness X ∧ x ∈ closure (proj '' C) := by
  have hc : x ∈ closure (proj '' (A ∩ tail n)) := by
    refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
    obtain ⟨z, ⟨hz, ht⟩, hza⟩ := mem_closure_iff.mp hx _
      ((hv.preimage continuous_proj).inter (isOpen_tail n)) ⟨hxv, root_mem_tail x n⟩
    exact ⟨_, hz, z, ⟨hza, ht⟩, rfl⟩
  obtain ⟨B, hb, hm, he⟩ := (tightness_le_iff (aleph0_le_tightness X)).mp le_rfl _ x hc
  obtain ⟨C, hs, hk, hC⟩ := lift_subfamily hb
  exact ⟨C, hs, hk.trans hm, hC.symm ▸ he⟩

/-- The countably many tails preserve tightness. -/
theorem tightness_eq : tightness (DiscreteTailExtension X) = tightness X := by
  have hk := aleph0_le_tightness X
  refine le_antisymm ((tightness_le_iff hk).mpr ?_)
    (tightness_le_of_isEmbedding embedding.isEmbedding)
  intro A z hz
  induction z using induction with
  | leaf x n =>
    obtain ⟨_, rfl, ha⟩ := mem_closure_iff.mp hz _ (open_leaf x n) rfl
    exact ⟨_, singleton_subset_iff.mpr ha, mk_le_aleph0.trans hk, subset_closure rfl⟩
  | root x =>
    choose C hs hm hc using closure_in_tail hz
    refine ⟨⋃ n, C n, iUnion_subset fun n ↦ (hs n).trans inter_subset_left,
      mk_iUnion_nat_le_of_bounds hk hm, mem_closure_iff.mpr ?_⟩
    intro U hu hx
    obtain ⟨V, hv, hxv, n, ht⟩ := isOpen_iff.mp hu x hx
    obtain ⟨_, h, y, hy, rfl⟩ := mem_closure_iff.mp (hc n) V hv hxv
    exact ⟨y, ht ⟨h, (hs n hy).2⟩, mem_iUnion.mpr ⟨n, hy⟩⟩

omit [TopologicalSpace X] in
/-- Countability is preserved and reflected. -/
theorem countable_iff : Countable (DiscreteTailExtension X) ↔ Countable X := by
  rw [← card_eq_aleph0_iff, card_eq, card_eq_aleph0_iff]

/-- The extension has countable extent precisely over a countable space. -/
theorem countableExtent_iff :
    (∀ A : Set (DiscreteTailExtension X), ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) ↔ Countable X := by
  rw [← extent_eq_aleph0_iff, extent_eq, card_eq_aleph0_iff]

/-- The extension is ccc precisely over a countable space. -/
theorem ccc_iff :
    (∀ S : Set (Set (DiscreteTailExtension X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔ Countable X := by
  rw [← cellularity_eq_aleph0_iff, cellularity_eq, card_eq_aleph0_iff]

/-- First countability is preserved and reflected. -/
theorem firstCountable_iff : FirstCountableTopology (DiscreteTailExtension X) ↔
    FirstCountableTopology X := by
  rw [← character_eq_aleph0_iff, character_eq, character_eq_aleph0_iff]

/-- Second countability of the extension is countability and first countability of X. -/
theorem secondCountable_iff : SecondCountableTopology (DiscreteTailExtension X) ↔
    Countable X ∧ FirstCountableTopology X := by
  rw [← weight_eq_aleph0_iff, weight_eq, ← card_eq_aleph0_iff, ← character_eq_aleph0_iff]
  exact ⟨fun h ↦ ⟨le_antisymm ((le_max_left _ _).trans_eq h) (aleph0_le_card X),
    le_antisymm ((le_max_right _ _).trans_eq h) (aleph0_le_character X)⟩,
    fun ⟨ha, hb⟩ ↦ by rw [ha, hb, max_self]⟩

/-- Countable tightness is preserved and reflected. -/
theorem countablyTight_iff : CountablyTightSpace (DiscreteTailExtension X) ↔
    CountablyTightSpace X := by
  rw [← tightness_eq_aleph0_iff, tightness_eq, tightness_eq_aleph0_iff]

end TopologyByExample.DiscreteTailExtension
