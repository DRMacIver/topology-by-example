/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealForcing.JoinTests
public import TopologyByExample.Theorems.IdealForcing.CountableSectionProper
public import TopologyByExample.Theorems.IdealForcing.CountableSectionTests

/-!
# One join with two failures and atomless factors

The first projection witnesses the failure of the bounding test. Taking
its zero sets witnesses splitting. Conversely, inside either factor we
can work over a single point and use a Cantor subset of that fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.IdealForcing

open Representation

private abbrev X := ℕ → ℕ
private abbrev Y := ℕ → Bool
private abbrev Z := X × Y
private abbrev J := {A : Set Y | A.Countable}
private abbrev M := {A : Set X | IsMeagre A}
private abbrev K := sumIdeal M (vertical J)

private theorem uncountable : ¬(univ : Set Y).Countable := by
  simpa only [range_id] using not_countable_cantor_range (g := id) injective_id

private theorem countable_ideal : IsSigmaIdealOn J :=
  ⟨Set.countable_empty, uncountable, fun _ _ h h' ↦ Set.Countable.mono h' h,
    fun _ h ↦ countable_iUnion h⟩

private theorem positive : univ ∉ K := by
  rintro ⟨B, _, hb, hm⟩
  apply (meagre_borel_ideal X).1.2.1
  refine IsMeagre.mono ?_ hm
  exact fun _ _ hc ↦ uncountable (Set.Countable.mono (fun _ _ ↦ hb trivial) hc)

private theorem projection (E : Set Z) (he : IsBorelSet E) (hp : E ∉ K) :
    ¬IsMeagre (Prod.fst '' E) := by
  intro hm
  apply hp
  refine ⟨E, he, Subset.rfl, hm.mono ?_⟩
  intro x hx
  by_contra hn
  apply hx
  exact countable_empty.mono fun y hy ↦ hn ⟨(x, y), hy, rfl⟩

/-- The Borel hull of the meagre-by-countable Fubini product is
nontrivial, fails bounding and adds a splitting real. -/
theorem meagre_countable_join_fails :
    let L := sumIdeal {A : Set (ℕ → ℕ) | IsMeagre A}
      (vertical {A : Set (ℕ → Bool) | A.Countable})
    univ ∉ L ∧ ¬IsBoundingIdealForcing ((ℕ → ℕ) × (ℕ → Bool)) L ∧
      ¬AddsNoSplitting ((ℕ → ℕ) × (ℕ → Bool)) L :=
  ⟨positive, failure_of_nonmeagre_projection positive continuous_fst projection⟩

/-- Under CH the same two proper bounding non-splitting forcings witness
both failures for the join. The factors contain every singleton. Each is
a countable-section ideal, so its conditions split into disjoint refinements. -/
theorem countable_section_join_of_ch (hc : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ S T : Set (ℕ → ℕ), S.Nonempty ∧ T.Nonempty ∧ Disjoint S T ∧
      let I := countableSections S
      let J := countableSections T
      IsBorelSigmaIdeal I ∧ IsBorelSigmaIdeal J ∧
      (∀ z, {z} ∈ I) ∧ (∀ z, {z} ∈ J) ∧
      ProperBoundingNonSplitting ((ℕ → ℕ) × (ℕ → Bool)) I ∧
      ProperBoundingNonSplitting ((ℕ → ℕ) × (ℕ → Bool)) J ∧
      joinIdeal I J = sumIdeal {A : Set (ℕ → ℕ) | IsMeagre A}
        (vertical {A : Set (ℕ → Bool) | A.Countable}) ∧
      univ ∉ joinIdeal I J ∧
      ¬IsBoundingIdealForcing ((ℕ → ℕ) × (ℕ → Bool)) (joinIdeal I J) ∧
      ¬AddsNoSplitting ((ℕ → ℕ) × (ℕ → Bool)) (joinIdeal I J) := by
  have hpt (x : X) : IsMeagre ({x} : Set X) := by
    apply bounded_meagre x
    rintro _ rfl _
    exact le_rfl
  obtain ⟨S, T, hs, ht, hst, hi, hj, he⟩ :=
    fubini_join hc (meagre_borel_ideal X) hpt countable_ideal
  have both {U : Set X} (hu : U.Nonempty) :
      ProperBoundingNonSplitting Z (countableSections U) :=
    ⟨countable_section_proper hu, countable_section_bounding U,
      countable_section_nonsplitting U⟩
  refine ⟨S, T, hs, ht, hst, hi, hj, CountableSection.singleton_mem _,
    CountableSection.singleton_mem _, both hs, both ht, he.symm, ?_⟩
  change K = joinIdeal (countableSections S) (countableSections T) at he
  rw [← he]
  exact meagre_countable_join_fails

end TopologyByExample.IdealForcing
