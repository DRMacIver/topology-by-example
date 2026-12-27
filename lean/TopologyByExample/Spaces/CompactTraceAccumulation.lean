/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceCriterion
public import TopologyByExample.Spaces.MooreTraceSeparation
public import TopologyByExample.Theorems.Compactness
public import Mathlib.Topology.Perfect

/-!
# Accumulation tests for trace extensions

Countable extent passes in both directions. For compact basic sets,
countable compactness reduces to the old points and the hitting test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology Filter CompactTraces

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem accum_old (S : Set M.Space)
    (h : ∃ x, AccPt x (𝓟 (old ⁻¹' S))) : ∃ p, AccPt p (𝓟 S) := by
  obtain ⟨x, hx⟩ := h
  have hy := hx.map M.old_continuous.continuousAt M.old_injective
  rw [map_principal] at hy
  exact ⟨_, hy.mono (principal_mono.mpr (image_preimage_subset _ _))⟩

theorem extent_iff :
    (∀ S : Set M.Space, ¬S.Countable → ∃ p, AccPt p (𝓟 S)) ↔
      ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  constructor
  · intro h S hs
    obtain ⟨p, hp⟩ := h (old '' S)
      (fun hc ↦ hs ((hc.preimage M.old_injective).mono (subset_preimage_image _ _)))
    cases p with
    | old x =>
      refine ⟨x, accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
      obtain ⟨V, hv, hx, hs⟩ := M.basis.mem_nhds_iff.mp hu
      obtain ⟨_, ⟨hy, y, hys, rfl⟩, hne⟩ := accPt_iff_nhds.mp hp _
        ((M.patch_open ⟨V, hv⟩ 0).mem_nhds (old_patch.mpr hx))
      exact ⟨y, ⟨hs (old_patch.mp hy), hys⟩, fun he ↦ hne (he ▸ rfl)⟩
    | added n =>
      obtain ⟨_, ⟨hy, y, -, rfl⟩, -⟩ := accPt_iff_nhds.mp hp _
        ((M.singleton_open n).mem_nhds rfl)
      cases mem_singleton_iff.mp hy
  intro h S hs
  refine M.accum_old S (h _ fun hc ↦ hs (((hc.image old).union (countable_range added)).mono ?_))
  rintro (x | n) hp
  · exact Or.inl ⟨x, hp, rfl⟩
  exact Or.inr (mem_range_self n)

theorem countably_compact_iff_hits [T2Space X] (hc : ∀ i : M.base, IsCompact i.val) :
    CountablyCompactSpace M.Space ↔ CountablyCompactSpace X ∧ Hits M.trace := by
  refine ⟨fun _ ↦ ⟨M.embedding.countablyCompactSpace, hits_of_pseudocompact inferInstance⟩, ?_⟩
  rintro ⟨hx, ht⟩
  apply countablyCompactSpace_of_limitPointCompact
  intro S hs
  by_cases h : (old ⁻¹' S).Infinite
  · exact M.accum_old S (limitPointCompact_of_countablyCompactSpace _ h)
  have hi : (added ⁻¹' S).Infinite := by
    intro hf
    apply hs
    refine ((((not_infinite.mp h).image old).union (hf.image added))).subset ?_
    rintro (x | n) hp
    · exact Or.inl ⟨x, hp, rfl⟩
    exact Or.inr ⟨n, hp, rfl⟩
  obtain ⟨i, hit⟩ := ht _ hi
  have ha := hit.image (f := added (M := M)) (fun _ _ _ _ he ↦ Space.added.inj he)
  obtain ⟨p, _, hp⟩ := ha.exists_accPt_of_subset_isCompact (compact_patch (hc i) 0) (by
    rintro _ ⟨n, hn, rfl⟩
    exact added_patch.mpr ⟨hn.2, Nat.zero_le n⟩)
  refine ⟨p, hp.mono (principal_mono.mpr ?_)⟩
  rintro _ ⟨n, hn, rfl⟩
  exact hn.1

end TopologyByExample.MooreTraces.Data
