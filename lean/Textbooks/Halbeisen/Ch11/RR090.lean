/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen, Related Result 90: Characterisations of ultrafilters by games

This file states the claims of the Related Result: a free ultrafilter is a Ramsey ultrafilter, a P-point or a
Q-point exactly when the Maiden has no winning strategy in one of four games, attributed to unpublished notes.
None of these games is a glossary notion, so their rules are local definitions here. In the three games in which
the Maiden moves first, a run is a sequence of rounds `(z_i, s_i)`, and its moves are read as the single sequence
`z_0, s_0, z_1, s_1, …` through the entry functions `setFinMoveSeq` and `finFinMoveSeq`. The rule that the moves are
pairwise disjoint is split into the Maiden's share (each of her moves is disjoint from every earlier move) and
Death's share (each of his moves is disjoint from every earlier move, including the Maiden's move of the same round),
so that a rule broken by one player does not make the other player's rules vacuous. In the game in which Death
moves first, a round is a pair of a number and a bit, and the Maiden's strategies see Death's current move.

Two readings are fixed here and flagged. First, the parameter `k` of the games `G^k_U` and `G^k_W`, said only to be a
positive integer, is read universally: the claims are made for every positive `k`. Second, the Maiden's strategies in the Ramsey and P-point games are required to play sets outside the
ultrafilter at every position, as her rules demand; without this requirement the glossary's notion of winning
strategy holds vacuously for strategies that make illegal moves. The ultrafilters are free, as the book's
"ultrafilter contained in `[ω]^ω`" requires.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (move sequence of the Maiden-first games with Maiden sets of naturals and Death
sets that are finite). Entry `2i` is the `i`-th move of the Maiden and entry `2i + 1` is the `i`-th move of Death,
the latter viewed as a set of naturals. new. -/
def setFinMoveSeq (r : Run (Set ℕ) (Finset ℕ)) (a : ℕ) : Set ℕ :=
  if a % 2 = 0 then (r (a / 2)).1 else ((r (a / 2)).2 : Set ℕ)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (move sequence of the Maiden-first games with finite moves on both sides). Entry
`2i` is the `i`-th move of the Maiden and entry `2i + 1` is the `i`-th move of Death, both viewed as sets of
naturals. new. -/
def finFinMoveSeq (r : Run (Finset ℕ) (Finset ℕ)) (a : ℕ) : Set ℕ :=
  if a % 2 = 0 then ((r (a / 2)).1 : Set ℕ) else ((r (a / 2)).2 : Set ℕ)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (disjointness from earlier moves). The `a`-th entry of a sequence of sets is disjoint
from each entry with a smaller index. new. -/
def disjointFromEarlier (e : ℕ → Set ℕ) (a : ℕ) : Prop :=
  ∀ b < a, Disjoint (e a) (e b)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (the Maiden's strategies in the games with Maiden sets outside an ultrafilter). Every
set the strategy plays at every position lies outside the ultrafilter `U`, as the Maiden's rules require. new;
reading choice, see the file's module docstring. -/
def strategyOutside (U : Ultrafilter ℕ) (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) : Prop :=
  ∀ h, σ h ∉ U

/-! ### The Ramsey game `G^k_U` -/

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_U`, the Maiden's rules). Each set of the Maiden lies outside `U`, and each
of her sets is disjoint from every earlier move. new. -/
def ramseyGameLegal (U : Ultrafilter ℕ) (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  (∀ i, (r i).1 ∉ U) ∧ ∀ i, disjointFromEarlier (setFinMoveSeq r) (2 * i)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_U`, Death's rules). Each move of Death has exactly `k` elements and is
disjoint from every earlier move, including the Maiden's move of its own round. new. -/
def ramseyGameDeathLegal (k : ℕ) (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  (∀ i, (r i).2.card = k) ∧ ∀ i, disjointFromEarlier (setFinMoveSeq r) (2 * i + 1)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_U`, the winner). The Maiden wins a run when the union of her sets belongs
to `U`, so Death wins when that union does not belong to `U`. new. -/
def ramseyGameDeathWins (U : Ultrafilter ℕ) (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  (⋃ i, (r i).1) ∉ U

/-! ### The P-point game `G*_V` -/

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G*_V`, the Maiden's rules). Each set of the Maiden lies outside `V`, and each
of her sets is disjoint from every earlier move. new. -/
def pointGameLegal (V : Ultrafilter ℕ) (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  (∀ i, (r i).1 ∉ V) ∧ ∀ i, disjointFromEarlier (setFinMoveSeq r) (2 * i)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G*_V`, Death's rules). Each move of Death is a finite set disjoint from every
earlier move, including the Maiden's move of its own round. new. -/
def pointGameDeathLegal (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  ∀ i, disjointFromEarlier (setFinMoveSeq r) (2 * i + 1)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G*_V`, the winner). The Maiden wins a run when the union of her sets belongs to
`V`, so Death wins when that union does not belong to `V`. new. -/
def pointGameDeathWins (V : Ultrafilter ℕ) (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  (⋃ i, (r i).1) ∉ V

/-! ### The Q-point games `G^k_W` and `G^ε_W` -/

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_W`, the Maiden's rules). Each set of the Maiden is a finite set, and each
of her sets is disjoint from every earlier move. new. -/
def qPointGameLegal (r : Run (Finset ℕ) (Finset ℕ)) : Prop :=
  ∀ i, disjointFromEarlier (finFinMoveSeq r) (2 * i)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_W`, Death's rules). Each move of Death has exactly `k` elements and is
disjoint from every earlier move, including the Maiden's move of its own round. new. -/
def qPointGameDeathLegal (k : ℕ) (r : Run (Finset ℕ) (Finset ℕ)) : Prop :=
  (∀ i, (r i).2.card = k) ∧ ∀ i, disjointFromEarlier (finFinMoveSeq r) (2 * i + 1)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_W`, the winner). The Maiden wins a run when the union of her sets belongs
to `W`, so Death wins when that union does not belong to `W`. new. -/
def qPointGameDeathWins (W : Ultrafilter ℕ) (r : Run (Finset ℕ) (Finset ℕ)) : Prop :=
  (⋃ i, ((r i).1 : Set ℕ)) ∉ W

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, the strategies). Death moves first in each round, so a strategy of
the Maiden gives her bit of round `n` from the earlier rounds and from Death's number of round `n`. new. -/
abbrev epsGameStrategy := List (ℕ × Fin 2) → ℕ → Fin 2

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, the Maiden follows a strategy). In every round the Maiden's bit is the
value of the strategy at the earlier rounds and at Death's number of that round. new. -/
def epsGameFollows (σ : epsGameStrategy) (r : Run ℕ (Fin 2)) : Prop :=
  ∀ n, (r n).2 = σ (runHistory r n) (r n).1

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, Death's rules). Death's numbers are pairwise distinct. new. -/
def epsGameDeathLegal (r : Run ℕ (Fin 2)) : Prop :=
  Function.Injective (fun n => (r n).1)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, the set of the Maiden's numbers). The set of the numbers `a_n` for
which the Maiden's bit `ε_n` equals one. new. -/
def epsGameOnes (r : Run ℕ (Fin 2)) : Set ℕ :=
  (fun n => (r n).1) '' {n | (r n).2 = 1}

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, the winner). The Maiden wins a run when the set of numbers she marked
is infinite and does not belong to `W`. new. -/
def epsGameMaidenWins (W : Ultrafilter ℕ) (r : Run ℕ (Fin 2)) : Prop :=
  (epsGameOnes r).Infinite ∧ epsGameOnes r ∉ W

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, a winning strategy for the Maiden). Every run that follows the
strategy and obeys Death's rules is won by the Maiden. new. -/
def epsGameWinningStrategy (W : Ultrafilter ℕ) (σ : epsGameStrategy) : Prop :=
  ∀ r : Run ℕ (Fin 2), epsGameFollows σ r → epsGameDeathLegal r → epsGameMaidenWins W r

/-! ### The Related Result -/

/-- Halbeisen, Related Result 90. For every positive `k` and every free ultrafilter `U`, `U` is a Ramsey ultrafilter
precisely when no strategy lets the Maiden win the game `G^k_U`. Her strategies play sets outside `U`
(reading choice). new. -/
def RelatedResult.ramsey_ultrafilter_iff_no_maiden_winning_strategy_in_game : Prop :=
  ∀ k : ℕ, 0 < k → ∀ U : Ultrafilter ℕ, IsFreeUltrafilter U →
    (IsRamseyUltrafilter U ↔
      ¬ ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), strategyOutside U σ ∧
        IsWinningStrategy (ramseyGameDeathLegal k) (ramseyGameLegal U) (ramseyGameDeathWins U) σ)

/-- Halbeisen, Related Result 90. For every free ultrafilter `V`, `V` is a P-point precisely when no strategy lets the
Maiden win the game `G*_V`. Her strategies play sets outside `V` (reading choice). new. -/
def RelatedResult.p_point_iff_no_maiden_winning_strategy_in_game : Prop :=
  ∀ V : Ultrafilter ℕ, IsFreeUltrafilter V →
    (IsPPointUltrafilter V ↔
      ¬ ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), strategyOutside V σ ∧
        IsWinningStrategy pointGameDeathLegal (pointGameLegal V) (pointGameDeathWins V) σ)

/-- Halbeisen, Related Result 90. For every positive `k` and every free ultrafilter `W`, `W` is a Q-point precisely
when no strategy lets the Maiden win the game `G^k_W`. new. -/
def RelatedResult.q_point_iff_no_maiden_winning_strategy_in_game_k : Prop :=
  ∀ k : ℕ, 0 < k → ∀ W : Ultrafilter ℕ, IsFreeUltrafilter W →
    (IsQPointUltrafilter W ↔
      ¬ ∃ σ : MaidenStrategy (Finset ℕ) (Finset ℕ),
        IsWinningStrategy (qPointGameDeathLegal k) qPointGameLegal (qPointGameDeathWins W) σ)

/-- Halbeisen, Related Result 90. For every free ultrafilter `W`, `W` is a Q-point exactly when there is no
winning strategy for the Maiden in the game `G^ε_W`. new. -/
def RelatedResult.q_point_iff_no_maiden_winning_strategy_in_game_eps : Prop :=
  ∀ W : Ultrafilter ℕ, IsFreeUltrafilter W →
    (IsQPointUltrafilter W ↔ ¬ ∃ σ : epsGameStrategy, epsGameWinningStrategy W σ)

end Halbeisen
