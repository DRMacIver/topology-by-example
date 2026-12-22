/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCovers
public import TopologyByExample.Theorems.OrbitMinima
import all TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.Theorems.NetworkMultiplicity
import Mathlib.Tactic.TypeStar

/-!
# Lindelöf spaces with countable minimal specialisation classes

Pseudonormality permits shrinking a cover near a countable minimal
specialisation class. A countable subcover of the shrunk sets then
yields a locally finite refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MinimalSeparation

variable {X : Type*} [TopologicalSpace X] [PseudonormalSpace X] [LindelofSpace X]

/-- Countable minimal specialisation classes give paracompactness. -/
theorem paracompact_of_minimal
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), (closure ({y} : Set X)).Countable ∧
      ∀ z ∈ closure ({y} : Set X), Inseparable z y) : ParacompactSpace X := by
  classical
  refine paracompactSpace_iff_sets.mpr fun U ho hc ↦ ?_
  rcases isEmpty_or_nonempty X with he | hne
  · exact ⟨∅, by simp, by rw [sUnion_empty, univ_eq_empty_iff.mpr he],
      fun x ↦ isEmptyElim x, by simp⟩
  have shrink (x : X) : ∃ u ∈ U, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ closure W ⊆ u := by
    obtain ⟨y, hy, hcount, hmin⟩ := h x
    obtain ⟨u, hu, hyu⟩ := mem_sUnion.mp (hc.ge (mem_univ y))
    have hsub : closure ({y} : Set X) ⊆ u :=
      fun z hz ↦ (hmin z hz).specializes.mem_open (ho _ hu) hyu
    obtain ⟨W, V, hw, hv, hcw, hcv, hd⟩ := PseudonormalSpace.out hcount isClosed_closure
      (ho _ hu).isClosed_compl (disjoint_compl_right.mono_left hsub)
    refine ⟨u, hu, W, hw, (specializes_iff_mem_closure.mpr hy).mem_open hw
      (hcw (subset_closure rfl)), fun _ hz ↦ ?_⟩
    exact by_contra fun hn ↦ disjoint_left.mp (hd.closure_left hv) hz (hcv hn)
  choose u hu W hw hx hsub using shrink
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover W hw
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let A (n : ℕ) := u (f n) \ ⋃ i ∈ Iio n, closure (W (f i))
  have ha (n : ℕ) : IsOpen (A n) :=
    (ho _ (hu _)).sdiff ((finite_Iio n).isClosed_biUnion fun _ _ ↦ isClosed_closure)
  have hit (x : X) : ∃ n, x ∈ W (f n) := mem_iUnion.mp (hf (mem_univ x))
  have hlf : LocallyFinite A := by
    intro x
    obtain ⟨k, hk⟩ := hit x
    refine ⟨W (f k), (hw _).mem_nhds hk, (finite_Iic k).subset fun n ⟨z, hza, hzw⟩ ↦ ?_⟩
    exact le_of_not_gt fun hkn ↦ hza.2 (mem_biUnion (mem_Iio.mpr hkn) (subset_closure hzw))
  refine ⟨range A, forall_mem_range.mpr ha, eq_univ_of_forall fun x ↦ ?_, hlf.on_range,
    forall_mem_range.mpr fun n ↦ ⟨u (f n), hu _, sdiff_subset⟩⟩
  have hex : ∃ n, x ∈ closure (W (f n)) := (hit x).imp fun _ hx ↦ subset_closure hx
  refine mem_sUnion.mpr ⟨_, mem_range_self (Nat.find hex), hsub _ (Nat.find_spec hex), ?_⟩
  intro hm
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
  exact Nat.find_min hex hi hxi

/-- Closed specialisations are singleton minimal classes. -/
theorem paracompact_of_closedPoints (h : ∀ x : X, ∃ y : X, x ⤳ y ∧ IsClosed ({y} : Set X)) :
    ParacompactSpace X := by
  apply paracompact_of_minimal
  intro x
  obtain ⟨y, hy, hc⟩ := h x
  refine ⟨y, specializes_iff_mem_closure.mp hy, ?_⟩
  rw [hc.closure_eq]
  exact ⟨countable_singleton _, by rintro z (rfl : z = y); exact Inseparable.rfl⟩

/-- Closed specialisations supplied by the van Douwen D-space property. -/
theorem paracompact_of_vanDouwen (h : VanDouwenDSpace X) : ParacompactSpace X := by
  apply paracompact_of_closedPoints
  intro x
  obtain ⟨y, hc, hy⟩ := ForbiddenTriples.closed_specialization X h x
  exact ⟨y, specializes_iff_mem_closure.mpr hy, hc⟩

/-- Closed specialisations supplied by the fixed-point property. -/
theorem paracompact_of_fixedPoint [FixedPointProperty X] : ParacompactSpace X :=
  paracompact_of_closedPoints FixedPointProperty.closed_specialization

/-- Finite orbit height supplies minimal specialisations with countable closures. -/
theorem paracompact_of_orbits [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] :
    ParacompactSpace X := by
  apply paracompact_of_minimal
  intro x
  obtain ⟨y, hy, hm⟩ := OrbitMinima.minimal x
  exact ⟨y, hy, (NetworkMultiplicity.torsion y).mono fun z hz ↦ hm z hz, hm⟩

end TopologyByExample.MinimalSeparation
