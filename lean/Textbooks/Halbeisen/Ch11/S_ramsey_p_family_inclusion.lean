/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.ramsey_p_family_inclusion: the infinite subsets form a Ramsey family, and Ramsey families are P-families

The item makes two claims, both left to the reader: one about the infinite subsets of ω as a
Ramsey family, and one comparing the Ramsey and P-families. The first is stated for the family `[ω]^ω`, written
`infSubsets Set.univ` from the basic glossary, and the second for an arbitrary family `E` of subsets of ω,
through the glossary predicates `IsRamseyFamily` and `IsPFamily`. Both predicates include freeness of the
family, so the freeness the book takes for granted is part of each statement. No degenerate-case hypothesis
is added and no condition is dropped. The item's proof is omitted in the book as obvious, and nothing is
deferred.

The first claim is proved by letting Death answer any Maiden strategy with an increasing sequence of
numbers, whose range is infinite and so lies in the family. The second is proved by transferring a winning
strategy for the Maiden in the game with finite Death moves to the game with single numbers as Death moves:
a Maiden strategy into the family for the first game then wins the second.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

open Classical in
/-- Death's answer in the game for a family: an element of `x` above `b` (the previous answer), or `0` when
there is no such element. -/
private noncomputable def deathPick (x : Set ℕ) (b : ℕ) : ℕ :=
  if h : ∃ y, y ∈ x ∧ b < y then Classical.choose h else 0

/-- An infinite set has an element above any bound, and `deathPick` picks one. -/
private theorem deathPick_spec {x : Set ℕ} (hx : x.Infinite) (b : ℕ) :
    deathPick x b ∈ x ∧ b < deathPick x b := by
  have h : ∃ y, y ∈ x ∧ b < y := by
    obtain ⟨y, hy, hby⟩ := hx.exists_gt b
    exact ⟨y, hy, hby⟩
  unfold deathPick
  split
  · next h' => exact Classical.choose_spec h'
  · next h' => exact absurd h h'

/-- The last number Death has played in a position, and `0` for the empty position. -/
private def lastDeath (h : List (Set ℕ × ℕ)) : ℕ :=
  (h.getLast?.map Prod.snd).getD 0

private theorem lastDeath_append_singleton (l : List (Set ℕ × ℕ)) (p : Set ℕ × ℕ) :
    lastDeath (l ++ [p]) = p.2 := by
  simp [lastDeath]

/-- One round against a Maiden strategy `σ`: her set is `σ h`, and Death answers with `deathPick`. -/
private noncomputable def stepRound (σ : List (Set ℕ × ℕ) → Set ℕ) (h : List (Set ℕ × ℕ)) :
    Set ℕ × ℕ :=
  (σ h, deathPick (σ h) (lastDeath h))

/-- The positions reached after `n` rounds of the play against `σ`. -/
private noncomputable def historyAgainst (σ : List (Set ℕ × ℕ) → Set ℕ) : ℕ → List (Set ℕ × ℕ)
  | 0 => []
  | n + 1 => historyAgainst σ n ++ [stepRound σ (historyAgainst σ n)]

/-- The run of the play against `σ`. -/
private noncomputable def runAgainst (σ : List (Set ℕ × ℕ) → Set ℕ) : Run (Set ℕ) ℕ :=
  fun n => stepRound σ (historyAgainst σ n)

private theorem runHistory_succ' {α β : Type} (r : Run α β) (n : ℕ) :
    runHistory r (n + 1) = runHistory r n ++ [r n] := by
  unfold runHistory
  rw [List.range_succ, List.map_append]
  rfl

private theorem runHistory_runAgainst (σ : List (Set ℕ × ℕ) → Set ℕ) (n : ℕ) :
    runHistory (runAgainst σ) n = historyAgainst σ n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [runHistory_succ', ih]; rfl

/-- In the play against a strategy into the infinite subsets, every Maiden move is an infinite subset. -/
private theorem historyAgainst_mem {σ : List (Set ℕ × ℕ) → Set ℕ}
    (hσ : IsStrategyInto (infSubsets (Set.univ : Set ℕ)) σ) (n : ℕ) :
    ∀ p ∈ historyAgainst σ n, p.1 ∈ infSubsets (Set.univ : Set ℕ) := by
  induction n with
  | zero => intro p hp; simp [historyAgainst] at hp
  | succ n ih =>
    intro p hp
    simp only [historyAgainst, List.mem_append, List.mem_singleton] at hp
    rcases hp with hp | rfl
    · exact ih p hp
    · exact hσ _ ih

private theorem historyAgainst_infinite {σ : List (Set ℕ × ℕ) → Set ℕ}
    (hσ : IsStrategyInto (infSubsets (Set.univ : Set ℕ)) σ) (n : ℕ) :
    (σ (historyAgainst σ n)).Infinite :=
  ((mem_infSubsets_nat _ _).1 (hσ _ (historyAgainst_mem hσ n))).2

private theorem runAgainst_succ_gt {σ : List (Set ℕ × ℕ) → Set ℕ}
    (hσ : IsStrategyInto (infSubsets (Set.univ : Set ℕ)) σ) (i : ℕ) :
    (runAgainst σ i).2 < (runAgainst σ (i + 1)).2 := by
  have h2 : lastDeath (historyAgainst σ (i + 1)) = (runAgainst σ i).2 := by
    simp only [historyAgainst]
    exact lastDeath_append_singleton _ _
  have h1 : (runAgainst σ (i + 1)).2 =
      deathPick (σ (historyAgainst σ (i + 1))) (lastDeath (historyAgainst σ (i + 1))) := rfl
  rw [h1, h2]
  exact (deathPick_spec (historyAgainst_infinite hσ (i + 1)) _).2

/-- Halbeisen 11.S.ramsey_p_family_inclusion. The family of all infinite subsets of ω is a Ramsey family:
the Maiden has no winning strategy in the game for this family. -/
theorem infSubsets_univ_isRamseyFamily : IsRamseyFamily (infSubsets (Set.univ : Set ℕ)) := by
  unfold IsRamseyFamily
  refine ⟨?_, ?_⟩
  · -- Freeness: the family is the positive sets of the cofinite filter, which is free.
    unfold IsFreeFamily
    refine ⟨Filter.cofinite, ?_, ?_⟩
    · rw [isFreeFilter_iff]
      refine ⟨fun x hx => ?_, fun s hs => Filter.mem_cofinite.mpr hs⟩
      by_contra hfin
      rw [Set.not_infinite] at hfin
      exact (Set.Finite.infinite_compl hfin) (Filter.mem_cofinite.1 hx)
    · ext x
      simp [positiveSets, mem_infSubsets_nat, Filter.mem_cofinite]
  · -- No winning strategy: Death answers with increasing numbers, so his range is infinite.
    rintro ⟨σ, hσ, hwin⟩
    have hfol : FollowsStrategy σ (runAgainst σ) := fun n => by
      rw [runHistory_runAgainst]
      rfl
    have hdl : maidenDeathLegal (runAgainst σ) := by
      intro i
      exact ⟨(deathPick_spec (historyAgainst_infinite hσ i) (lastDeath (historyAgainst σ i))).1,
        runAgainst_succ_gt hσ i⟩
    have hnot := (hwin (runAgainst σ) hfol hdl).2
    apply hnot
    have hmono : StrictMono (fun i : ℕ => (runAgainst σ i).2) :=
      strictMono_nat_of_lt_succ (fun i => runAgainst_succ_gt hσ i)
    show Set.range (fun i => (runAgainst σ i).2) ∈ infSubsets (Set.univ : Set ℕ)
    rw [mem_infSubsets_nat]
    exact ⟨subset_univ _, Set.infinite_range_of_injective hmono.injective⟩

/-- A P-game strategy, as a Ramsey-game strategy: Death's single number is passed on as the singleton
finite set of the P-game. -/
private def toStarRound (p : Set ℕ × ℕ) : Set ℕ × Finset ℕ := (p.1, {p.2})

/-- The Maiden's strategy in the Ramsey game built from a strategy in the P-game, by turning Death's numbers
into singletons. -/
private def starStrategy (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) : MaidenStrategy (Set ℕ) ℕ :=
  fun h => σ (h.map toStarRound)

private theorem runHistory_starRun (r : Run (Set ℕ) ℕ) (n : ℕ) :
    runHistory (fun i => toStarRound (r i)) n = (runHistory r n).map toStarRound := by
  unfold runHistory
  rw [List.map_map]
  rfl

/-- Halbeisen 11.S.ramsey_p_family_inclusion. Every Ramsey family is a P-family. -/
theorem isPFamily_of_isRamseyFamily {E : Set (Set ℕ)} (hE : IsRamseyFamily E) : IsPFamily E := by
  unfold IsRamseyFamily at hE
  unfold IsPFamily
  obtain ⟨hfree, hno⟩ := hE
  refine ⟨hfree, ?_⟩
  rintro ⟨σs, hσsE, hwins⟩
  apply hno
  refine ⟨starStrategy σs, ?_, ?_⟩
  · -- The Maiden's sets of the Ramsey game are the P-game's sets.
    unfold IsStrategyInto at hσsE ⊢
    intro h hh
    apply hσsE
    intro p hp
    obtain ⟨q, hq, rfl⟩ := List.mem_map.1 hp
    exact hh q hq
  · unfold IsWinningStrategy at hwins ⊢
    intro r hfol hdl
    unfold maidenDeathLegal at hdl
    have hf : FollowsStrategy σs (fun i => toStarRound (r i)) := by
      intro n
      rw [runHistory_starRun]
      exact hfol n
    have hds : maidenStarDeathLegal (fun i => toStarRound (r i)) := by
      intro i
      show ((({(r i).2} : Finset ℕ)) : Set ℕ) ⊆ (r i).1
      rw [Finset.coe_singleton, Set.singleton_subset_iff]
      exact (hdl i).1
    obtain ⟨hSL, hSnot⟩ := hwins (fun i => toStarRound (r i)) hf hds
    unfold maidenStarLegal at hSL
    unfold maidenStarDeathWins at hSnot
    refine ⟨?_, ?_⟩
    · unfold maidenLegal
      intro i
      refine ⟨(hSL i).1, (hdl i).1, fun x hx => ((hSL i).2.2 hx).1, (hdl i).2⟩
    · intro hdw
      apply hSnot
      have hset : (⋃ i, (({(r i).2} : Finset ℕ) : Set ℕ)) = Set.range (fun i => (r i).2) := by
        ext x
        simp only [Set.mem_iUnion, Finset.coe_singleton, Set.mem_singleton_iff, Set.mem_range]
        exact ⟨fun ⟨i, hi⟩ => ⟨i, hi.symm⟩, fun ⟨i, hi⟩ => ⟨i, hi.symm⟩⟩
      show (⋃ i, (({(r i).2} : Finset ℕ) : Set ℕ)) ∈ E
      rw [hset]
      exact hdw

end Halbeisen
