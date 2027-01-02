/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Prime
import all TopologyByExample.Spaces.PsiBranches
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Internal first-difference selection on the branch labels

The row attached to a label consists of its first-departure nodes
at prescribed levels. No path meets such a row twice. After applying
α₂, discard levels below the row index. Each labelled path now sees
only finitely many rows of the selection.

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

/-- Every sequence of labels with prescribed infinite sets of levels
can be thinned to infinite sets of levels such that each label has
the prescribed first difference only finitely often. -/
@[expose] def SelectsDepartures (T : Set Bits) : Prop :=
  ∀ (y : ℕ → T) (L : ℕ → Set ℕ), (∀ n, (L n).Infinite) →
    ∃ M : ℕ → Set ℕ, (∀ n, M n ⊆ L n ∧ (M n).Infinite) ∧
      ∀ x : T, {n | x.val ≠ (y n).val ∧ firstDiff x.val (y n).val ∈ M n}.Finite

private def flipAt (y : Bits) (k : ℕ) : Bits := fun i ↦ if i = k then !(y i) else y i

private def departure (y : Bits) (k : ℕ) := prefixCode (flipAt y k) (k + 1)

private theorem departure_injective (y : Bits) : Injective (departure y) :=
  fun _ _ he ↦ Nat.succ.inj (prefixCode_length he)

private theorem departure_mem_iff {x y : Bits} {k : ℕ} :
    departure y k ∈ range (prefixCode x) ↔ x ≠ y ∧ firstDiff x y = k := by
  constructor
  · rintro ⟨m, hm⟩
    have hm' : m = k + 1 := prefixCode_length hm
    have hk : x k ≠ y k := by
      have h : x k = flipAt y k k := prefixCode_agree hm (by omega)
      simp [h, flipAt]
    have hne : x ≠ y := fun h ↦ hk (congrFun h k)
    refine ⟨hne, le_antisymm (le_of_not_gt fun h ↦ hk (apply_eq_of_lt_firstDiff h))
      ((mem_cylinder_iff_le_firstDiff hne k).mp ?_)⟩
    refine mem_cylinder_iff.mpr fun i hi ↦ ?_
    have h : x i = flipAt y k i := prefixCode_agree hm (by omega)
    simpa only [flipAt, ite_eq_right hi.ne] using h
  rintro ⟨hne, rfl⟩
  refine ⟨_, branches.code_eq (mem_cylinder_iff.mpr fun i hi ↦ ?_)⟩
  by_cases he : i = firstDiff x y
  · subst i
    have hn := apply_firstDiff_ne hne
    simp only [flipAt, ite_true]
    cases hx : x (firstDiff x y) <;> cases hy : y (firstDiff x y) <;> simp_all
  simpa only [flipAt, ite_eq_right he] using
    (apply_eq_of_lt_firstDiff (x := x) (y := y) (n := i) (by omega))

/-- A necessary internal test for α₂ of compactified branches. -/
theorem selectsDepartures_of_two (h : Space .two (branches T).compactum) :
    SelectsDepartures T := by
  intro y L hi
  let s (n) := departure (y n).val '' L n
  let A := range (branches T).trace
  have ha (n) : Avoids A (s n) := by
    rintro _ ⟨x, rfl⟩
    refine (finite_singleton (departure (y n).val (firstDiff x.val (y n).val))).subset ?_
    rintro _ ⟨⟨k, -, rfl⟩, hk⟩
    exact congrArg _ (departure_mem_iff.mp hk).2.symm
  have hs := (Psi.space_iff_selects (branches T).almostDisjoint (converges_iff A)).mp h
  obtain ⟨B, -, -, -, hb, hB⟩ := hs s (fun n ↦ ⟨to_countable _,
    (hi n).image (departure_injective _).injOn, (converges_iff _ _).mpr (ha n)⟩) (by simp)
  let M (n) := {k ∈ L n | departure (y n).val k ∈ B}
  refine ⟨fun n ↦ M n \ Iio n, fun n ↦ ⟨fun _ hk ↦ hk.1.1, ?_⟩, fun x ↦ ?_⟩
  · refine Set.Infinite.sdiff ?_ (finite_Iio n)
    apply Set.Infinite.of_image (departure (y n).val)
    refine (hB n).mono ?_
    rintro _ ⟨⟨k, hk, rfl⟩, h'⟩
    exact ⟨k, ⟨hk, h'⟩, rfl⟩
  have hf := (converges_iff _ _).mp hb _ (mem_range_self x)
  obtain ⟨N, hN⟩ := (hf.image (fun p ↦ (FullTree.repr p).2)).bddAbove
  refine (finite_Iic N).subset ?_
  rintro n ⟨hn, hk, h'⟩
  have hp := (departure_mem_iff (x := x.val) (y := (y n).val)).mpr ⟨hn, rfl⟩
  have hl := hN (mem_image_of_mem _ ⟨hk.2, hp⟩)
  simp only [departure, FullTree.repr_length] at hl
  exact (le_of_not_gt (show ¬firstDiff x.val (y n).val < n from h')).trans
    ((Nat.le_succ _).trans hl)

end TopologyByExample.Alpha.Branch
