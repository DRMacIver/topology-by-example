/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionPerfect
public import TopologyByExample.Spaces.ThinDeletionDense
public import TopologyByExample.Theorems.FeebleCompactness

/-!
# Regular open sets and quasi-regularity

All regular open sets are preserved. This precludes
semiregularity as soon as one permitted deletion is not
originally closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem regular_open {A : Set X} :
    IsRegularOpen (toBase (J := ideal X κ) ⁻¹' A) ↔ IsRegularOpen A := by
  let p : Space X κ ≃ X := toBase
  have key (ho : IsOpen (p ⁻¹' A)) :
      interior (closure (p ⁻¹' A)) = p ⁻¹' interior (closure A) := by
    rw [codense.closure_eq ho, codense.interior_eq isClosed_closure]
    rfl
  constructor
  · intro h
    exact preimage_injective.mpr p.surjective ((key h.isOpen).symm.trans h)
  intro h
  exact (key (h.isOpen.preimage continuous_toBase)).trans (congrArg (preimage p) h)

theorem quasi [RegularSpace X] : QuasiRegularSpace (Space X κ) := by
  intro W hw hne
  obtain ⟨V, hv, hn, hs⟩ := inside hw hne
  obtain ⟨U, hu, hut, hc⟩ := FeeblyCompactBaire.quasiRegular_of_regularSpace _ hv hn
  exact ⟨_, hu.preimage continuous_toBase, hut.preimage toBase.surjective,
    (continuous_toBase.closure_preimage_subset U).trans ((preimage_mono hc).trans hs)⟩

theorem no_semiregular [PolishSpace X] [Uncountable X] :
    ¬SemiregularSpace (Space X κ) := by
  obtain ⟨N, hn, he, -⟩ := large_set X
  obtain ⟨D, hc, hs, hd⟩ := exists_countable_dense_subset N
  refine codense.not_semiregularSpace (countable_mem (hn.mono hs) hc) ?_
  intro h
  have hct := hc.mono (hd.trans h.closure_subset)
  exact aleph0_lt_continuum.not_ge (he.ge.trans (le_aleph0_iff_set_countable.mpr hct))

end TopologyByExample.ThinDeletion
