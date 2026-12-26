/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementProfiles
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Tightness and spread in a level refinement

Countable tightness descends to the original topology. On βℕ the
refinement still contains a discrete set of size continuum, and when
the remainder has bounded height it contains a copy of βℕ itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement

/-- If a point of the old closure is lost in the refinement, a countable intersection
of the set with an old neighbourhood already witnesses the closure relation. -/
theorem countablyTight {Y : Type} [TopologicalSpace Y] {h : Y → ℕ}
    (ht : CountablyTightSpace (Space h)) : CountablyTightSpace Y := by
  constructor
  intro A p hp
  let B := (Space.val : Space h → Y) ⁻¹' A
  by_cases hx : (⟨p⟩ : Space h) ∈ closure B
  · obtain ⟨C, hc, hc', hx⟩ := ht.out _ _ hx
    exact ⟨_, image_subset_iff.mpr hc, hc'.image Space.val,
      image_closure_subset_closure_image continuous_val (mem_image_of_mem _ hx)⟩
  have he : Space.val '' B = A := image_preimage_eq _ (equiv h).surjective
  rw [closure_iff, he] at hx
  push Not at hx
  obtain ⟨_, U, hu, hp', hs⟩ := hx
  exact ⟨U ∩ A, inter_subset_right, hs.countable, hu.inter_closure ⟨hp', hp⟩⟩

namespace Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- The failure of countable tightness on βℕ survives every refinement in the family. -/
theorem not_countablyTight : ¬CountablyTightSpace (Space h) :=
  fun ht ↦ CompactHausdorff.not_countablyTight_ultrafilter_nat (countablyTight ht)

open StoneCechNaturals in
/-- The branch ultrafilters remain discrete. -/
theorem not_countableSpread : ¬CountableSpread (Space h) := by
  intro hs
  have he : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by simp
  have hc := CountableSpread.countable_index
    (fun f ↦ (⟨branchUltrafilter f⟩ : Space h))
    (fun f ↦ Space.val ⁻¹' {u : Ultrafilter ℕ | range (branchCode f) ∈ u})
    (fun _ ↦ (ultrafilter_isOpen_basic _).preimage continuous_val)
    (fun _ _ ↦ range_branchCode_mem_branchUltrafilter_iff)
  exact Cardinal.aleph0_lt_continuum.not_ge (he ▸ Cardinal.mk_le_aleph0_iff.mpr hc)

/-- Bounded principal heights make the principal singletons a countable π-base. -/
theorem countablePiWeight (hp : (h '' principals).Finite) :
    CountablePiWeight (Space h) := by
  refine CountablePiWeight.of_isolated (principals_countable.preimage (equiv h).injective)
    fun U hu hn ↦ ?_
  obtain ⟨x, hx, hp⟩ := (dense_principals hp).inter_open_nonempty _ hu hn
  exact ⟨x, hp, hx, isolated hp⟩

/-- When the free ultrafilters have bounded height, their topology is unchanged. -/
theorem free_homeomorph (hf : (h '' principalsᶜ).Finite) :
    Nonempty (free h ≃ₜ StoneCechRemainder) := by
  have : CompactSpace (free h) := isCompact_iff_compactSpace.mp (compact_free hf)
  let e := Equiv.ofBijective (forget (h := h)) ⟨forget_injective, forget_surjective⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := e) forget_continuous⟩

/-- The copy of βℕ in the ordinary remainder still embeds in the full refinement. -/
theorem containsBetaNat (hf : (h '' principalsᶜ).Finite) : ContainsBetaNat (Space h) := by
  obtain ⟨e⟩ := free_homeomorph hf
  exact ⟨_, (IsEmbedding.subtypeVal.comp e.symm.isEmbedding).comp
    StoneCechRemainder.isClosedEmbedding_betaEmbedding.isEmbedding⟩

end Beta

end TopologyByExample.LevelRefinement
