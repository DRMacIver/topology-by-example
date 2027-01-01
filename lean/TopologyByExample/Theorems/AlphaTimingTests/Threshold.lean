/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Omit

/-!
# The exact number of ideal tests required

A detecting family has size 2^𝔠, and the family of all maximal
ideals works for each of the three questions. The sharp lower
bounds hold even among countable spaces in the respective gaps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Timing.Ultra

open SetTheory CardinalCharacteristics Choice

/-- A family of tail rules detects α₁. -/
def TailTests (F : Set (Set (Set ℕ))) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (x : X), (∀ J ∈ F, StaticTails x (· ∉ J)) → Selects .one x

/-- A family of point-reply rules detects α₂. -/
def PointTests (F : Set (Set (Set ℕ))) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (x : X), (∀ J ∈ F, Static x (· ∉ J)) → Selects .two x

/-- A family of infinite-intersection rules detects α₂. -/
def InfiniteTests (F : Set (Set (Set ℕ))) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (x : X), (∀ J ∈ F, InfiniteHits x (· ∉ J)) → Selects .two x

variable {F : Set (Set (Set ℕ))}

/-- A detecting family in any of the three senses must have the
largest possible cardinality. -/
theorem tests_card (h : pseudoIntersectionNumber = 𝔠) (hf : ∀ J ∈ F, Law J)
    (he : TailTests F ∨ PointTests F ∨ InfiniteTests F) : #F = 2 ^ 𝔠 := by
  refine le_antisymm ?_ (le_of_not_gt fun hc ↦ ?_)
  · have hw := mk_set_le F
    rwa [mk_set, mk_set_nat] at hw
  rcases he with he | he
  · obtain ⟨X, _, x, hm, -, hn, hw⟩ := omit_first h hf hc
    exact hn ((space_iff_at hm.isolated _).mpr (he X x fun J hj ↦ hw J (hf _ hj) (.inl hj)))
  obtain ⟨X, _, x, hm, -, hn, hw⟩ := omit_third h hf hc
  apply hn
  apply (space_iff_at hm.isolated _).mpr
  rcases he with he | he
  · exact he X x fun J hj ↦ (hw J (hf _ hj) (.inl hj)).1
  exact he X x fun J hj ↦ (hw J (hf _ hj) (.inl hj)).2

/-- All maximal ideals on ℕ containing the finite sets. -/
def maxima : Set (Set (Set ℕ)) :=
  {J | ∃ q, IsFreeUltrafilter q ∧ J = dual q}

/-- Maximal ideals give legitimate tests. -/
theorem maxima_law : ∀ J ∈ maxima, Law J := by
  rintro _ ⟨q, hq, rfl⟩
  exact law hq

/-- Maximal ideals suffice for every kind of test. This direction
does not use a hypothesis on the pseudointersection number. -/
theorem maxima_tests : TailTests maxima ∧ PointTests maxima ∧ InfiniteTests maxima := by
  have hc : Covers maxima :=
    fun q hq ↦ ⟨dual q, ⟨q, hq, rfl⟩, Below.refl _⟩
  refine ⟨?_, fun _ _ _ ↦ hc.two maxima_law, fun _ _ _ ↦ hc.two_of_infinite maxima_law⟩
  intro X _ x h
  apply staticTails_ultrafilters_iff.mp
  intro p hp
  rw [← positive p]
  exact h _ ⟨p, hp, rfl⟩

/-- The optimal cardinality is attained simultaneously by maximal ideals. -/
theorem exact_size (h : pseudoIntersectionNumber = 𝔠) :
    ∃ F : Set (Set (Set ℕ)), (∀ J ∈ F, Law J) ∧ #F = 2 ^ 𝔠 ∧
      TailTests F ∧ PointTests F ∧ InfiniteTests F :=
  ⟨maxima, maxima_law, tests_card h maxima_law (.inl maxima_tests.1), maxima_tests⟩

end TopologyByExample.Alpha.Timing.Ultra
