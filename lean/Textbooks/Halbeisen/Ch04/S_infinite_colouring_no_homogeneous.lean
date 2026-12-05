/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.infinite_colouring_no_homogeneous: a two-colouring of the infinite subsets of ω with no infinite homogeneous set

This unnumbered example of the overture gives, in the presence of the Axiom of Choice, a two-colouring
of the infinite subsets of `ω` such that no infinite set has all of its infinite subsets of one colour.
The claim is formalized as a single theorem. The colouring is a total function `Set ℕ → Fin 2`, and the
statement mentions only its values on the infinite subsets of `ω`, through the glossary's `infSubsets`.
The book's background hypothesis, the Axiom of Choice, needs no explicit assumption here: the logic of
Lean is classical and includes the choice principle, so the theorem is stated without any hypothesis.
No degenerate-case hypothesis is added. The book's proof, an equivalence relation of finite symmetric
difference together with a choice of representatives, is not formalized; the proof is deferred to the
proof stage.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.infinite_colouring_no_homogeneous. There is a two-colouring of the infinite subsets of
`ω` such that for no infinite `x ⊆ ω` are all infinite subsets of `x` given the same colour. -/
theorem exists_colouring_no_infinite_homogeneous :
    ∃ π : Set ℕ → Fin 2, ∀ x : Set ℕ, x.Infinite → ¬ ∃ c : Fin 2, ∀ y ∈ infSubsets x, π y = c := by
  sorry

end Halbeisen
