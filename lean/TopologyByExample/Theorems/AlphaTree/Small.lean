/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaUltrafilterTests
import all TopologyByExample.Theorems.AlphaTestKernel
import all TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaCountableTests
import Mathlib.Data.Nat.Pairing

/-!
# Simultaneous restriction of the test family and the ground set

Fix the test ideal on a support D. For a set of parameters K, the subsets
of the ground set on which the corresponding tests have a countable cover
by members of the ideal are themselves an ideal. If a region cannot be so
covered, it carries an ultrafilter avoiding all the coverable regions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Obstruction

open Tests

variable {X P : Type*} [TopologicalSpace X]

/-- The restrictions to Y of the tests with parameters in K are covered
by countably many tests on D. -/
def Covered (x : X) (D : Set X) (B : P → Set X) (Y : Set X) (K : Set P) : Prop :=
  Small ((fun E ↦ {p | Y ∩ B p ⊆ E}) '' testFamily x D) K

variable {x : X} {D Y Z : Set X} {K : Set P} {B : P → Set X}

/-- An enumerated version of the cover. -/
theorem covered_iff : Covered x D B Y K ↔
    ∃ E : ℕ → Set X, (∀ n, E n ∈ testFamily x D) ∧ ∀ p ∈ K, ∃ n, Y ∩ B p ⊆ E n := by
  refine ⟨Tests.enumerate_on (fun _ _ _ ↦ finite_empty.subset inter_subset_right), ?_⟩
  rintro ⟨E, he, hc⟩
  refine ⟨range fun n ↦ {p | Y ∩ B p ⊆ E n}, ?_, countable_range _, fun p hp ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨_, he n, rfl⟩
  obtain ⟨n, hn⟩ := hc p hp
  exact ⟨_, mem_range_self n, hn⟩

/-- At the root this is precisely countable control of convergence. -/
theorem Covered.countablyTested (h : Covered x D B D univ) (hb : TestedBy x D B) :
    CountablyTested x D := by
  obtain ⟨E, he, hc⟩ := covered_iff.mp h
  refine ⟨E, fun A ha ↦ ⟨fun hl n ↦ he n _ ha hl, fun h ↦ (hb _ ha).mpr fun p ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hc p (mem_univ _)
  exact (h n).subset fun z hz ↦ ⟨hz.1, hn ⟨ha hz.1, hz.2⟩⟩

/-- A region which is itself a test can always be covered. -/
theorem covered_test (h : Y ∈ testFamily x D) : Covered x D B Y K :=
  covered_iff.mpr ⟨fun _ ↦ Y, fun _ ↦ h, fun _ _ ↦ ⟨0, inter_subset_left⟩⟩

/-- Restrict to a smaller ground set. -/
theorem Covered.mono (h : Covered x D B Y K) (hs : Z ⊆ Y) : Covered x D B Z K := by
  obtain ⟨E, he, hc⟩ := covered_iff.mp h
  refine covered_iff.mpr ⟨E, he, fun p hp ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc p hp
  exact ⟨n, (inter_subset_inter hs Subset.rfl).trans hn⟩

/-- Pair the two enumerations and take finite unions of tests. -/
theorem Covered.union (h : Covered x D B Y K) (h' : Covered x D B Z K) :
    Covered x D B (Y ∪ Z) K := by
  obtain ⟨E, he, hc⟩ := covered_iff.mp h
  obtain ⟨F, hf, hc'⟩ := covered_iff.mp h'
  refine covered_iff.mpr ⟨fun n ↦ E n.unpair.1 ∪ F n.unpair.2, ?_, fun p hp ↦ ?_⟩
  · intro n A ha hl
    rw [inter_union_distrib_left]
    exact (he _ A ha hl).union (hf _ A ha hl)
  obtain ⟨i, hi⟩ := hc p hp
  obtain ⟨j, hj⟩ := hc' p hp
  exact ⟨Nat.pair i j, by simpa only [Nat.unpair_pair, union_inter_distrib_right]
    using union_subset_union hi hj⟩

/-- Concentrate on ground sets which still resist every countable cover. -/
theorem ultrafilter (h : ¬ Covered x D B Y K) :
    ∃ p : Ultrafilter X, Y ∈ p ∧ ∀ Z ∈ p, ¬ Covered x D B Z K := by
  let l : Filter X := {
    sets := {U | Covered x D B (Y \ U) K}
    univ_sets := by
      rw [mem_ofPred_eq, sdiff_univ]
      exact covered_test fun _ _ _ ↦ finite_empty.subset inter_subset_right
    sets_of_superset := fun h h' ↦ Covered.mono h (sdiff_subset_sdiff_right h')
    inter_sets := fun h h' ↦ by
      rw [mem_ofPred_eq, sdiff_inter]
      exact Covered.union h h' }
  have : l.NeBot := by
    refine neBot_iff.mpr fun he ↦ h ?_
    have hm : Covered x D B (Y \ ∅) K := show ∅ ∈ l from empty_mem_iff_bot.mpr he
    rwa [sdiff_empty] at hm
  let p := Ultrafilter.of l
  have hp : (p : Filter X) ≤ l := Ultrafilter.of_le _
  refine ⟨p, hp ?_, fun Z hz hZ ↦ Ultrafilter.compl_mem_iff_notMem.mp (hp ?_) hz⟩
  · change Covered x D B (Y \ Y) K
    rw [sdiff_self]
    exact covered_test fun _ _ _ ↦ finite_empty.subset inter_subset_right
  change Covered x D B (Y \ Zᶜ) K
  rw [sdiff_compl]
  exact hZ.mono inter_subset_right

end TopologyByExample.Alpha.Obstruction
