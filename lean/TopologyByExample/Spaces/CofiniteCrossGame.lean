/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteCrossCompact
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.Choose

/-!
# The compact cover game with countably many rows

An open set containing a fixed column misses at most countably many
columns. Keep track of the columns missed so far and require finite
batches of them in successive responses. This extends the strategy for
anticompact spaces with cocountable neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.CofiniteCross

open CrossTopology CoverGames

variable {A B : Type} [Countable B]

/-- The labels of the columns not entirely covered by a set. -/
def missed (U : Set (Grid A B)) : Set (Label A) := {x | ¬range (col x) ⊆ U}

/-- A single whole column forces every horizontal section to be cofinite. -/
theorem countable_missed {U : Set (Grid A B)} (hu : IsOpen U)
    {x : Label A} (hx : range (col x) ⊆ U) : (missed U).Countable := by
  have h (y : Label B) : (row y ⁻¹' U)ᶜ.Finite :=
    _root_.CofiniteTopology.isOpen_iff.mp ((isOpen_iff.mp hu).2 y) ⟨x, hx ⟨y, rfl⟩⟩
  apply (countable_iUnion fun y ↦ (h y).countable).mono
  intro a ha
  obtain ⟨_, ⟨y, rfl⟩, hn⟩ := not_subset.mp ha
  exact mem_iUnion.mpr ⟨y, hn⟩

/-- With countably many rows, the second player wins the k-Rothberger game. -/
theorem strategic [Nonempty A] : Wins .compact .one .history (Grid A B) := by
  classical
  obtain ⟨p⟩ : Nonempty (Label A) := inferInstance
  let R := (countable_univ (α := Label B)).finiteExhaustion
  have lists (U : Set (Grid A B)) :
      ∃ E : ℕ → Set (Label A), (∀ n, (E n).Finite) ∧
        (IsOpen U → range (col p) ⊆ U → ∀ x ∈ missed U, ∀ᶠ n in atTop, x ∈ E n) := by
    by_cases h : (missed U).Countable
    · let E := h.finiteExhaustion
      refine ⟨E, E.finite, fun _ _ x hx ↦ ?_⟩
      obtain ⟨k, hk⟩ := mem_iUnion.mp (E.iUnion_eq.ge hx)
      exact (eventually_ge_atTop k).mono fun _ he ↦ E.mono he hk
    exact ⟨fun _ ↦ ∅, fun _ ↦ finite_empty, fun hu hp ↦ (h (countable_missed hu hp)).elim⟩
  choose E hf he using lists
  let L (n : ℕ) (t : ℕ → Set (Grid A B)) := insert p (⋃ i ∈ Iio n, E (t i) n)
  have hl (n : ℕ) (t : ℕ → Set (Grid A B)) : (L n t).Finite :=
    ((finite_Iio n).biUnion fun i _ ↦ hf (t i) n).insert p
  choose! pick hpick hcov using fun n t U (h : Legal .compact U) ↦
    h.2.2.2 _ (compact_lines (hl n t) (R.finite n))
  let past (U : ℕ → Set (Set (Grid A B))) : ℕ → ℕ → Set (Grid A B) :=
    Nat.rec (motive := fun _ ↦ ℕ → Set (Grid A B)) (fun _ ↦ ∅)
      fun n t ↦ update t n (pick n t (U n))
  let play (U : ℕ → Set (Set (Grid A B))) (n : ℕ) := pick n (past U n) (U n)
  have step (U : ℕ → Set (Set (Grid A B))) (n : ℕ) :
      past U (n + 1) = update (past U n) n (play U n) := rfl
  have recorded (U : ℕ → Set (Set (Grid A B))) (n i : ℕ) (hi : i < n) :
      past U n i = play U i := by
    induction n with
    | zero => exact (Nat.not_lt_zero _ hi).elim
    | succ n ih =>
      rw [step]
      rcases eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | h
      · exact update_self _ _ _
      rw [update_of_ne h.ne, ih h]
  refine ⟨fun U n ↦ {play U n}, ?_, fun U hU ↦ ⟨?_, ?_⟩⟩
  · intro U V n h
    have same (k : ℕ) (hk : k ≤ n) : past U k = past V k := by
      induction k with
      | zero => rfl
      | succ k ih =>
        rw [step, step]
        dsimp only [play]
        have hkn : k ≤ n := Nat.le_of_succ_le hk
        rw [ih hkn, h k hkn]
    simp only [play, same _ le_rfl, h n le_rfl]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hpick _ _ _ (hU n)), _, rfl⟩
  have reaches (x : Label A) : ∀ᶠ n in atTop, range (col x) ⊆ play U n := by
    by_cases h : ∀ i, range (col x) ⊆ play U i
    · exact Eventually.of_forall h
    obtain ⟨i, hi⟩ := not_forall.mp h
    have ho := (hU i).2.1 _ (hpick i (past U i) _ (hU i))
    have hp : range (col p) ⊆ play U i := by
      rintro _ ⟨y, rfl⟩
      exact hcov i (past U i) _ (hU i) (.inl (mem_insert _ _))
    filter_upwards [eventually_gt_atTop i, he _ ho hp x hi] with n hin hx
    rintro _ ⟨y, rfl⟩
    apply hcov n (past U n) _ (hU n)
    exact .inl (.inr (mem_iUnion₂.mpr ⟨i, hin, by rwa [recorded U n i hin]⟩))
  intro K hK
  obtain ⟨a, b, ha, hb, hs⟩ := compact_iff.mp hK
  have h₁ : ∀ᶠ n in atTop, ∀ x ∈ a, range (col x) ⊆ play U n :=
    ha.eventually_all.mpr fun x _ ↦ reaches x
  have h₂ : ∀ᶠ n in atTop, ∀ y ∈ b, y ∈ R n :=
    hb.eventually_all.mpr fun y _ ↦ eventually_in (i := y) R
  obtain ⟨n, hn, hn'⟩ := (h₁.and h₂).exists
  refine ⟨play U n, mem_iUnion.mpr ⟨n, rfl⟩, fun q hq ↦ ?_⟩
  rcases hs hq with hx | hy
  · exact hn _ hx ⟨q.snd, rfl⟩
  exact hcov n (past U n) _ (hU n) (.inr (hn' _ hy))

end TopologyByExample.CofiniteCross
