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

/-- Halbeisen 22.S.every_open_dense_is_coded. Every open dense subset of the Baire space is coded by a dense set
of Cohen conditions, whose associated open set it is. -/
theorem every_open_dense_is_coded (𝒪 : Set (ℕ → ℕ)) (hopen : IsBaireOpen 𝒪) (hdense : IsDenseSet 𝒪) :
    ∃ D : Set CohenSeqForcing, IsCodeOfOpenDense D 𝒪 := by
  sorry

end Halbeisen
