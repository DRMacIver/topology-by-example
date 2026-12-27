/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedMatching
public import TopologyByExample.Theorems.PolarizedHits
public import TopologyByExample.Theorems.PolarizedSufficient
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Single ω-selections give polarized partitions

Choose one open set witnessing success in many distinct blocks.
Matching gives a split on the indices of these blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X]

private def multiple (M : ℕ → Set (Set X)) (i : ℕ) : Set (Set X) :=
  {w | IsOpen w ∧ w ≠ univ ∧ ∃ T : Finset ℕ, 2 * i + 2 ≤ T.card ∧ ↑T ⊆ hits M w}

private theorem legal_multiple (M : ℕ → Set (Set X)) (hf : ∀ n, (M n).Finite)
    (hl : Legal .omega (⋃ n, M n)) (i : ℕ) : Legal .omega (multiple M i) := by
  refine legal_of (fun _ h ↦ h.1) (fun he ↦ he.2.1 rfl) ?_
  intro F hF
  obtain ⟨T, hs, he⟩ := (hits_infinite hf hl hF).exists_subset_card_eq (2 * i + 2)
  choose! u hu hU using fun n (hn : n ∈ T) ↦
    show ∃ u ∈ M n, F ⊆ u from hs hn
  let w := ⋂ n ∈ T, u n
  have hw (n) (hn : n ∈ T) : w ⊆ u n := iInter₂_subset n hn
  refine ⟨w, ⟨?_, ?_, T, he.ge, fun n hn ↦ ⟨_, hu n hn, hw n hn⟩⟩, subset_iInter₂ hU⟩
  · exact T.finite_toSet.isOpen_biInter fun n hn ↦
      hl.2.1 _ (mem_iUnion.mpr ⟨n, hu n hn⟩)
  · intro he'
    obtain ⟨n, hn⟩ := Finset.card_pos.mp (show 0 < T.card by omega)
    have hn' := eq_univ_of_univ_subset (he'.symm.subset.trans (hw _ hn))
    exact (legal_iff.mp hl).1.not_univ (mem_iUnion.mpr ⟨n, hn' ▸ hu n hn⟩)

/-- Single ω-selections suffice to split a sequence of finite blocks. -/
theorem splits_of_single (h : Wins .omega .one .sequence X) : Splits X := by
  intro M hf hl
  obtain ⟨V, -, hv⟩ := h.out
  obtain ⟨ha, hc⟩ := hv _ (legal_multiple M hf hl)
  have aux (i) : ∃ w ∈ multiple M i, V (multiple M) i = {w} := by
    obtain ⟨w, he⟩ := (ha i).2
    exact ⟨w, (ha i).1 (he.symm ▸ mem_singleton w), he⟩
  choose w hw he using aux
  choose T ht hs using fun i ↦ (hw i).2.2
  obtain ⟨I, hi⟩ := matching T ht
  have cover (J : Set ℕ) (hj : ∀ i, ∃ n ∈ J, n ∈ T i) :
      Covers .omega (⋃ n ∈ J, M n) := by
    apply (covers_iff_hits M J).mpr
    intro F hF
    obtain ⟨v, hv', hFv⟩ := hc F hF
    obtain ⟨i, hvi⟩ := mem_iUnion.mp hv'
    obtain ⟨n, hn, hn'⟩ := hj i
    have hvw : v = w i := (he i).subset hvi
    exact ⟨n, hn, hits_anti (hvw ▸ hFv) (hs i hn')⟩
  exact ⟨I, cover _ (fun i ↦ (hi i).1), cover _ (fun i ↦ (hi i).2)⟩

/-- The single-selection principle for ω-covers implies the polarized
partition relation. -/
theorem of_single (h : Wins .omega .one .sequence X) : Polarized X :=
  sufficient h.finite (splits_of_single h)

end TopologyByExample.PolarizedCovers
