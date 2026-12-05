/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.generalisation_1_fails: a two-colouring of two-block partitions

The item states that the partition form of Ramsey's theorem (Generalisation 1) fails, and that a
counterexample already exists for two blocks. The statement here is the case `n = 2` only: there is a
two-colouring of the two-block partitions of `ω` such that, for every infinite partition `X`, the
two-block partitions coarser than `X` realise both colours. The two-block partitions are `omegaNBlocks 2`,
the sets `(X)^2` are `xNBlocks X 2`, and the colours are `Fin 2`. A colouring is a total function on
`Set (Set ℕ)`, and only its values on `omegaNBlocks 2` matter. The item gives no explicit colouring (its
construction is by transfinite recursion), so the statement is existential. The general failure of
Generalisation 1 (item 12.S.generalisation_1, which has no formal content of its own) is not stated.
Dichromatic is unfolded as "both colours occur"; the glossary has no entry for it.

Not formalized: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.generalisation_1_fails. There is a two-colouring of the two-block partitions of `ω` such
that every infinite partition `X` has two-block coarsenings of both colours. -/
theorem exists_two_colouring_both_colours_in_xNBlocks :
    ∃ π : Set (Set ℕ) → Fin 2, ∀ X ∈ omegaInfPartitions,
      ∃ Y0 ∈ xNBlocks X 2, ∃ Y1 ∈ xNBlocks X 2, π Y0 = 0 ∧ π Y1 = 1 := by
  sorry

end Halbeisen
