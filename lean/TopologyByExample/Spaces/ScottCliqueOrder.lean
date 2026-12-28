/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottIncidenceBasic
public import Mathlib.Order.PiLex
public import Mathlib.Data.Bool.Basic
public import Mathlib.SetTheory.Cardinal.Order

/-!
# Agreement between two orders on the binary sequences

Call a set of branches a clique if lexicographic order and a fixed
well-order agree on it. Every clique is countable, but every uncountable
set of branches contains an infinite clique. Both assertions follow from
the countable family of cylinders separating ordered pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ScottClique

open ScottIncidence

/-- An infinite binary sequence. -/
abbrev Branch := ℕ → Bool

/-- A subset on which the fixed well-order and lexicographic order agree. -/
def Clique (s : Set Branch) : Prop :=
  ∀ i ∈ s, ∀ j ∈ s, WellOrderingRel i j → toLex i < toLex j

/-- A subset of a clique is a clique. -/
theorem Clique.mono {s t : Set Branch} (hs : Clique s) (h : t ⊆ s) : Clique t :=
  fun i hi j hj ↦ hs i (h hi) j (h hj)

private theorem common_digits {i j : Branch} {n : ℕ} (h : initial i n = initial j n)
    (k : ℕ) (hk : k < n) : i k = j k := by
  have he : (fun a : Fin n ↦ i a) = (fun a : Fin n ↦ j a) := eq_of_heq (Sigma.mk.inj h).2
  exact congrFun he ⟨k, hk⟩

private theorem cylinders {i j : Branch} (h : toLex i < toLex j) :
    ∃ n, (∀ k, initial k n = initial i n → toLex k < toLex j) ∧
      (∀ k, initial k n = initial j n → toLex i < toLex k) := by
  obtain ⟨m, hpre, hlt⟩ := h
  refine ⟨m + 1, fun k hk ↦ ⟨m, ?_, ?_⟩, fun k hk ↦ ⟨m, ?_, ?_⟩⟩
  · exact fun a ha ↦ (common_digits hk a (Nat.lt_succ_of_lt ha)).trans (hpre a ha)
  · change k m < j m
    rw [common_digits hk m (Nat.lt_succ_self m)]
    exact hlt
  · exact fun a ha ↦ (hpre a ha).trans (common_digits hk a (Nat.lt_succ_of_lt ha)).symm
  · change i m < k m
    rw [common_digits hk m (Nat.lt_succ_self m)]
    exact hlt

private theorem least {s : Set Branch} (h : s.Nonempty) :
    ∃ i ∈ s, ∀ j ∈ s, i = j ∨ WellOrderingRel i j := by
  obtain ⟨i, hi, hm⟩ := WellFounded.isWellOrder_iff_exists_not_lt_and_eq_or_gt.mp
    (WellOrderingRel.isWellOrder (α := Branch)) s h
  exact ⟨i, hi, fun j hj ↦ (hm j hj).2⟩

/-- Each member of a clique is greatest in the clique within some cylinder. -/
theorem Clique.countable {s : Set Branch} (h : Clique s) : s.Countable := by
  let A (w : Word) := {i ∈ s | initial i w.1 = w ∧
    ∀ j ∈ s, WellOrderingRel i j → initial j w.1 ≠ w}
  have hA (w) : (A w).Subsingleton := by
    rintro i ⟨hi, hiw, hu⟩ j ⟨hj, hjw, hv⟩
    rcases trichotomous_of WellOrderingRel i j with hij | he | hji
    · exact (hu j hj hij hjw).elim
    · exact he
    · exact (hv i hi hji hiw).elim
  refine (countable_iUnion fun w ↦ (hA w).countable).mono ?_
  intro i hi
  by_cases hn : {j ∈ s | WellOrderingRel i j}.Nonempty
  · obtain ⟨j, ⟨hj, hij⟩, hm⟩ := least hn
    obtain ⟨n, hleft, _⟩ := cylinders (h i hi j hj hij)
    refine mem_iUnion.mpr ⟨initial i n, hi, rfl, fun k hk hik he ↦ ?_⟩
    have hkj := hleft k he
    rcases hm k ⟨hk, hik⟩ with rfl | hjk
    · exact lt_irrefl _ hkj
    · exact hkj.not_ge (h j hj k hk hjk).le
  · exact mem_iUnion.mpr ⟨initial i 0, hi, rfl, fun j hj hij _ ↦ hn ⟨j, hj, hij⟩⟩

private theorem countable_of_countable_tails {s : Set Branch}
    (h : ∀ i ∈ s, {j ∈ s | toLex i < toLex j}.Countable) : s.Countable := by
  let M := {j ∈ s | ¬∃ i ∈ s, toLex i < toLex j}
  have hm : M.Subsingleton := by
    rintro i ⟨hi, h₁⟩ j ⟨hj, h₂⟩
    exact toLex.injective (le_antisymm (le_of_not_gt fun h ↦ h₁ ⟨j, hj, h⟩)
      (le_of_not_gt fun h ↦ h₂ ⟨i, hi, h⟩))
  let A (w : Word) := {j ∈ s | initial j w.1 = w ∧
    ∃ i ∈ s, ∀ k, initial k w.1 = w → toLex i < toLex k}
  have ha (w) : (A w).Countable := by
    rcases (A w).eq_empty_or_nonempty with he | ⟨j, _, _, i, hi, hlt⟩
    · rw [he]
      exact countable_empty
    apply (h i hi).mono
    exact fun k hk ↦ ⟨hk.1, hlt k hk.2.1⟩
  refine (hm.countable.union (countable_iUnion ha)).mono ?_
  intro j hj
  by_cases he : ∃ i ∈ s, toLex i < toLex j
  · obtain ⟨i, hi, hlt⟩ := he
    obtain ⟨n, _, hright⟩ := cylinders hlt
    exact Or.inr (mem_iUnion.mpr ⟨initial j n, hj, rfl, i, hi, hright⟩)
  exact Or.inl ⟨hj, he⟩

private abbrev Large := {s : Set Branch // ¬s.Countable}

private theorem step (s : Large) :
    ∃ i ∈ s.val, ∃ t : Large, t.val ⊆ s.val ∧
      ∀ j ∈ t.val, WellOrderingRel i j ∧ toLex i < toLex j := by
  let tail (i : Branch) := {j ∈ s.val | toLex i < toLex j}
  let bad := {i ∈ s.val | (tail i).Countable}
  have hc : bad.Countable := by
    apply countable_of_countable_tails
    intro i hi
    apply hi.2.mono
    exact fun _ hj ↦ ⟨hj.1.1, hj.2⟩
  have hn : (s.val \ bad).Nonempty := sdiff_nonempty.mpr fun h ↦ s.property (hc.mono h)
  obtain ⟨i, ⟨hi, hgood⟩, hm⟩ := least hn
  have hu : ¬(tail i \ bad).Countable := fun h ↦ hgood ⟨hi, h.of_sdiff hc⟩
  refine ⟨i, hi, ⟨_, hu⟩, fun _ hj ↦ hj.1.1, fun j hj ↦ ⟨?_, hj.1.2⟩⟩
  exact (hm j ⟨hj.1.1, hj.2⟩).resolve_left fun e ↦ hj.1.2.ne (congrArg toLex e)

/-- In every uncountable set there is an infinite clique. -/
theorem infinite_clique {s : Set Branch} (h : ¬s.Countable) :
    ∃ C ⊆ s, Clique C ∧ C.Infinite := by
  choose i hi t ht hlt using step
  let f : ℕ → Large := Nat.rec ⟨s, h⟩ (fun _ x ↦ t x)
  have hf : Antitone (fun n ↦ (f n).val) := antitone_nat_of_succ_le fun n ↦ ht (f n)
  let g (n : ℕ) := i (f n)
  have hg {n m : ℕ} (hn : n < m) : WellOrderingRel (g n) (g m) ∧ toLex (g n) < toLex (g m) :=
    hlt (f n) _ (hf (show n + 1 ≤ m from hn) (hi (f m)))
  have hs : StrictMono (fun n ↦ toLex (g n)) := fun _ _ hn ↦ (hg hn).2
  refine ⟨range g, ?_, ?_, infinite_range_of_injective (fun _ _ he ↦ hs.injective (congrArg _ he))⟩
  · rintro _ ⟨n, rfl⟩
    exact hf (Nat.zero_le n) (hi (f n))
  · rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩ hnm
    rcases lt_trichotomy n m with h | rfl | h
    · exact (hg h).2
    · exact (irrefl _ hnm).elim
    · exact (asymm hnm (hg h).1).elim

/-- Whatever prefix length is chosen at each branch, there is an infinite clique
on which the chosen words coincide. -/
theorem common_word (f : Branch → ℕ) :
    ∃ (w : Word) (C : Set Branch), Clique C ∧ C.Infinite ∧ ∀ i ∈ C, initial i (f i) = w := by
  let S (w : Word) := {i : Branch | initial i (f i) = w}
  have hu : ¬(univ : Set Branch).Countable := by
    rw [not_countable_univ_iff, uncountable_iff_forall_not_surjective]
    intro g hg
    obtain ⟨n, hn⟩ := hg (fun n ↦ !(g n n))
    have he : g n n = !(g n n) := congrFun hn n
    cases h : g n n <;> simp [h] at he
  have he : ∃ w, ¬(S w).Countable := by
    by_contra! h
    exact hu ((countable_iUnion h).mono fun i _ ↦ mem_iUnion.mpr ⟨initial i (f i), rfl⟩)
  obtain ⟨w, hw⟩ := he
  obtain ⟨C, hC, hc, hi⟩ := infinite_clique hw
  exact ⟨w, C, hc, hi, hC⟩

end TopologyByExample.ScottClique
