/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.3: open subsets of the Ellentuck space are completely Ramsey

Item 10.3 has one claim: every open subset of `[ω]^ω`, open for the Ellentuck topology, is completely
Ramsey. The statement is one theorem. "Open" means that the set `ellentuckSet O` is open in the glossary's
`EllentuckSpace`, and "completely Ramsey" is the glossary's `IsCompletelyRamsey`. The book's standing
restriction `O ⊆ [ω]^ω` is restored as an explicit hypothesis, because the glossary predicate accepts any
family of sets (see the dropped-notions list of Chapter 10). The proof is not yet written, and the
item's proof sketch (the good, bad, ugly and completely ugly sets) is not formalized here. Nothing is
cited, assumed or deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.3. An open subset of the Ellentuck space `[ω]^ω`, contained in `[ω]^ω`, is completely
Ramsey. -/
theorem ellentuck_open_isCompletelyRamsey (O : Set (Set ℕ)) (hO : O ⊆ infSubsets (univ : Set ℕ))
    (hopen : IsOpen (ellentuckSet O)) : IsCompletelyRamsey O := by
  sorry

end Halbeisen
