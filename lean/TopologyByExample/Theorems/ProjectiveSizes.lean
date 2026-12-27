/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.TinyBundle005
import TopologyByExample.Theorems.TinyBundle007
import TopologyByExample.Theorems.TinyBundle014
import TopologyByExample.Theorems.CpFanIndexed
import all TopologyByExample.Theorems.CoverGames

/-!
# Cardinal bounds for projective selection principles

Small separable metrizable images are Hurewicz below the bounding number
and Menger below the dominating number. Discrete spaces of the threshold
sizes already map continuously onto the relevant counterexamples in
Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace Cardinal

namespace TopologyByExample

open SelectionPrinciples CoverGames CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The selection and unrestricted-memory game formulations of Menger agree.
For a cover containing the whole space one move suffices. -/
theorem CoverGames.menger_iff_selection :
    Wins .point .fin .sequence X ↔ SelectionPrinciples.Menger X := by
  classical
  constructor
  · intro h U hu
    obtain ⟨F, _, hw⟩ := h.out
    have hl (n : ℕ) : Legal .point (U n) := by
      refine ⟨(hu n).nonempty, (hu n).isOpen, fun he ↦ (he rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨A, ha, hx⟩ := (hu n).covers x
      exact ⟨A, ha, singleton_subset_iff.mpr hx⟩
    obtain ⟨hs, hc⟩ := hw U hl
    have ht (n) : (F U n).Finite := (hs n).2
    have he (n) : ((ht n).toFinset : Set (Set X)) = F U n := (ht n).coe_toFinset
    refine ⟨fun n ↦ (ht n).toFinset, fun n ↦ by rw [he]; exact (hs n).1, ?_⟩
    simp only [he]
    have hv (x) : ∃ A ∈ ⋃ n, F U n, x ∈ A := by
      obtain ⟨A, ha, hx⟩ := hc {x} ⟨x, rfl⟩
      exact ⟨A, ha, hx (mem_singleton _)⟩
    obtain ⟨x⟩ := (hu 0).toIsCover.nonempty_type
    obtain ⟨A, ha, _⟩ := hv x
    refine ⟨⟨⟨A, ha⟩, hv, ?_⟩, ?_⟩
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact (hu n).not_univ ((hs n).1 hn)
    intro V hV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hV
    exact (hu n).isOpen V ((hs n).1 hn)
  intro h
  apply Wins.of_selections
  intro U hu
  by_cases he : ∃ n, Set.univ ∈ U n
  · obtain ⟨n, hn⟩ := he
    refine ⟨fun i ↦ if i = n then {Set.univ} else ∅, ?_, fun s _ ↦
      ⟨Set.univ, mem_iUnion.mpr ⟨n, by simp⟩, subset_univ s⟩⟩
    intro i
    by_cases hi : i = n
    · subst i
      simp only [↓reduceIte]
      exact ⟨singleton_subset_iff.mpr hn, finite_singleton _⟩
    simp only [ite_eq_right hi]
    exact ⟨empty_subset _, finite_empty⟩
  have ho (n : ℕ) : SelectionPrinciples.IsOpenCover (U n) := by
    refine ⟨⟨(hu n).1, fun x ↦ ?_, fun hn ↦ he ⟨n, hn⟩⟩, (hu n).2.1⟩
    obtain ⟨A, ha, hx⟩ := (hu n).2.2.2 {x} ⟨x, rfl⟩
    exact ⟨A, ha, hx (mem_singleton _)⟩
  obtain ⟨V, hs, hv⟩ := h U ho
  refine ⟨fun n ↦ V n, fun n ↦ ⟨hs n, (V n).finite_toSet⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨A, ha, hx⟩ := (show SelectionPrinciples.IsOpenCover _ from hv).covers x
  exact ⟨A, ha, singleton_subset_iff.mpr hx⟩

omit [TopologicalSpace X] in
/-- A bound on the source cardinality also bounds the size of any small image. -/
theorem Projectively.smaller_of_surjection {Y : Type} {f : X → Y} (hs : Surjective f)
    {κ : Cardinal} (h : #X < lift.{u} κ) : #Y < κ := by
  have ht := lift_mk_le_lift_mk_of_surjective hs
  rw [lift_uzero] at ht
  exact lift_lt.mp (ht.trans_lt h)

/-- A discrete space with a projective property is smaller than any nonempty
separable metrizable counterexample. -/
theorem Projectively.smaller_of_discrete [DiscreteTopology X]
    {P : ∀ Y : Type, [TopologicalSpace Y] → Prop} (h : Projectively P X)
    {Y : Type} [TopologicalSpace Y] [SeparableSpace Y] [MetrizableSpace Y]
    [Nonempty Y] (hn : ¬P Y) : #X < lift.{u} #Y := by
  by_contra! hs
  obtain ⟨e⟩ : Nonempty (Y ↪ X) := lift_mk_le'.mp (by rw [lift_uzero]; exact hs)
  exact hn (h Y (invFun e) continuous_of_discreteTopology (invFun_surjective e.injective))

/-- A space smaller than the dominating number is projectively Menger. -/
theorem ProjectivelyMenger.of_small (h : #X < lift.{u} dominatingNumber) :
    ProjectivelyMenger X := by
  intro Y _ _ _ f _ hs
  let := metrizableSpaceMetric Y
  exact menger_iff_selection.mpr (menger_of_cardinal_lt_dominatingNumber
    (Projectively.smaller_of_surjection hs h))

/-- A space smaller than the bounding number is projectively Hurewicz. -/
theorem ProjectivelyHurewicz.of_small (h : #X < lift.{u} boundingNumber) :
    ProjectivelyHurewicz X := by
  intro Y _ _ _ f _ hs
  let := metrizableSpaceMetric Y
  exact hurewicz_of_cardinal_lt_boundingNumber (Projectively.smaller_of_surjection hs h)

/-- Exact size criterion for a discrete space to be projectively Menger. -/
theorem ProjectivelyMenger.discrete_iff [DiscreteTopology X] :
    ProjectivelyMenger X ↔ #X < lift.{u} dominatingNumber := by
  refine ⟨fun h ↦ ?_, of_small⟩
  obtain ⟨D, hd, he⟩ := exists_dominating_cardinal_eq
  obtain ⟨f, hf, _⟩ := hd (fun _ ↦ 0)
  have : Nonempty D := ⟨⟨f, hf⟩⟩
  rw [← he]
  exact Projectively.smaller_of_discrete h (Y := D) fun hm ↦ not_menger_of_dominating hd
    (menger_iff_selection.mp hm)

/-- Exact size criterion for a discrete space to be projectively Hurewicz. -/
theorem ProjectivelyHurewicz.discrete_iff [DiscreteTopology X] :
    ProjectivelyHurewicz X ↔ #X < lift.{u} boundingNumber := by
  refine ⟨fun h ↦ ?_, of_small⟩
  obtain ⟨F, hf, he⟩ := exists_unbounded_cardinal_eq
  have : Nonempty F := by
    by_contra hn
    exact hf ⟨fun _ ↦ 0, fun f hm ↦ (hn ⟨⟨f, hm⟩⟩).elim⟩
  rw [← he]
  exact Projectively.smaller_of_discrete h (Y := F) (not_hurewicz_of_unbounded hf)

/-- A projectively Menger discrete space has cardinality below the continuum. -/
theorem ProjectivelyMenger.small_discrete [DiscreteTopology X] (h : ProjectivelyMenger X) :
    #X < 𝔠 := by
  have hl := lift_le.{u, 0}.mpr dominatingNumber_le_continuum
  rw [lift_continuum] at hl
  exact (discrete_iff.mp h).trans_le hl

/-- Above ℵ₁ for the dominating number, all spaces of size ℵ₁ are projectively Menger. -/
theorem ProjectivelyMenger.of_aleph_one (hd : ¬ dominatingNumber = aleph 1)
    (h : #X = aleph 1) : ProjectivelyMenger X := by
  apply of_small
  have ht : aleph 1 < dominatingNumber := lt_of_le_of_ne
    (aleph_one_le_boundingNumber.trans boundingNumber_le_dominatingNumber) (Ne.symm hd)
  rw [h]
  simpa using lift_lt.{0, u}.mpr ht

/-- When the dominating number is ℵ₁, discrete projectively Menger spaces are countable. -/
theorem ProjectivelyMenger.countable_of_discrete (hd : dominatingNumber = aleph 1)
    [DiscreteTopology X] (h : ProjectivelyMenger X) : Countable X := by
  have ht := discrete_iff.mp h
  rw [hd, lift_aleph, Ordinal.lift_one] at ht
  exact mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ht)

/-- Above ℵ₁ for the bounding number, all spaces of size ℵ₁ are projectively Hurewicz. -/
theorem ProjectivelyHurewicz.of_aleph_one (hb : ¬ boundingNumber = aleph 1)
    (h : #X = aleph 1) : ProjectivelyHurewicz X := by
  apply of_small
  have ht : aleph 1 < boundingNumber :=
    lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb)
  rw [h]
  simpa using lift_lt.{0, u}.mpr ht

/-- When the bounding number is ℵ₁, discrete projectively Hurewicz spaces are countable. -/
theorem ProjectivelyHurewicz.countable_of_discrete (hb : boundingNumber = aleph 1)
    [DiscreteTopology X] (h : ProjectivelyHurewicz X) : Countable X := by
  have ht := discrete_iff.mp h
  rw [hb, lift_aleph, Ordinal.lift_one] at ht
  exact mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ht)

end TopologyByExample
