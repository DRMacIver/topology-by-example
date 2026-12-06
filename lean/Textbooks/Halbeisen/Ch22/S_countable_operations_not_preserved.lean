/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.countable_operations_not_preserved: countable intersections and unions

This item notes that, in the Baire space, a countable intersection of open sets need not be open and a
countable union of closed sets need not be closed. Each claim is stated as an existence statement: there is
a countable family of open sets whose intersection is not open, and there is a countable family of closed
sets whose union is not closed. The book gives a specific example for both, the set `C_0` of eventually
constant functions, which is a countable union of closed sets (its pieces) whose complement is a countable
intersection of open sets. The local definitions below name that example, and the theorems about them state
the witnessing families explicitly; the two existence statements are derived from those witnesses.

Here "countable" is `Set.Countable` (finite or countably infinite), and the families are taken as sets of
open (respectively closed) subsets of the Baire space `ℕ → ℕ`, with the glossary notions `IsBaireOpen` and
`IsBaireClosed`. The two existence statements are the negations of the corresponding universal claims.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 22.S.countable_operations_not_preserved (the pieces of the example `C_0`). The functions that
are constant on the tail `{i | n ≤ i}`. new. -/
def eventuallyConstantPiece (n : ℕ) : Set (ℕ → ℕ) :=
  {f | ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

-- LOCAL DEF
/-- Halbeisen 22.S.countable_operations_not_preserved (the example `C_0` of eventually constant functions).
The functions that are constant on some tail `{i | n ≤ i}`. new. -/
def eventuallyConstantC0 : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

/-- Halbeisen 22.S.countable_operations_not_preserved (the witness for the closed family claim). The set
`C_0` is the union of the countably many closed pieces `eventuallyConstantPiece n`, and that union is not
closed in the Baire space. new. -/
theorem c0_witnesses_closed_family :
    (Set.range eventuallyConstantPiece).Countable ∧
      (∀ A ∈ Set.range eventuallyConstantPiece, IsBaireClosed A) ∧
      eventuallyConstantC0 = ⋃₀ (Set.range eventuallyConstantPiece) ∧
      ¬ IsBaireClosed (⋃₀ (Set.range eventuallyConstantPiece)) := by
  sorry

/-- Halbeisen 22.S.countable_operations_not_preserved (the witness for the open family claim). The
complements of the pieces `eventuallyConstantPiece n` are countably many open sets whose intersection is the
complement of `C_0`, and that intersection is not open in the Baire space. new. -/
theorem c0_witnesses_open_family :
    (Set.range fun n : ℕ => (eventuallyConstantPiece n)ᶜ).Countable ∧
      (∀ U ∈ Set.range fun n : ℕ => (eventuallyConstantPiece n)ᶜ, IsBaireOpen U) ∧
      eventuallyConstantC0ᶜ = ⋂₀ (Set.range fun n : ℕ => (eventuallyConstantPiece n)ᶜ) ∧
      ¬ IsBaireOpen (⋂₀ (Set.range fun n : ℕ => (eventuallyConstantPiece n)ᶜ)) := by
  sorry

/-- Halbeisen 22.S.countable_operations_not_preserved. In the Baire space there is a countable family of
open sets whose intersection is not open. The witness is the family of complements of the pieces of `C_0`
(see `c0_witnesses_open_family`). -/
theorem exists_countable_open_family_not_open :
    ∃ 𝒰 : Set (Set (ℕ → ℕ)), 𝒰.Countable ∧ (∀ U ∈ 𝒰, IsBaireOpen U) ∧ ¬ IsBaireOpen (⋂₀ 𝒰) := by
  sorry

/-- Halbeisen 22.S.countable_operations_not_preserved. In the Baire space there is a countable family of
closed sets whose union is not closed. The witness is the family of pieces of `C_0` (see
`c0_witnesses_closed_family`). -/
theorem exists_countable_closed_family_not_closed :
    ∃ 𝒜 : Set (Set (ℕ → ℕ)), 𝒜.Countable ∧ (∀ A ∈ 𝒜, IsBaireClosed A) ∧ ¬ IsBaireClosed (⋃₀ 𝒜) := by
  sorry

end Halbeisen
