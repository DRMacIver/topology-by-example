/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Restrict
public import TopologyByExample.Theorems.ConnectedCuts.Conj5RestorationNormalization

/-!
# Keeping a Polish biconnected subspace without a dispersion point

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set
open TopologicalSpace Conj5Restoration

variable {X : Type*} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]

/-- If every small deletion from the target leaves a candidate, some
countable positive deletion from the same target leaves a candidate. -/
theorem Ideal.exists_good (I : Ideal X) {S A : Set X} (ha : A ⊆ S) (hA : ¬I.small A)
    (h : ∀ D ⊆ A, I.small D → Good (S \ D)) :
    ∃ B ⊆ A, B.Countable ∧ ¬I.small B ∧ Good (S \ B) := by
  have hs : Good S := by simpa using h ∅ (empty_subset _) (I.finite finite_empty)
  obtain ⟨L, hl, R, hr, hlp, hrp, hdis⟩ := I.split hA
  obtain ⟨U, hu, huc, hup, hy⟩ :=
    I.exists_preconnected_sdiff (hl.trans ha) hlp fun D hd hi ↦ (h D (hd.trans hl) hi).2.1
  -- The reserved positive part keeps the first complement infinite.
  have hyi : (S \ U).Infinite :=
    (show R.Infinite from fun hf ↦ hrp (I.finite hf)).mono
      (fun _ hx ↦ ⟨ha (hr hx), fun hx' ↦ disjoint_left.mp hdis (hu hx') hx⟩)
  by_cases hsm : Small (S \ U)
  swap
  · exact ⟨U, hu.trans hl, huc, hup, hs.1.inter huc.isGδ_compl, hy, hsm⟩
  obtain ⟨p, hp, htd⟩ := (hasDispersionPoint_iff_exists hy).mp
    (hasDispersionPoint_of_small hy hyi.nontrivial hsm)
  -- Puncture at the only possible dispersion point and thin the deletion again.
  have hui : U ⊆ S \ {p} := fun x hx ↦
    ⟨ha (hl (hu hx)), fun he ↦ hp.2 ((mem_singleton_iff.mp he : x = p) ▸ hx)⟩
  obtain ⟨B, hb, hbc, hbp, hz⟩ := I.exists_preconnected_sdiff hui hup (by
    intro D hd hi
    rw [Set.sdiff_sdiff_comm]
    exact ((h D (hd.trans (hu.trans hl)) hi).diff_finite (finite_singleton p)).2.1)
  rw [Set.sdiff_sdiff_comm] at hz
  have hsub : S \ U ⊆ S \ B := sdiff_subset_sdiff_right hb
  have hn := hyi.sdiff (finite_singleton p)
  have hsub' : (S \ U) \ {p} ⊆ (S \ B) \ {p} := sdiff_subset_sdiff_left hsub
  have hc : IsPreconnected (S \ B) := by
    have he : S \ B = (S \ U) ∪ ((S \ B) \ {p}) := by grind
    rw [he]
    obtain ⟨x, hx⟩ := hn.nonempty
    exact IsPreconnected.union' ⟨x, hx.1, hsub' hx⟩ hy hz
  refine ⟨B, hb.trans (hu.trans hl), hbc, hbp, hs.1.inter hbc.isGδ_compl, hc, fun hm ↦ ?_⟩
  obtain ⟨q, _, hq⟩ := (hasDispersionPoint_iff_exists hc).mp
    (hasDispersionPoint_of_small hc (hyi.nontrivial.mono hsub) hm)
  have hqy := dispersionPoint_mem_of_nontrivial hq hsub hy hyi.nontrivial
  have he := dispersionPoint_unique_in hy hyi.nontrivial hp hqy htd
    (totallyDisconnected_mono hq (sdiff_subset_sdiff_left hsub))
  subst q
  exact (hn.nontrivial.mono hsub').not_subsingleton (hq _ Subset.rfl hz)

end TopologyByExample.WeightedRemoval
