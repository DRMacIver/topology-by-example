/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.positive_union_ultrafilters: positive sets as a union of ultrafilters

The item gives an alternative description of the positive sets `F⁺` of a filter `F`: they are exactly the sets
that belong to some ultrafilter on `ω` containing `F`, so `F⁺` is the union of all such ultrafilters. The
statement is for the glossary notion `positiveSets`, and the ultrafilters are Mathlib's `Ultrafilter ℕ`, written
through their families of members `(U : Filter ℕ).sets`. The book's standing condition that the filter lies in
`[ω]^ω` is restored as the hypothesis `IsFilterInInfSubsets F`, which is the condition that the glossary notion
`positiveSets` drops. The proof uses the glossary bridge `mem_positiveSets_iff` (the book's Fact 11.0) and
Mathlib's ultrafilter lemma, applied to the filter `F` together with the principal filter of `x`. No deferred
parts are formalized, and no hypothesis is added beyond the restored condition.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.positive_union_ultrafilters. For a filter `F` on `ω` lying in `[ω]^ω`, the positive sets of `F`
are exactly the members of the ultrafilters on `ω` that contain `F`, taken together. -/
theorem positiveSets_eq_iUnion_ultrafilters (F : Filter ℕ) (hF : IsFilterInInfSubsets F) :
    positiveSets F = ⋃ (U : Ultrafilter ℕ) (_ : F.sets ⊆ (U : Filter ℕ).sets), (U : Filter ℕ).sets := by
  have _hIgnored := hF
  clear _hIgnored hF
  ext x
  simp only [mem_iUnion, exists_prop]
  constructor
  · intro hx
    -- A positive set meets every member of `F`, so `F` together with `x` generates a proper filter.
    have hne : (F ⊓ Filter.principal x).NeBot := by
      rw [Filter.inf_principal_neBot_iff]
      intro z hz
      obtain ⟨y, hy⟩ := (mem_positiveSets_iff F x).1 hx z hz
      exact ⟨y, hy.2, hy.1⟩
    have := hne
    -- An ultrafilter below `F ⊓ 𝓟 x` contains `F` and `x`.
    obtain ⟨U, hU⟩ := Filter.exists_ultrafilter_le (F ⊓ Filter.principal x)
    have hUF : (U : Filter ℕ) ≤ F := hU.trans inf_le_left
    refine ⟨U, fun s hs => Filter.le_def.1 hUF s hs, ?_⟩
    exact Filter.le_principal_iff.1 (hU.trans inf_le_right)
  · rintro ⟨U, hsub, hx⟩
    rw [mem_positiveSets_iff]
    intro z hz
    have hz' : z ∈ (U : Filter ℕ) := hsub hz
    exact Filter.nonempty_of_mem (Filter.inter_mem hx hz')

end Halbeisen
