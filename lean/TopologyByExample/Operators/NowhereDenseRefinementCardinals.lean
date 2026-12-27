/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinement
public import TopologyByExample.Cardinals.MapMonotonicity
public import TopologyByExample.Cardinals.TinyBundle004

/-!
# Cardinal estimates for the α-topology

The same dense subsets suffice, and taking original interiors of
refined open sets gives the converse bounds for cellular families
and π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.NowhereDenseRefinement

open Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Cardinality is unchanged. -/
theorem card_eq : card (NowhereDenseRefinement X) = card X := card_congr forget

/-- Density is unchanged. -/
theorem density_eq : density (NowhereDenseRefinement X) = density X := by
  refine le_antisymm ?_ (density_le_of_denseRange continuous_forget forget.surjective.denseRange)
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density X
  refine (density_le_iff (aleph0_le_density X)).mpr ⟨_, dense_iff.mpr hd, ?_⟩
  rw [← Equiv.image_symm_eq_preimage]
  exact mk_image_le.trans hc

/-- A nonempty refined open set contains a nonempty open set in the original topology. -/
theorem inner_open {V : Set (NowhereDenseRefinement X)} (hv : IsOpen V ∧ V.Nonempty) :
    IsOpen (interior (forget.symm ⁻¹' V)) ∧ (interior (forget.symm ⁻¹' V)).Nonempty :=
  ⟨isOpen_interior, interior_nonempty hv.1 hv.2⟩

/-- Cellularity is unchanged. -/
theorem cellularity_eq : cellularity (NowhereDenseRefinement X) = cellularity X := by
  refine le_antisymm ?_ (cellularity_le_of_denseRange continuous_forget
    forget.surjective.denseRange)
  refine (cellularity_le_iff (aleph0_le_cellularity X)).mpr fun S ho hd ↦ ?_
  let g (V : Set (NowhereDenseRefinement X)) := interior (forget.symm ⁻¹' V)
  have hs (V) : g V ⊆ forget.symm ⁻¹' V := interior_subset
  have hi : InjOn g S := by
    intro U hu V hv he
    by_contra hn
    obtain ⟨x, hx⟩ := (inner_open (ho U hu)).2
    exact disjoint_left.mp (hd hu hv hn) (hs U hx) (hs V (he ▸ (show x ∈ g U from hx)))
  rw [← mk_image_eq_of_injOn _ _ hi]
  refine mk_le_cellularity (forall_mem_image.mpr fun V hv ↦ inner_open (ho V hv)) ?_
  rintro _ ⟨U, hu, rfl⟩ _ ⟨V, hv, rfl⟩ hne
  exact ((hd hu hv fun he ↦ hne (he ▸ rfl)).preimage forget.symm).mono (hs U) (hs V)

/-- π-weight is unchanged. -/
theorem piWeight_eq : piWeight (NowhereDenseRefinement X) = piWeight X := by
  apply le_antisymm
  · obtain ⟨B, hb, hc⟩ := exists_piBase_mk_le_piWeight X
    refine (piWeight_le_iff (aleph0_le_piWeight X)).mpr
      ⟨preimage forget '' B, ⟨?_, ?_⟩, mk_image_le.trans hc⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact ⟨(hb.1 V hv).1.preimage continuous_forget, (hb.1 V hv).2.preimage forget.surjective⟩
    intro W hw hn
    obtain ⟨V, hv, hs⟩ := hb.2 _ isOpen_interior (interior_nonempty hw hn)
    exact ⟨_, mem_image_of_mem _ hv, preimage_mono (hs.trans interior_subset)⟩
  obtain ⟨B, hb, hc⟩ := exists_piBase_mk_le_piWeight (NowhereDenseRefinement X)
  refine (piWeight_le_iff (aleph0_le_piWeight _)).mpr
    ⟨(fun V ↦ interior (forget.symm ⁻¹' V)) '' B,
      ⟨forall_mem_image.mpr fun V hv ↦ inner_open (hb.1 V hv), ?_⟩, mk_image_le.trans hc⟩
  intro W hw hn
  obtain ⟨V, hv, hs⟩ := hb.2 _ (hw.preimage continuous_forget) (hn.preimage forget.surjective)
  exact ⟨_, mem_image_of_mem _ hv, interior_subset.trans (preimage_mono hs)⟩

/-- The local π-bases also give a lower bound. -/
theorem piCharacter_le : piCharacter X ≤ piCharacter (NowhereDenseRefinement X) := by
  have hk := aleph0_le_piCharacter (NowhereDenseRefinement X)
  refine (piCharacter_le_iff hk).mpr fun x ↦ ?_
  obtain ⟨B, hb, hc⟩ := (piCharacter_le_iff hk).mp le_rfl (forget.symm x)
  refine ⟨(fun V ↦ interior (forget.symm ⁻¹' V)) '' B,
    ⟨forall_mem_image.mpr fun V hv ↦ inner_open (hb.1 V hv), ?_⟩, mk_image_le.trans hc⟩
  intro W hw hx
  obtain ⟨V, hv, hs⟩ := hb.2 _ (hw.preimage continuous_forget) hx
  exact ⟨_, mem_image_of_mem _ hv, interior_subset.trans (preimage_mono hs)⟩

/-- Countability of the underlying set is unchanged. -/
theorem countable_iff : Countable (NowhereDenseRefinement X) ↔ Countable X := by
  rw [← card_eq_aleph0_iff, ← card_eq_aleph0_iff, card_eq]

/-- Separability is unchanged. -/
theorem separable_iff : SeparableSpace (NowhereDenseRefinement X) ↔ SeparableSpace X := by
  rw [← density_eq_aleph0_iff, ← density_eq_aleph0_iff, density_eq]

/-- The countable chain condition is unchanged. -/
theorem ccc_iff :
    (∀ S : Set (Set (NowhereDenseRefinement X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  codense.ccc_iff

/-- Countable π-weight is unchanged. -/
theorem countablePiWeight_iff :
    CountablePiWeight (NowhereDenseRefinement X) ↔ CountablePiWeight X := by
  rw [← piWeight_eq_aleph0_iff, ← piWeight_eq_aleph0_iff, piWeight_eq]

/-- Countable π-character is reflected. -/
theorem countablePiCharacter [CountablePiCharacter (NowhereDenseRefinement X)] :
    CountablePiCharacter X :=
  piCharacter_eq_aleph0_iff.mp
    (le_antisymm (piCharacter_le.trans (piCharacter_eq_aleph0_iff.mpr inferInstance).le)
      (aleph0_le_piCharacter X))

end TopologyByExample.NowhereDenseRefinement
