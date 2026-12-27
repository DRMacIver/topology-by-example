/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveSizes
public import TopologyByExample.Axioms.MeagreCovering
import TopologyByExample.Theorems.CpFanIndexed
import all TopologyByExample.Theorems.CoverGames

/-!
# The covering number of the meagre ideal and projective Rothberger selection

A common match for an indexed family of functions chooses one label from
each cover. In the other direction, coordinate covers of a Baire-space
image turn a Rothberger selection into a common match.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

open CoverGames CardinalCharacteristics

private theorem enumerate_moves {Y : Type} [TopologicalSpace Y] [LindelofSpace Y]
    {U : Set (Set Y)} (h : Legal .point U) :
    ∃ V : ℕ → Set Y, (∀ k, V k ∈ U) ∧ ∀ y, ∃ k, y ∈ V k := by
  have : Nonempty U := h.1.to_subtype
  obtain ⟨e, hs⟩ := isLindelof_univ.indexed_countable_subcover
    (fun W : U ↦ W.val) (fun W ↦ h.2.1 _ W.property) (by
      intro y _
      obtain ⟨W, hw, hy⟩ := h.2.2.2 {y} ⟨y, rfl⟩
      exact mem_iUnion.mpr ⟨⟨W, hw⟩, hy (mem_singleton _)⟩)
  exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property, fun y ↦ mem_iUnion.mp (hs (mem_univ y))⟩

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Spaces smaller than the covering number of the meagre ideal are
projectively Rothberger. -/
theorem ProjectivelyRothberger.of_small (h : #X < lift.{u} meagreCoveringNumber) :
    ProjectivelyRothberger X := by
  intro Y _ _ _ f _ hs
  let := metrizableSpaceMetric Y
  have ha := hasCommonMatch_iff.mpr (Projectively.smaller_of_surjection hs h)
  apply Wins.of_selections
  intro U hu
  choose V hv hc using fun n ↦ enumerate_moves (hu n)
  choose d hd using fun y n ↦ hc n y
  obtain ⟨g, hg⟩ := ha Y le_rfl d
  refine ⟨fun n ↦ {V n (g n)}, fun n ↦
    ⟨singleton_subset_iff.mpr (hv _ _), _, rfl⟩, ?_⟩
  rintro _ ⟨y, rfl⟩
  obtain ⟨n, hn⟩ := hg y
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_singleton _⟩,
    singleton_subset_iff.mpr (hn.symm ▸ hd y n)⟩

/-- Exact size criterion for a discrete space to be projectively Rothberger. -/
theorem ProjectivelyRothberger.discrete_iff [DiscreteTopology X] :
    ProjectivelyRothberger X ↔ #X < lift.{u} meagreCoveringNumber := by
  refine ⟨fun h ↦ ?_, of_small⟩
  by_contra! hs
  apply lt_irrefl meagreCoveringNumber
  apply hasCommonMatch_iff.mp
  intro I hi f
  rcases isEmpty_or_nonempty I with he | he
  · exact ⟨fun _ ↦ 0, fun i ↦ isEmptyElim i⟩
  have hr : Wins .point .one .sequence (range f) := by
    by_contra hn
    exact (Projectively.smaller_of_discrete h (Y := range f) hn).not_ge
      ((lift_le.mpr (mk_range_le.trans hi)).trans hs)
  let U (n k : ℕ) := {x : range f | x.val n = k}
  have hl (n : ℕ) : Legal .point (range (U n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr fun k ↦ ?_,
      fun he ↦ False.elim (he rfl), ?_⟩
    · exact (isOpen_discrete ({k} : Set ℕ)).preimage
        (show Continuous (fun x : range f ↦ x.val n) from
          (continuous_apply n).comp continuous_subtypeVal)
    rintro _ ⟨x, rfl⟩
    exact ⟨_, mem_range_self (x.val n), singleton_subset_iff.mpr rfl⟩
  obtain ⟨F, _, hf⟩ := hr.out
  obtain ⟨ht, hw⟩ := hf _ hl
  have hlabel (n) : ∃ k, F (fun j ↦ range (U j)) n = {U n k} := by
    obtain ⟨A, ha⟩ := (ht n).2
    obtain ⟨k, hk⟩ := (ht n).1 (ha.symm ▸ mem_singleton A)
    exact ⟨k, by rw [ha, hk]⟩
  choose g hg using hlabel
  refine ⟨g, fun i ↦ ?_⟩
  obtain ⟨A, ha, hm⟩ := hw {rangeFactorization f i} ⟨_, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  rw [hg, mem_singleton_iff] at hn
  subst A
  exact ⟨n, (show f i n = g n from hm (mem_singleton _)).symm⟩

/-- Above ℵ₁ for the covering number, every space of size ℵ₁ is projectively Rothberger. -/
theorem ProjectivelyRothberger.of_aleph_one (hm : ¬ meagreCoveringNumber = aleph 1)
    (h : #X = aleph 1) : ProjectivelyRothberger X := by
  apply of_small
  have ht : aleph 1 < meagreCoveringNumber :=
    lt_of_le_of_ne aleph_one_le_meagreCoveringNumber (Ne.symm hm)
  rw [h]
  simpa using lift_lt.{0, u}.mpr ht

/-- When the covering number is ℵ₁, every discrete projectively Rothberger space
is countable. -/
theorem ProjectivelyRothberger.countable_of_discrete (hm : meagreCoveringNumber = aleph 1)
    [DiscreteTopology X] (h : ProjectivelyRothberger X) : Countable X := by
  have ht := discrete_iff.mp h
  rw [hm, lift_aleph, Ordinal.lift_one] at ht
  exact mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ht)

end TopologyByExample
