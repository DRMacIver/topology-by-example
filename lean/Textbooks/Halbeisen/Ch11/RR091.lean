/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen, Related Result 91: Another characterisation of Ramsey ultrafilters

This file states the claim of the Related Result: a free ultrafilter is Ramsey exactly when the Maiden has no
winning strategy in a certain game `G'_U`, in which the Maiden plays pairs (a number, a set) and Death plays sets.
The game is not a glossary notion, so its rules are defined here as local definitions. A round of a run is
`((a_i, x_i), y_i)`, so the games are runs of type `Run (ℕ × Set ℕ) (Set ℕ)`. The rules, Death's win and the
Maiden's strategies follow the book; the last of these is restricted as explained at `primedMaidenInU`. The
equivalence is attributed to a personal communication and is not proved here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 91 (the game `G'_U`, Death's rules). Each move `y_i` of Death belongs to the
ultrafilter `U` and lies inside the Maiden's current set `x_i`. new. -/
def primedDeathLegal (U : Ultrafilter ℕ) (r : Run (ℕ × Set ℕ) (Set ℕ)) : Prop :=
  ∀ i, (r i).2 ∈ U ∧ (r i).2 ⊆ (r i).1.2

-- LOCAL DEF
/-- Halbeisen, Related Result 91 (the game `G'_U`, all rules). A run is legal when Death keeps to his rules and,
in addition, every Maiden set `x_i` belongs to `U`, every number `a_i` lies below every element of `x_i` (this is
`a_i < min x_i`, as `x_i` is nonempty), `a_{i+1}` lies in `y_i`, and `x_{i+1}` is contained in `y_i`. new. -/
def primedLegal (U : Ultrafilter ℕ) (r : Run (ℕ × Set ℕ) (Set ℕ)) : Prop :=
  primedDeathLegal U r ∧ ∀ i, (r i).1.2 ∈ U ∧ (∀ n ∈ (r i).1.2, (r i).1.1 < n) ∧
    (r (i + 1)).1.1 ∈ (r i).2 ∧ (r (i + 1)).1.2 ⊆ (r i).2

-- LOCAL DEF
/-- Halbeisen, Related Result 91 (the game `G'_U`, Death's win). Death wins a run when the set of the Maiden's
numbers `{a_i : i ∈ ω}` belongs to `U`; the Maiden wins a run in which this set is not in `U`. new. -/
def primedDeathWins (U : Ultrafilter ℕ) (r : Run (ℕ × Set ℕ) (Set ℕ)) : Prop :=
  Set.range (fun i => (r i).1.1) ∈ U

-- LOCAL DEF
/-- Halbeisen, Related Result 91 (the Maiden's strategies in `G'_U`). Whenever every set the Maiden has played so far
lies in `U`, the strategy plays a set in `U`: this is the book's rule that her sets lie in `U`, required only at
positions that her legal play can reach. The empty history is such a position, so the strategy that always plays
`(0, ∅)` is excluded, as is needed for the winning-strategy notion of the glossary not to hold vacuously. new;
reading choice, see the file's flags. -/
def primedMaidenInU (U : Ultrafilter ℕ) (σ : MaidenStrategy (ℕ × Set ℕ) (Set ℕ)) : Prop :=
  ∀ h : List ((ℕ × Set ℕ) × Set ℕ), (∀ p ∈ h, p.1.2 ∈ U) → (σ h).2 ∈ U

/-- Halbeisen, Related Result 91. For every free ultrafilter `U`, `U` is Ramsey precisely when there is no strategy
for the Maiden in `G'_U` that keeps her sets inside `U` and wins every play in which Death keeps to his rules. -/
def RelatedResult.ramsey_iff_no_maiden_winning_strategy_primed : Prop :=
  ∀ U : Ultrafilter ℕ, IsFreeUltrafilter U →
    (IsRamseyUltrafilter U ↔
      ¬ ∃ σ : MaidenStrategy (ℕ × Set ℕ) (Set ℕ), primedMaidenInU U σ ∧
        IsWinningStrategy (primedDeathLegal U) (primedLegal U) (primedDeathWins U) σ)

end Halbeisen
