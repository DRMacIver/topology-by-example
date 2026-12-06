/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.open_closed_operations: closure of open and closed sets under operations

The item records, without proof, that open subsets of the Baire space are closed under arbitrary unions and
finite intersections, and that closed subsets are closed under arbitrary intersections and finite unions.
The open sets are `Halbeisen.IsBaireOpen` and the closed sets are `Halbeisen.IsBaireClosed`, both from the
Chapter 22 glossary. The arbitrary families are sets of subsets of `ℕ → ℕ`, and the finite families are
`Finset`s of such sets. The empty finite intersection is the whole space and the empty finite union is the
empty set, so both are covered by the statements; each is open or closed as the glossary requires.

Each of the four closure facts is stated as its own theorem. The book's "or equivalently" pair is the two
closed-set statements, which follow from the open-set ones by complementation. Nothing is listed as deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.open_closed_operations. An arbitrary union of open subsets of the Baire space is open. -/
theorem isBaireOpen_sUnion (𝒜 : Set (Set (ℕ → ℕ))) (h𝒜 : ∀ A ∈ 𝒜, IsBaireOpen A) :
    IsBaireOpen (⋃₀ 𝒜) := by
  sorry

/-- Halbeisen 22.S.open_closed_operations. A finite intersection of open subsets of the Baire space is open. -/
theorem isBaireOpen_finset_iInter (F : Finset (Set (ℕ → ℕ))) (hF : ∀ A ∈ F, IsBaireOpen A) :
    IsBaireOpen (⋂ A ∈ F, A) := by
  sorry

/-- Halbeisen 22.S.open_closed_operations. An arbitrary intersection of closed subsets of the Baire space is
closed. -/
theorem isBaireClosed_sInter (𝒜 : Set (Set (ℕ → ℕ))) (h𝒜 : ∀ A ∈ 𝒜, IsBaireClosed A) :
    IsBaireClosed (⋂₀ 𝒜) := by
  sorry

/-- Halbeisen 22.S.open_closed_operations. A finite union of closed subsets of the Baire space is closed. -/
theorem isBaireClosed_finset_biUnion (F : Finset (Set (ℕ → ℕ))) (hF : ∀ A ∈ F, IsBaireClosed A) :
    IsBaireClosed (⋃ A ∈ F, A) := by
  sorry

end Halbeisen
