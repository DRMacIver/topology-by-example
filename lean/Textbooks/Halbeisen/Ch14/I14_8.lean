/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.8: a P-point that is not a Q-point under MA(σ-centred)

The item assumes MA(σ-centred) and asserts the existence of an ultrafilter on ω, all of whose members
are infinite, that has the P-point property and fails the Q-point property. The ultrafilter is `Ultrafilter ℕ`; the condition
that its members are infinite is the book's inclusion of the ultrafilter in `[ω]^ω`, stated through
`infSubsets`. The P-point and Q-point notions are the glossary definitions of Chapter 11. The
hypothesis MA(σ-centred) is the glossary proposition `MAProp` applied to σ-centredness.

The statement is the single existential claim of the proposition; its proof is deferred to a later
stage. No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

open Set

/-- Halbeisen 14.8. Assuming MA(σ-centred), there is an ultrafilter `U` on ω with every member infinite,
which is a P-point and is not a Q-point. -/
theorem exists_ppoint_not_qpoint_ultrafilter
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    ∃ U : Ultrafilter ℕ, (∀ x ∈ U, x ∈ infSubsets (Set.univ : Set ℕ)) ∧
      IsPPointUltrafilter U ∧ ¬ IsQPointUltrafilter U := by
  sorry

end Halbeisen
