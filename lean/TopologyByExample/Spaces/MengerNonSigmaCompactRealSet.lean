/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Pseudo.Basic
public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.EventualBounds

/-!
# A Menger set of reals that is not σ-compact

The recorded theorem supplies a set `A` of reals of cardinality `𝔡` that is Menger and not
σ-compact. We fix one such set and study it as a space. The selection principle `Menger` of the
selection framework implies the winning condition `Wins .point .fin .sequence` of the cover games,
which is how the property is stated for spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Cardinal

namespace TopologyByExample.SatSEMengerSet

open CoverGames SelectionPrinciples CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

/-- The selection principle `Menger` yields a winning selection of the cover games. -/
theorem wins_of_menger (h : Menger X) : Wins .point .fin .sequence X := by
  classical
  have key : ∀ U : ℕ → Set (Set X), ∃ S : ℕ → Set (Set X),
      (∀ n, Legal .point (U n)) → (∀ n, S n ⊆ U n ∧ (S n).Finite) ∧
        Covers .point (⋃ n, S n) := by
    intro U
    by_cases hL : ∀ n, Legal .point (U n)
    · by_cases hu : ∃ n₀, Set.univ ∈ U n₀
      · obtain ⟨n₀, hn₀⟩ := hu
        refine ⟨fun n ↦ if n = n₀ then {Set.univ} else ∅, fun _ ↦ ⟨fun n ↦ ?_, ?_⟩⟩
        · by_cases hn : n = n₀
          · subst hn
            simpa using hn₀
          · simp [hn]
        · rintro s ⟨x, rfl⟩
          exact ⟨Set.univ, mem_iUnion.2 ⟨n₀, by simp⟩, Set.subset_univ _⟩
      · push Not at hu
        have hc : ∀ n, U n ∈ openCovers X := fun n ↦
          ⟨⟨(hL n).1, fun x ↦ by
            obtain ⟨u, hu, hxu⟩ := (hL n).2.2.2 {x} ⟨x, rfl⟩
            exact ⟨u, hu, hxu rfl⟩, hu n⟩, (hL n).2.1⟩
        obtain ⟨F, hF, hr⟩ := h U hc
        refine ⟨fun n ↦ ↑(F n), fun _ ↦ ⟨fun n ↦ ⟨hF n, (F n).finite_toSet⟩, ?_⟩⟩
        rintro s ⟨x, rfl⟩
        obtain ⟨u, hu, hxu⟩ := hr.toIsCover.covers x
        exact ⟨u, hu, singleton_subset_iff.2 hxu⟩
    · exact ⟨fun _ ↦ ∅, fun h' ↦ absurd h' hL⟩
  choose S hS using key
  refine ⟨⟨S, fun U V n hUV ↦ ?_, fun U hU ↦ hS U hU⟩⟩
  have : U = V := funext fun i ↦ hUV i trivial
  rw [this]

/-- A set of reals of cardinality `𝔡` that is Menger and not σ-compact, chosen by the existence
theorem. -/
def mengerSet : Set ℝ := ScaleSets.exists_real_menger_not_hurewicz_cardinal_d.choose

/-- The chosen set as a space, with the subspace topology from the real line. -/
abbrev MengerSetSpace : Type := ↥mengerSet

/-- The defining properties of the chosen set. -/
theorem spec : #mengerSet = dominatingNumber ∧
    SOne (gammaCovers mengerSet) (openCovers mengerSet) ∧ Menger mengerSet ∧
      ¬Hurewicz mengerSet ∧ ¬SigmaCompactSpace mengerSet :=
  ScaleSets.exists_real_menger_not_hurewicz_cardinal_d.choose_spec

/-- The chosen set has cardinality `𝔡`. -/
theorem cardinal : #MengerSetSpace = dominatingNumber := spec.1

/-- The chosen set is nonempty, since its cardinality is `𝔡`, which is positive. -/
instance nonempty : Nonempty MengerSetSpace := by
  rw [← mk_ne_zero_iff, cardinal]
  exact (aleph0_pos.trans
    (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber)).ne'

/-- The chosen set has at most the cardinality of the continuum. -/
theorem cardinal_le_continuum : #MengerSetSpace ≤ 𝔠 := cardinal ▸ dominatingNumber_le_continuum

/-- The chosen set is metrizable, as a subspace of the real line. -/
theorem metrizableSpace : TopologicalSpace.MetrizableSpace MengerSetSpace := inferInstance

/-- The chosen set is Menger. -/
theorem menger : Wins .point .fin .sequence MengerSetSpace := wins_of_menger spec.2.2.1

/-- The chosen set is not σ-compact. -/
theorem not_sigmaCompact : ¬ SigmaCompactSpace MengerSetSpace := spec.2.2.2.2

end TopologyByExample.SatSEMengerSet
