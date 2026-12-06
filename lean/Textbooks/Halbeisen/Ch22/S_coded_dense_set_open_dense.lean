/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.coded_dense_set_open_dense: the coded dense set of an open dense set is open dense

The item says that, for an open dense set `𝒪` of the Baire space, the set `𝒟(𝒪)` of Cohen conditions
whose basic open sets lie inside `𝒪` is an open dense subset of Cohen forcing `⋃_n ⁿω`. The glossary
defines `codedDense` for every set of reals, so the hypotheses that the book's `𝒪` is open and dense are
restored explicitly as `IsBaireOpen 𝒪` and `IsDenseSet 𝒪`. The conclusion uses the glossary's
`IsOpenDense` (an upward closed cofinal set, the Chapter 14 and 15 reading of open dense in a forcing poset).
No degenerate-case hypothesis is needed.

The proof is the book's, which it calls obvious. Upward closure holds because a longer condition has a
smaller basic open set. Cofinality: given a condition `p`, the basic open set of `p` meets `𝒪`, so some
point `f` of it lies in `𝒪`; writing `𝒪` as a union of basic open sets, `f` lies in one of them, `O_{s'}`
say, with `O_{s'} ⊆ 𝒪`. Taking the first `max(|p|, |s'|)` values of `f` gives a condition that extends `p`
and whose basic open set lies inside `O_{s'}`, hence inside `𝒪`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- A finite sequence that is an initial segment of `f` is a prefix of each longer initial piece of `f`. -/
private theorem prefix_map_range_of_initialSegmentOf (p : List ℕ) (f : ℕ → ℕ)
    (hf : InitialSegmentOf p f) (N : ℕ) (hN : p.length ≤ N) :
    p <+: List.map f (List.range N) := by
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp [min_eq_left hN]
  · intro i h1 h2
    have hi : i < p.length := by simpa using h1
    have hfi := hf i hi
    rw [List.getD_eq_getElem _ _ hi] at hfi
    simp [List.getElem_take, List.getElem_map, List.getElem_range, hfi]

/-- The values of `f` on the first `N` places, read as a finite sequence, give `f` restricted there. -/
private theorem getD_map_range (f : ℕ → ℕ) (N i : ℕ) (hi : i < N) :
    (List.map f (List.range N)).getD i 0 = f i := by
  simp [List.getD_eq_getElem?_getD, hi]

/-- Halbeisen 22.S.coded_dense_set_open_dense. If a set of reals is open and dense in the Baire space, then
the Cohen conditions whose basic open sets lie inside it form an open dense set of Cohen forcing. -/
theorem isOpenDense_codedDense_of_isBaireOpen_of_isDenseSet {𝒪 : Set (ℕ → ℕ)}
    (hopen : IsBaireOpen 𝒪) (hdense : IsDenseSet 𝒪) :
    IsOpenDense (codedDense 𝒪) := by
  obtain ⟨𝒮, h𝒮⟩ := hopen
  refine ⟨?_, ?_⟩
  · intro p q hpq hp
    exact (mem_codedDense_iff 𝒪 q).2
      ((baireBasicOpen_subset_of_prefix ((cohen_le_iff p q).1 hpq)).trans ((mem_codedDense_iff 𝒪 p).1 hp))
  · intro p
    obtain ⟨f, hf𝒪, hfp⟩ := hdense (baireBasicOpen p.toList) (isOpen_baireBasicOpen _)
      ⟨fun i => p.toList.getD i 0, fun i _ => rfl⟩
    rw [h𝒮] at hf𝒪
    obtain ⟨s', hs'𝒮, hfs'⟩ := Set.mem_iUnion₂.1 hf𝒪
    set N : ℕ := max p.toList.length s'.length with hN
    refine ⟨CohenSeqForcing.ofList (List.map f (List.range N)), ?_, ?_⟩
    · rw [mem_codedDense_iff]
      show baireBasicOpen (List.map f (List.range N)) ⊆ 𝒪
      intro g hg
      rw [h𝒮]
      refine Set.mem_iUnion₂.2 ⟨s', hs'𝒮, ?_⟩
      intro i hi
      have hiN : i < N := by
        have : s'.length ≤ N := le_max_right _ _
        omega
      have h1 := hg i (by simp; omega)
      rw [getD_map_range f N i hiN] at h1
      rw [h1]
      exact hfs' i hi
    · rw [cohen_le_iff]
      exact prefix_map_range_of_initialSegmentOf p.toList f hfp N (le_max_left _ _)

end Halbeisen
