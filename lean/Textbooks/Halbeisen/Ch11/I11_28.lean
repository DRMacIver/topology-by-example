/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.28: Rudin–Keisler reducibility and the Maiden's composed game

Let `U` be a Ramsey ultrafilter and `V` a P-point. The item says that `U` lies below `V` in the Rudin–Keisler
order exactly when the Maiden has a winning strategy in the composed game `G^U_V`, the game in which the Maiden
alternately offers sets from `U` and from `V` and Death answers with finite sets inside them. The Lean statement
is one biconditional, using the glossary predicates `RudinKeislerLE`, `IsRamseyUltrafilter`, `IsPPointUltrafilter`,
`composedLegal`, `composedDeathLegal`, `composedDeathWins` and `IsWinningStrategy`; the families of the game are
the sets of the two ultrafilters, `(U : Filter ℕ).sets` and `(V : Filter ℕ).sets`.

The composed game drops the freeness of its two families (glossary notion `composedLegal`, DECISIONS S7). The
book takes them free, so the freeness of `U` and `V` is restored as explicit conjuncts on the game side of the
biconditional. Both are consequences of the hypotheses, since a Ramsey ultrafilter and a P-point are free.

The proof is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.28. For a Ramsey ultrafilter `U` and a P-point `V`, `U ≤_RK V` holds exactly when the Maiden
has a winning strategy in the composed game `G^U_V`. -/
theorem rudinKeisler_le_iff_maiden_wins_composed (U V : Ultrafilter ℕ)
    (hU : IsRamseyUltrafilter U) (hV : IsPPointUltrafilter V) :
    RudinKeislerLE U V ↔
      (IsFreeFamily (U : Filter ℕ).sets ∧ IsFreeFamily (V : Filter ℕ).sets ∧
        ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ),
          IsWinningStrategy composedDeathLegal
            (composedLegal (U : Filter ℕ).sets (V : Filter ℕ).sets)
            (composedDeathWins (U : Filter ℕ).sets (V : Filter ℕ).sets) σ) := by
  sorry

end Halbeisen
