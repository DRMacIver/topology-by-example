/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.no_infinite_all_sizes_homogeneous: no infinite set is homogeneous for every size

This unnumbered passage of the overture asks whether some infinite set is homogeneous for every
`n` at once, for a two-colouring of the finite subsets of `ω`, and answers no. The explicit colouring
gives a non-empty finite set the colour red (0) when it is large and blue (1) otherwise. For an
infinite `I` with least element `n`, the `(n + 1)`-element subsets of `I` take both colours. The
book leaves this verification to the reader; it is formalized here as a claim of the item. The
colouring is the local construction `redBlueColouring`, a total function on `Finset ℕ`. The empty
set, which the book does not colour, is given blue; this is harmless, since the emptiness of the set
makes it non-large.

The claim that no infinite set is homogeneous for all sizes at once is stated as a corollary of the
dichromatic claim. No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
open Classical in
/-- Halbeisen 4.S.no_infinite_all_sizes_homogeneous (local construction). The two-colouring of the
finite subsets of `ω` used in the passage: a set is red (`0`) when it is large, and blue (`1`)
otherwise. Only its values on non-empty finite sets are described by the book. new. -/
noncomputable def redBlueColouring (x : Finset ℕ) : Fin 2 :=
  if IsLarge (x : Set ℕ) then 0 else 1

/-- Halbeisen 4.S.no_infinite_all_sizes_homogeneous. For an infinite `I ⊆ ω` whose least element is
`n`, the `(n + 1)`-element subsets of `I` receive both colours under `redBlueColouring`. -/
theorem dichromatic_finSubsets_succ_of_isLeast (I : Set ℕ) (hI : I.Infinite) (n : ℕ)
    (hn : IsLeast I n) :
    ∃ x ∈ finSubsets I (n + 1), ∃ y ∈ finSubsets I (n + 1),
      redBlueColouring x ≠ redBlueColouring y := by
  sorry

/-- Halbeisen 4.S.no_infinite_all_sizes_homogeneous. No infinite `I ⊆ ω` is homogeneous for
`redBlueColouring` on all of its `n`-element subsets, for every `n ∈ ω` at once. -/
theorem not_exists_infinite_all_sizes_homogeneous :
    ¬ ∃ I : Set ℕ, I.Infinite ∧ ∀ m : ℕ, IsHomogeneous redBlueColouring m I := by
  sorry

end Halbeisen
