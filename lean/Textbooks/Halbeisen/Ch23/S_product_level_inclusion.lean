/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch23

/-!
# Halbeisen 23.S.product_level_inclusion: levels of finite products of trees

The item is a remark following the definition of level `l` of a product `𝒯 = T_0 × … × T_{d-1}`, where each
`T_i` is a tree: every tuple at that level is a `d`-tuple of binary sequences of length `l`. In Lean the level is
`productTreeLevel T l`, and the set `(^l 2)^d` is the product over `Fin d` of the sets of binary sequences of
length `l`. The hypothesis that every factor is a tree is the book's standing condition on the factors. The
book fixes `d` positive; the inclusion holds for every `d`, so no positivity hypothesis is added. The book omits
the proof as obvious.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 23.S.product_level_inclusion. For a finite product `𝒯 = T_0 × … × T_{d-1}` of trees and a number
`l`, the level `𝒯(l)` is contained in `(^l 2)^d`, the set of `d`-tuples of binary sequences of length `l`. -/
theorem productTreeLevel_subset_pi_length {d : ℕ} (T : Fin d → Set (List (Fin 2)))
    (hT : ∀ i, IsTree (T i)) (l : ℕ) :
    productTreeLevel T l ⊆ Set.pi Set.univ (fun _ : Fin d => {t : List (Fin 2) | t.length = l}) := by
  -- The inclusion holds for arbitrary factors, so the tree hypotheses are not used.
  have _unused := hT
  intro s hs
  rw [mem_productTreeLevel_iff] at hs
  intro i _
  exact hs.2 i

end Halbeisen
