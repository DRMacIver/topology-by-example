/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Matrix
public import TopologyByExample.Theorems.AlphaTransversals.Fubini
public import TopologyByExample.Theorems.AlphaTiming.Powers
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# All timing rules on a single space

A least hit ideal controls arbitrary rules allowing the full play.
In particular, any conjunction implying a stable ideal timing test
already has a single sufficient member. This applies to every target
ending in a factor of Fin, with no restriction on the premise ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal TallIdeal

namespace TopologyByExample.Alpha.Timing

open Choice CardinalCharacteristics

variable {I J : Set (Set ℕ)} {X : Type*} [TopologicalSpace X] {x : X}

/-- Repetitions of one array test every rule allowing the full play. -/
theorem LeastHit.rule_iff (h : LeastHit x I) {P : Set ℕ → Prop} (hp : P univ) :
    Static x P ↔ ∀ f : ℕ → ℕ, ∃ H, P H ∧ f '' H ∈ I := by
  constructor
  · intro he f
    obtain ⟨s, hs, -, ht⟩ := h.joint
    obtain ⟨H, ⟨A, ha, hm⟩, hh⟩ := hits he (hs.reindex f)
    refine ⟨H, hh, ?_⟩
    rw [← ht .hit]
    refine ⟨A, ha, ?_⟩
    rintro _ ⟨i, hi, rfl⟩
    exact hm i hi
  refine fun he ↦ (Choice.static_iff hp).mpr fun s hs _ ↦ ?_
  obtain ⟨f, hf⟩ := h.least s hs
  obtain ⟨H, hh, ht⟩ := he f
  exact ⟨H, rowIdeal.lower (subset_preimage_image f H) (hf _ ht), hh⟩

/-- The spectrum consists of all ideals not above the designated one. -/
theorem LeastHit.static_iff (h : LeastHit x I) (hi : Law I) (hj : Law J) :
    Static x (· ∉ J) ↔ ¬ Below I J :=
  (h.rule_iff hj.proper).trans (not_below_iff hi hj).symm

/-- All ideals of times are tested on one and the same countable space. -/
theorem stable_spectrum (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) (ht : Tall I)
    (hs : StableSelectors I) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Model y ∧ Space .four Y ∧
      LeastHit y I ∧ ∀ J, Law J → ((∀ z : Y, Static z (· ∉ J)) ↔ ¬ Below I J) := by
  obtain ⟨Y, t, y, hy, h₄, he⟩ := leastHit h hi ht hs
  exact ⟨Y, t, y, hy, h₄, he, fun _ hj ↦ (hy.static_iff hj).trans (he.static_iff hi hj)⟩

/-- A conjunction of arbitrary size implies a stable tall timing rule
only through a premise that implies it alone. -/
theorem stable_implies_iff {ι : Type*} {F : ι → Set (Set ℕ)}
    (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) (ht : Tall I)
    (hs : StableSelectors I) (hf : ∀ i, Law (F i)) :
    (∀ (Y : Type) (_ : TopologicalSpace Y),
      (∀ i, ∀ y : Y, Static y (· ∉ F i)) → ∀ y : Y, Static y (· ∉ I)) ↔
      ∃ i, Below I (F i) := by
  constructor
  · intro he
    by_contra! hn
    obtain ⟨Y, t, y, -, -, -, hy⟩ := stable_spectrum h hi ht hs
    exact (hy I hi).mp (he Y t fun i ↦ (hy _ (hf i)).mpr (hn i)) (Below.refl I)
  rintro ⟨i, hb⟩ Y t he y
  exact static_of_below hi (hf i) hb (he i y)

/-- Appending a factor of Fin always gives a tall ideal. -/
theorem tall_fubini (hi : Law I) : Tall (fubini I) := by
  have h := (fin_below hi).fubini
  exact (tall_iff (law_fubini hi)).mpr fun he ↦
    (tall_iff (law_fubini law_fin)).mp tall_square (h.trans he)

/-- No Fubini hypothesis on the premise ideals is needed. -/
theorem implies_fubini_iff {ι : Type*} {F : ι → Set (Set ℕ)}
    (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) (hf : ∀ i, Law (F i)) :
    (∀ (Y : Type) (_ : TopologicalSpace Y),
      (∀ i, ∀ y : Y, Static y (· ∉ F i)) → ∀ y : Y, Static y (· ∉ fubini I)) ↔
      ∃ i, Below (fubini I) (F i) :=
  stable_implies_iff h (law_fubini hi) (tall_fubini hi) (stable_fubini hi) hf

end TopologyByExample.Alpha.Timing
