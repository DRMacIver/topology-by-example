/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowLabels
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Recognising rows with arbitrary attached spaces

Every generalization of a spine point off its own row has two incomparable
live specializations. Thus an autohomeomorphism that takes a spine point
to a spine point preserves its index, even if either attachment contains
infinite specialization chains. The distinct branch heights then identify
the rows whose roots map to spine points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

open CoreBase

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

private theorem below_spine {x : Space A S T} {r : A.Index} {n : ℕ}
    (hn : ¬ Rich x) (hs : x ⤳ row r (some n)) :
    ∃ m ≤ n, x = row r (some m) := by
  cases x with
  | base b =>
    have hb : (base b : Space A S T) ⤳ base r.1.val :=
      (base_specializes.mp hs).map continuous_base
    obtain ⟨y, z, hy, hz, h⟩ := site_rich (S := S) (T := T) r.1
    exact (hn ⟨y, z, hb.trans hy, hb.trans hz, h⟩).elim
  | row s i =>
    obtain ⟨j, he, hj⟩ := above_row hs
    obtain ⟨rfl, rfl⟩ := row.inj he
    cases i with
    | none => exact hj.elim
    | some m => exact ⟨m, hj, rfl⟩
  | left t =>
    obtain ⟨_, he, _⟩ := above_left hs
    cases he
  | right t =>
    obtain ⟨_, he, _⟩ := above_right hs
    cases he

variable (e : Space A S T ≃ₜ Space A S T)

private theorem index_le_of_spine_image {r s : A.Index} {n m : ℕ}
    (h : e (row r (some n)) = row s (some m)) : n ≤ m := by
  induction n generalizing m with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    have hstep : (row r (some n) : Space A S T) ⤳ row r (some (n + 1)) :=
      row_specializes.mpr (Nat.le_succ n)
    have hm := hstep.map e.continuous
    rw [h] at hm
    obtain ⟨j, hj, he⟩ := below_spine (mt (rich_iff e _).mp (row_not_rich _ _)) hm
    have hne : j ≠ m := by
      rintro rfl
      exact n.succ_ne_self (Option.some.inj (row.inj (e.injective (h.trans he.symm))).2)
    exact Nat.succ_le_of_lt ((ih he).trans_lt (lt_of_le_of_ne hj hne))

/-- Two spine points in the same orbit have the same index along their spines. -/
theorem index_eq_of_spine_image {r s : A.Index} {n m : ℕ}
    (h : e (row r (some n)) = row s (some m)) : n = m :=
  le_antisymm (index_le_of_spine_image e h)
    (index_le_of_spine_image e.symm (e.symm_apply_eq.mpr h.symm))

private theorem map_spine_of_root_image {r s : A.Index}
    (h : e (row r (some 0)) = row s (some 0)) (n : ℕ) :
    e (row r (some n)) = row s (some n) := by
  have hs : (row r (some 0) : Space A S T) ⤳ row r (some n) :=
    row_specializes.mpr (Nat.zero_le _)
  have hm := hs.map e.continuous
  rw [h] at hm
  obtain ⟨m, he⟩ := live_above_row hm ((live_iff e _).mpr (row_live _ _))
  rw [he, index_eq_of_spine_image e he]

private theorem code_le_of_root_image {r s : A.Index}
    (h : e (row r (some 0)) = row s (some 0)) : A.code r ≤ A.code s := by
  have hs : (row r (some (A.code r)) : Space A S T) ⤳ row r none :=
    row_specializes.mpr le_rfl
  have hm := hs.map e.continuous
  rw [map_spine_of_root_image e h, leaf_label e h] at hm
  exact row_specializes.mp hm

/-- A row is fixed pointwise if its root maps to a spine. -/
theorem row_fixed_of_root_image {r s : A.Index} {m : ℕ}
    (h : e (row r (some 0)) = row s (some m)) (i : Option ℕ) : e (row r i) = row r i := by
  have hm := index_eq_of_spine_image e h
  subst m
  have he : r = s := A.code.injective (le_antisymm (code_le_of_root_image e h)
    (code_le_of_root_image e.symm (e.symm_apply_eq.mpr h.symm)))
  subst s
  cases i with
  | none => exact leaf_label e h
  | some n => exact map_spine_of_root_image e h n

/-- The spine of a single row meets infinitely many orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬ FinitelyManyOrbitsSpace (Space A S T) := by
  intro h
  have := h.out
  refine @_root_.not_finite ℕ inferInstance ?_
  apply Finite.of_injective (fun n : ℕ ↦
    Quotient.mk (homeoOrbitSetoid (Space A S T)) (row (A.p, 0) (some n)))
  intro n m he
  obtain ⟨g, hg⟩ := Quotient.exact he
  exact index_eq_of_spine_image g hg

/-- The orbit of a positive spine point omits a generalization. -/
theorem not_openOrbitsSpace : ¬ OpenOrbitsSpace (Space A S T) := by
  intro h
  let r : A.Index := (A.p, 0)
  have hs : (row r (some 0) : Space A S T) ⤳ row r (some 1) :=
    row_specializes.mpr (Nat.zero_le _)
  obtain ⟨g, hg⟩ := hs.mem_open (h.out _) ⟨Homeomorph.refl _, rfl⟩
  exact Nat.one_ne_zero (index_eq_of_spine_image g hg)

end TopologyByExample.CoreCube.Space
