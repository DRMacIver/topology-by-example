/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompatibility.Compact
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Comparing productivity by individual compact tests

A comparison of the α₄ partners of two α₄ spaces can be tested on
compactified Ψ-spaces in the fourth gap alone. A space failing α₄
cannot distinguish the factors and an α₃ space always works.
The universal compactification reduces any other partner to tests
on single components.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Compatibility

open Replacement CompactSum

/-- The individual compact tests which are neither automatic successes
nor automatic failures. -/
abbrev Essential := {a : Family // Space .four (Piece a) ∧ ¬Space .three (Piece a)}

/-- At most two to the continuum many individual tests. -/
theorem essential_size : #Essential ≤ 2 ^ 𝔠 :=
  (mk_subtype_le _).trans_eq family_size

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem compare_one [Nonempty X] (hy : Space .four Y)
    (h : ∀ i : Essential, Space .four (Piece i.val × X) → Space .four (Piece i.val × Y))
    (a : Family) (hs : Space .four (X × Piece a)) : Space .four (Y × Piece a) := by
  have ha : Space .four (Piece a) := of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))
  apply (Alpha.space_iff (Homeomorph.prodComm _ _)).mpr
  by_cases ht : Space .three (Piece a)
  · exact three_four_prod ht hy
  exact h ⟨a, ha, ht⟩ ((Alpha.space_iff (Homeomorph.prodComm _ _)).mp hs)

/-- A single list of compact tests compares arbitrary classes of partners by inclusion. -/
theorem compare [Nonempty X] (hy : Space .four Y)
    (h : ∀ i : Essential, Space .four (Piece i.val × X) → Space .four (Piece i.val × Y))
    (Z : Type*) [TopologicalSpace Z] (hs : Space .four (Z × X)) :
    Space .four (Z × Y) := by
  by_cases ht : HasNontrivialConvergentSequence Z
  case neg => exact three_four_prod (two_three (one_two (Alpha.of_no_sequence ht))) hy
  obtain ⟨a, z, hi, _⟩ := ht.out
  have : Infinite Z := Infinite.of_injective a hi
  obtain ⟨_, _, i, _⟩ := cover z ∅ countable_empty
  have : Nonempty (Replacement.codes Z) := ⟨i⟩
  have : ∀ i : Replacement.codes Z, T2Space (Piece i.val) := fun _ ↦ hausdorff _
  let g := of_sequence ht
  have hx := (g.binary X .four).mpr ((Alpha.space_iff (Homeomorph.prodComm _ _)).mp hs)
  apply (Alpha.space_iff (Homeomorph.prodComm _ _)).mpr
  apply (g.binary Y .four).mp
  apply (stable (K := fun i : Replacement.codes Z ↦ Piece i.val) (k := .four) nofun).mpr
  intro j
  exact compare_one hy h j.val
    ((stable (K := fun i : Replacement.codes Z ↦ Piece i.val) (k := .four) nofun).mp hx j)

/-- The compact tests decide equality of partner classes, without any separation axiom. -/
theorem compare_iff [Nonempty X] [Nonempty Y] (hx : Space .four X) (hy : Space .four Y)
    (h : ∀ i : Essential, Space .four (Piece i.val × X) ↔ Space .four (Piece i.val × Y))
    (Z : Type*) [TopologicalSpace Z] : Space .four (Z × X) ↔ Space .four (Z × Y) :=
  ⟨compare hy (fun i ↦ (h i).mp) Z, compare hx (fun i ↦ (h i).mpr) Z⟩

end TopologyByExample.Alpha.Compatibility
