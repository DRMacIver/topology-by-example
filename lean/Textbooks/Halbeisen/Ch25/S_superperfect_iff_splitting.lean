/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch25

/-!
# Halbeisen 25.S.superperfect_iff_splitting: superperfect trees via splitting nodes

This file states the characterisation of superperfect trees by splitting nodes from Chapter 25. A tree of
finite sequences of natural numbers is superperfect exactly when every node of the tree is an initial
segment of some splitting node of the tree. The statement is about an arbitrary tree, so the splitting
nodes `split(T)` are taken for every tree, as in the glossary; `IsSuperperfect T` is not assumed. The
glossary notions `IsSuperperfect`, `splitNodes` and the initial-segment relation `List.IsPrefix` are used
as defined there. No hypothesis is added and no condition is dropped. The chapter's other claims (the
definitions of `split_k(T)` and of Miller forcing, and the statements about `M̃` and `D_f`) are not part
of this item and are not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 25.S.superperfect_iff_splitting. A tree is superperfect if and only if each of its nodes
is an initial segment of a splitting node of the tree. -/
theorem superperfect_iff_forall_exists_splitting_extension (T : Descriptive.tree ℕ) :
    IsSuperperfect T ↔ ∀ s ∈ T, ∃ t ∈ splitNodes T, List.IsPrefix s t := by
  unfold IsSuperperfect
  constructor
  · intro h s hs
    obtain ⟨t, ht, hst, hcard⟩ := h s hs
    exact ⟨t, (mem_splitNodes_iff T t).mpr ⟨ht, hcard⟩, hst⟩
  · intro h s hs
    obtain ⟨t, hts, hst⟩ := h s hs
    obtain ⟨ht, hcard⟩ := (mem_splitNodes_iff T t).mp hts
    exact ⟨t, ht, hst, hcard⟩

end Halbeisen
