/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Countably many tests for convergence

Fix a support D. Each test must meet every converging subset of D
in a finite set. A complete list detects convergence by this criterion.
A countable list gives a cofinite diagonal on every matrix on D.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha

variable {X P : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- Orthogonality to a family of sets detects convergence on D. -/
def TestedBy (x : X) (D : Set X) (B : P → Set X) : Prop :=
  ∀ A ⊆ D, Converges x A ↔ ∀ p, (A ∩ B p).Finite

/-- All converging subsets of D can be recognized by countably many tests. -/
def CountablyTested (x : X) (D : Set X) : Prop :=
  ∃ E : ℕ → Set X, TestedBy x D E

omit [TopologicalSpace X] in
/-- Delete the first n + 1 tests from row n. -/
theorem Tests.trim (s E : ℕ → Set X) (hf : ∀ i j, (s i ∩ E j).Finite) :
    ∃ C ⊆ ⋃ n, s n, (∀ i, (s i \ C).Finite) ∧ ∀ j, (C ∩ E j).Finite := by
  let t (n : ℕ) := s n \ ⋃ j ≤ n, E j
  refine ⟨⋃ n, t n, iUnion_mono fun _ ↦ sdiff_subset, ?_, ?_⟩
  · intro i
    refine ((finite_Iic i).biUnion (t := fun j ↦ s i ∩ E j) fun j _ ↦ hf i j).subset ?_
    intro z hz
    have hm : z ∈ ⋃ j ≤ i, E j := by
      by_contra hn
      exact hz.2 (mem_iUnion.mpr ⟨i, hz.1, hn⟩)
    obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp hm
    exact mem_iUnion₂.mpr ⟨j, hj, hz.1, hzj⟩
  intro j
  refine ((finite_Iio j).biUnion (t := fun i ↦ s i ∩ E j) fun i _ ↦ hf i j).subset ?_
  intro z hz
  obtain ⟨i, hi⟩ := mem_iUnion.mp hz.1
  exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun hji ↦
    hi.2 (mem_iUnion₂.mpr ⟨j, hji, hz.2⟩), hi.1, hz.2⟩

/-- A countable test family yields α₁ for every matrix on its support. -/
theorem CountablyTested.selectsOn (h : CountablyTested x D) : SelectsOn .one x D := by
  obtain ⟨E, he⟩ := h
  intro s hs hd _
  obtain ⟨C, hc, hf, ht⟩ := Tests.trim s E fun i ↦ (he (s i) (hd i)).mp (hs i).2.2
  refine ⟨C, hc, (countable_iUnion fun i ↦ (hs i).1).mono hc, ?_,
    (he _ (hc.trans (iUnion_subset hd))).mpr ht, hf⟩
  exact ((hs 0).2.1.sdiff (hf 0)).mono fun z (hz : z ∈ s 0 \ (s 0 \ C)) ↦
    by_contra fun hn ↦ hz.2 ⟨hz.1, hn⟩

/-- It suffices to have countably many tests separately on each countable support. -/
theorem one_of_countablyTested (h : ∀ D : Set X, D.Countable → CountablyTested x D) :
    Selects .one x := by
  intro s hs hd
  exact (h _ (countable_iUnion fun i ↦ (hs i).1)).selectsOn s hs (subset_iUnion s) hd

/-- Restrict the support without changing the list. -/
theorem CountablyTested.mono (h : CountablyTested x D) {C : Set X} (hs : C ⊆ D) :
    CountablyTested x C := by
  obtain ⟨E, he⟩ := h
  exact ⟨E, fun A ha ↦ he A (ha.trans hs)⟩

/-- Countable control is a sufficient local condition for α₁. -/
theorem CountablyTested.one (h : CountablyTested x univ) : Selects .one x :=
  one_of_countablyTested fun _ _ ↦ h.mono (subset_univ _)

end TopologyByExample.Alpha
