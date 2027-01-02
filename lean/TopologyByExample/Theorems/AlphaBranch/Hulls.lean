/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Departures
import all TopologyByExample.Spaces.PsiBranches
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Closed hulls characterizing α₂

An α₂ witness on rows of nodes determines a countable increasing
closed cover of the labels. Every row has infinitely many cylinders
missing any one member of that cover. Conversely, select diagonally
against successive closed sets to obtain an α₂ witness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

open PiNat

/-- Closed hull criterion for α₂ on a compactified branch family. -/
theorem two_iff_closed_hulls :
    Space .two (branches T).compactum ↔
      ∀ s : ℕ → Set ℕ, (∀ n, (s n).Infinite) →
        (∀ n, Avoids (range (branches T).trace) (s n)) →
        ∃ K : ℕ → Set Bits, (∀ j, IsClosed (K j)) ∧ Monotone K ∧ T ⊆ ⋃ j, K j ∧
          ∀ n j, {p ∈ s n | ∀ x ∈ K j, p ∉ range (prefixCode x)}.Infinite := by
  let A := range (branches T).trace
  rw [Psi.space_iff_selects (branches T).almostDisjoint (converges_iff A)]
  constructor
  · intro h s hi ha
    obtain ⟨B, -, -, -, hb, hB⟩ := h s (fun n ↦ ⟨to_countable _, hi n,
      (converges_iff _ _).mpr (ha n)⟩) (by simp)
    let K (j) := {x : Bits | ∀ p ∈ B, p ∈ range (prefixCode x) → p ≤ j}
    refine ⟨K, fun j ↦ ?_, fun _ _ hij _ hx p hp h' ↦ (hx p hp h').trans hij,
      fun x hx ↦ ?_, fun n j ↦ ?_⟩
    · apply isOpen_compl_iff.mp
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      have h' : ¬∀ p ∈ B, p ∈ range (prefixCode x) → p ≤ j := hx
      push Not at h'
      obtain ⟨p, hp, ⟨m, hm⟩, hj⟩ := h'
      apply mem_of_superset ((isOpen_cylinder (fun _ ↦ Bool) x m).mem_nhds
        (self_mem_cylinder x m))
      exact fun _ hy hz ↦ hj.not_ge (hz p hp ⟨m, (branches.code_eq hy).trans hm⟩)
    · have hf := (converges_iff _ _).mp hb _ (mem_range_self (⟨x, hx⟩ : T))
      obtain ⟨j, hj⟩ := hf.bddAbove
      exact mem_iUnion.mpr ⟨j, fun _ hp h' ↦ hj ⟨hp, h'⟩⟩
    have hi' : (s n ∩ B).Infinite := hB n
    refine (hi'.sdiff (finite_Iic j)).mono ?_
    rintro p ⟨⟨hp, hb⟩, hn⟩
    exact ⟨hp, fun _ hx h' ↦ hn (hx p hb h')⟩
  intro h s hs _
  obtain ⟨K, -, hm, hc, he⟩ := h s (fun n ↦ (hs n).2.1)
    (fun n ↦ (converges_iff _ _).mp (hs n).2.2)
  choose p hp h' using fun n j ↦ (he n j).exists_notMem_finite (finite_Iic j)
  let R (j) := (fun n ↦ p n j) '' Iic j
  let B := ⋃ j, R j
  have hi (n) : (s n ∩ B).Infinite := by
    intro hf
    obtain ⟨j, hj⟩ := hf.bddAbove
    have ha : p n (max n j) ∈ B :=
      mem_iUnion.mpr ⟨_, n, show n ≤ max n j from le_max_left _ _, rfl⟩
    exact h' n (max n j) ((hj ⟨(hp _ _).1, ha⟩).trans (le_max_right _ _))
  refine ⟨B, ?_, to_countable _, (hi 0).mono inter_subset_right,
    (converges_iff _ _).mpr ?_, hi⟩
  · refine iUnion_subset fun j ↦ ?_
    rintro _ ⟨n, -, rfl⟩
    exact mem_iUnion.mpr ⟨n, (hp _ _).1⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc x.property)
  refine ((finite_Iio j).biUnion (t := R) fun k _ ↦ (finite_Iic k).image _).subset ?_
  rintro a ⟨ha, hx⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp ha
  refine mem_iUnion₂.mpr ⟨k, show k < j from lt_of_not_ge fun h ↦ ?_, hk⟩
  obtain ⟨n, -, rfl⟩ := hk
  exact (hp n k).2 x.val (hm h hj) hx

end TopologyByExample.Alpha.Branch
