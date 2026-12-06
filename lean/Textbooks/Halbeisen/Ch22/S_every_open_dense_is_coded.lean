/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.every_open_dense_is_coded: every open dense set of the Baire space has a dense code

The item states that every open dense subset `𝒪` of the Baire space `ℕ → ℕ` is the associated open set of some
dense set `D` of Cohen conditions, so that `D` is a code for `𝒪`. The statement is the glossary's
`IsCodeOfOpenDense`, which packages the two requirements: `D` is dense in Cohen forcing (Mathlib's `IsCofinal`
for the order of finite sequences) and `𝒪(D) = 𝒪`. The hypotheses that `𝒪` is open and dense in the Baire
space are the book's. Nothing in this item is deferred, and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A function extending a finite sequence `s` has `s` as an initial segment of every longer truncation. -/
private theorem initial_prefix_of_range_map {s : List ℕ} {f : ℕ → ℕ} (hf : InitialSegmentOf s f) {N : ℕ}
    (hN : s.length ≤ N) : s <+: (List.range N).map f := by
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp only [List.length_take, List.length_map, List.length_range]
    omega
  · intro n h1 h2
    simp only [List.getElem_take, List.getElem_map, List.getElem_range]
    rw [hf n h1, List.getD_eq_getElem _ _ h1]

/-- Halbeisen 22.S.every_open_dense_is_coded. Every open dense subset of the Baire space is coded by a dense set
of Cohen conditions, whose associated open set it is. -/
theorem every_open_dense_is_coded (𝒪 : Set (ℕ → ℕ)) (hopen : IsBaireOpen 𝒪) (hdense : IsDenseSet 𝒪) :
    ∃ D : Set CohenSeqForcing, IsCodeOfOpenDense D 𝒪 := by
  obtain ⟨𝒮, h𝒮⟩ := hopen
  refine ⟨codedDense 𝒪, ?_⟩
  unfold IsCodeOfOpenDense
  refine ⟨?_, ?_⟩
  · -- Density: every Cohen condition extends a coded one. Pick a point of `𝒪` inside its basic open set
    -- and truncate that point far enough to lie in a basic open set contained in `𝒪`.
    intro b
    have hOb : IsBaireOpen (baireBasicOpen b.toList) := ⟨{b.toList}, by simp⟩
    have hx : (fun i : ℕ => b.toList.getD i 0) ∈ baireBasicOpen b.toList := fun i _ => rfl
    obtain ⟨y, hy𝒪, hyb⟩ := (isBaireDense_iff 𝒪).1 hdense (baireBasicOpen b.toList) hOb ⟨_, hx⟩
    have hy' := hy𝒪
    rw [h𝒮] at hy'
    obtain ⟨t, ht, hyt⟩ := Set.mem_iUnion₂.1 hy'
    set N : ℕ := b.toList.length + t.length with hN
    refine ⟨CohenSeqForcing.ofList (List.map y (List.range N)), ?_, ?_⟩
    · show baireBasicOpen (List.map y (List.range N)) ⊆ 𝒪
      have ht_pre : t <+: List.map y (List.range N) := initial_prefix_of_range_map hyt (by omega)
      intro g hg
      have hgt : g ∈ baireBasicOpen t := baireBasicOpen_subset_of_prefix ht_pre hg
      rw [h𝒮]
      exact Set.mem_iUnion₂.2 ⟨t, ht, hgt⟩
    · exact (cohen_le_iff _ _).2 (initial_prefix_of_range_map hyb (by omega))
  · -- The associated set of the coded dense set is exactly `𝒪`.
    ext x
    constructor
    · intro hx
      obtain ⟨s, hs, hxs⟩ := Set.mem_iUnion₂.1 hx
      exact (mem_codedDense_iff 𝒪 s).1 hs hxs
    · intro hx
      have hx' := hx
      rw [h𝒮] at hx'
      obtain ⟨t, ht, hxt⟩ := Set.mem_iUnion₂.1 hx'
      refine Set.mem_iUnion₂.2 ⟨CohenSeqForcing.ofList t, ?_, hxt⟩
      rw [mem_codedDense_iff]
      intro g hg
      rw [h𝒮]
      exact Set.mem_iUnion₂.2 ⟨t, ht, hg⟩

end Halbeisen
