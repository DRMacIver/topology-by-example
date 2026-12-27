/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5Restoration

/-!
# Passing from linked subcandidates to arbitrary connected sets

After passing to a subcandidate, any two nondegenerate connected subsets
with disjoint traces on the marked set share a dispersion point.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Restoration

/-- If every pair of good subspaces meets on a countable marked set, one can
restrict so that a pair of nondegenerate connected subsets with disjoint marked
traces has a common dispersion point. -/
theorem marked_pairs {X : Type} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
    {Y T : Set X} (hg : Good Y) (hc : T.Countable)
    (hl : ∀ A B : Set X, A ⊆ Y → B ⊆ Y → Good A → Good B → (A ∩ B ∩ T).Nonempty) :
    ∃ W : Set X, W ⊆ Y ∧ Good W ∧
      ∀ A B : Set X, A ⊆ W → B ⊆ W → IsPreconnected A → IsPreconnected B →
        A.Nontrivial → B.Nontrivial → ¬(A ∩ B ∩ T).Nonempty →
        ∃ p : X, p ∈ A ∧ p ∈ B ∧
          IsTotallyDisconnected (A \ {p}) ∧ IsTotallyDisconnected (B \ {p}) := by
  classical
  have extract {V A : Set X} (hV : Good V) (hAV : A ⊆ V) (h : ¬Conj5Restoration.Small A) :
      ∃ G : Set X, G ⊆ V ∧ Good G ∧ G ∩ T ⊆ A := by
    have hsub : A ⊆ V \ (T \ A) := fun x hx ↦ ⟨hAV hx, fun hn ↦ hn.2 hx⟩
    have hgd : IsGδ (V \ (T \ A)) := hV.1.inter (hc.mono sdiff_subset).isGδ_compl
    obtain ⟨G, hG, hGg⟩ := exists_good_component hgd (fun hs ↦ h (hs.mono hsub))
    refine ⟨G, hG.trans sdiff_subset, hGg, fun x hx ↦ ?_⟩
    by_contra hxa
    exact (hG hx.1).2 ⟨hx.2, hxa⟩
  have union_center {A B : Set X} (hAc : IsPreconnected A) (hBc : IsPreconnected B)
      (hAn : A.Nontrivial) (hBn : B.Nontrivial) (hh : Conj5Restoration.Small (A ∪ B)) :
      ∃ p : X, p ∈ A ∧ p ∈ B ∧
        IsTotallyDisconnected (A \ {p}) ∧ IsTotallyDisconnected (B \ {p}) := by
    have hU := hAc.union' (nonempty_inter_of_preconnected_nontrivial hAc hBc hAn hBn) hBc
    obtain ⟨p, _, hp⟩ := (hasDispersionPoint_iff_exists hU).mp
      (hasDispersionPoint_of_small hU (hAn.mono subset_union_left) hh)
    exact ⟨p, dispersionPoint_mem_of_nontrivial hp subset_union_left hAc hAn,
      dispersionPoint_mem_of_nontrivial hp subset_union_right hBc hBn,
      totallyDisconnected_mono hp (sdiff_subset_sdiff_left subset_union_left),
      totallyDisconnected_mono hp (sdiff_subset_sdiff_left subset_union_right)⟩
  let Strong (W : Set X) := ∀ A B : Set X, A ⊆ W → B ⊆ W →
    IsPreconnected A → A.Nontrivial → Good B → (A ∩ B ∩ T).Nonempty
  have restrict : ∃ W : Set X, W ⊆ Y ∧ Good W ∧ Strong W := by
    by_cases h : Strong Y
    · exact ⟨Y, subset_rfl, hg, h⟩
    dsimp only [Strong] at h
    push Not at h
    obtain ⟨A, B, hAY, hBY, hAc, hAn, hBg, hmiss⟩ := h
    have hAs : Conj5Restoration.Small A := by
      by_contra hAs
      obtain ⟨G, hGY, hGg, hGA⟩ := extract hg hAY hAs
      obtain ⟨x, ⟨hxG, hxB⟩, hxT⟩ := hl G B hGY hBY hGg hBg
      have hx : x ∈ A ∩ B ∩ T := ⟨⟨hGA ⟨hxG, hxT⟩, hxB⟩, hxT⟩
      rwa [hmiss] at hx
    obtain ⟨p, hpA, hp⟩ := (hasDispersionPoint_iff_exists hAc).mp
      (hasDispersionPoint_of_small hAc hAn hAs)
    refine ⟨B \ {p}, sdiff_subset.trans hBY, hBg.diff_finite (finite_singleton p), ?_⟩
    intro C D hC hD hCc hCn hDg
    have hUn : ¬Conj5Restoration.Small (A ∪ C) := by
      intro hU
      obtain ⟨q, hqA, hqC, hq, _⟩ := union_center hAc hCc hAn hCn hU
      exact (hC hqC).2 (dispersionPoint_unique_in hAc hAn hpA hqA hp hq).symm
    obtain ⟨G, hGY, hGg, hGU⟩ := extract hg
      (union_subset hAY (hC.trans (sdiff_subset.trans hBY))) hUn
    obtain ⟨x, ⟨hxG, hxD⟩, hxT⟩ := hl G D hGY (hD.trans (sdiff_subset.trans hBY)) hGg hDg
    rcases hGU ⟨hxG, hxT⟩ with hxA | hxC
    · have hx : x ∈ A ∩ B ∩ T := ⟨⟨hxA, (hD hxD).1⟩, hxT⟩
      rw [hmiss] at hx
      exact hx.elim
    · exact ⟨x, ⟨hxC, hxD⟩, hxT⟩
  obtain ⟨W, hWY, hWg, hW⟩ := restrict
  refine ⟨W, hWY, hWg, ?_⟩
  have small {A B : Set X} (hA : A ⊆ W) (hB : B ⊆ W) (hAc : IsPreconnected A)
      (hAn : A.Nontrivial) (hmiss : ¬(A ∩ B ∩ T).Nonempty) : Conj5Restoration.Small B := by
    by_contra hn
    obtain ⟨G, hG, hGg, hGB⟩ := extract hWg hB hn
    obtain ⟨x, ⟨hxA, hxG⟩, hxT⟩ := hW A G hA hG hAc hAn hGg
    exact hmiss ⟨x, ⟨hxA, hGB ⟨hxG, hxT⟩⟩, hxT⟩
  intro A B hA hB hAc hBc hAn hBn hmiss
  have hAs := small hB hA hBc hBn (by
    rintro ⟨x, ⟨hxB, hxA⟩, hxT⟩
    exact hmiss ⟨x, ⟨hxA, hxB⟩, hxT⟩)
  have hBs := small hA hB hAc hAn hmiss
  have hAd := hasDispersionPoint_of_small hAc hAn hAs
  obtain ⟨p, hpA, hp⟩ := (hasDispersionPoint_iff_exists hAc).mp hAd
  obtain ⟨q, hqB, hq⟩ := (hasDispersionPoint_iff_exists hBc).mp
    (hasDispersionPoint_of_small hBc hBn hBs)
  have he : p = q := by
    by_contra hpq
    obtain ⟨r, _, U, V, hU, hV, hUn, hVn, hUc, hVc, hUV⟩ :=
      exists_preconnected_pair_in_of_hasDispersionPoint hAc hAn hAd
    have hUn' : ¬Conj5Restoration.Small (U ∪ B) := by
      intro hUs
      obtain ⟨s, hsU, hsB, hs, hs'⟩ := union_center hUc hBc hUn hBn hUs
      have hpU := dispersionPoint_mem_of_nontrivial hp hU hUc hUn
      exact hpq ((dispersionPoint_unique_in hUc hUn hpU hsU
        (totallyDisconnected_mono hp (sdiff_subset_sdiff_left hU)) hs).trans
          (dispersionPoint_unique_in hBc hBn hsB hqB hs' hq))
    obtain ⟨G, hG, hGg, hGU⟩ := extract hWg (union_subset (hU.trans hA) hB) hUn'
    obtain ⟨x, ⟨hxV, hxG⟩, hxT⟩ := hW V (G \ {r}) (hV.trans hA) (sdiff_subset.trans hG)
      hVc hVn (hGg.diff_finite (finite_singleton r))
    rcases hGU ⟨hxG.1, hxT⟩ with hxU | hxB
    · exact hxG.2 (hUV ▸ (show x ∈ U ∩ V from ⟨hxU, hxV⟩))
    · exact hmiss ⟨x, ⟨hV hxV, hxB⟩, hxT⟩
  exact ⟨p, hpA, he.symm ▸ hqB, hp, he.symm ▸ hq⟩

end TopologyByExample.Conj5Bridge
