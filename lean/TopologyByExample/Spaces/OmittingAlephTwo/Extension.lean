/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Cardinals
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Finite

/-!
# Extending partial accumulation patterns in a Boolean cube

If every finite part of a prescribed pattern is realised uncountably often,
the same is true of some total extension. We take a coordinatewise limit
along an ultrafilter containing all the prescribed sets and all cocountable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

open Filter

/-- A row that agrees with a prescribed partial row and is a complete accumulation
point of the indexed family of rows. Repetitions in the family are allowed. -/
theorem extend_pattern {J : Type} (r : Idx → J → Bool) (R : Set J) (v : J → Bool)
    (h : ∀ s : Finset J, (∀ p ∈ s, p ∈ R) →
      ¬{i | ∀ p ∈ s, r i p = v p}.Countable) :
    ∃ w : J → Bool, EqOn w v R ∧ ∀ s : Finset J,
      ¬{i | ∀ p ∈ s, r i p = w p}.Countable := by
  classical
  let A (s : Finset J) := {i | ∀ p ∈ s, r i p = v p}
  let f : Filter Idx := {
    sets := {t | ∃ s : Finset J, (∀ p ∈ s, p ∈ R) ∧ (A s \ t).Countable}
    univ_sets := ⟨∅, by simp, by simp⟩
    sets_of_superset := by
      rintro t u ⟨s, hs, hc⟩ htu
      exact ⟨s, hs, hc.mono (sdiff_subset_sdiff_right htu)⟩
    inter_sets := by
      rintro t u ⟨a, ha, hta⟩ ⟨b, hb, hub⟩
      refine ⟨a ∪ b, fun p hp ↦ (Finset.mem_union.mp hp).elim (ha p) (hb p),
        (hta.union hub).mono ?_⟩
      rintro i ⟨hi, hn⟩
      by_cases ht : i ∈ t
      · exact Or.inr ⟨fun p hp ↦ hi p (Finset.mem_union_right _ hp), fun hu ↦ hn ⟨ht, hu⟩⟩
      · exact Or.inl ⟨fun p hp ↦ hi p (Finset.mem_union_left _ hp), ht⟩ }
  have : f.NeBot := by
    refine Filter.neBot_iff.mpr fun he ↦ ?_
    obtain ⟨s, hs, hc⟩ := (show ∅ ∈ f by rw [he]; exact mem_bot)
    exact h s hs (by simpa only [sdiff_empty] using hc)
  let U := Ultrafilter.of f
  have hU : (U : Filter Idx) ≤ f := Ultrafilter.of_le f
  have hu {s : Set Idx} (hs : s ∈ U) : ¬s.Countable := by
    intro hc
    apply Ultrafilter.compl_mem_iff_notMem.mp (show sᶜ ∈ U from hU ?_) hs
    exact ⟨∅, by simp, hc.mono (fun _ hi ↦ not_not.mp hi.2)⟩
  let w (p : J) := decide ({i | r i p = true} ∈ U)
  have hw (p : J) : ∀ᶠ i in (U : Filter Idx), r i p = w p := by
    by_cases hp : {i | r i p = true} ∈ U
    · simp only [w, decide_eq_true hp]
      exact hp
    · simp only [w, decide_eq_false hp]
      exact (show ∀ᶠ i in (U : Filter Idx), r i p ≠ true from
        Ultrafilter.compl_mem_iff_notMem.mpr hp).mono fun _ hi ↦ Bool.eq_false_iff.mpr hi
  refine ⟨w, fun p hp ↦ ?_, fun s ↦ hu ((eventually_all_finset s).mpr fun p _ ↦ hw p)⟩
  have hA : A {p} ∈ f := ⟨{p}, by simpa, by simp⟩
  obtain ⟨i, hw', hi⟩ := ((hw p).and (show ∀ᶠ i in (U : Filter Idx), i ∈ A {p}
    from hU hA)).exists
  exact hw'.symm.trans (hi p (Finset.mem_singleton_self _))

end TopologyByExample.OmittingAlephTwo
