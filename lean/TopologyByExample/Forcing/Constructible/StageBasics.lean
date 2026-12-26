/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Data.List.GetD
public import TopologyByExample.Forcing.Constructible.Hierarchy
public import TopologyByExample.Forcing.Satisfaction.CodedFormulasDefinable

/-!
# Elements of the constructible levels

Finite sets and hereditarily finite sets in the levels `L_α`. A subset of a level which is defined
by a formula with parameters in the level is an element of the next level.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Helper: ordinal addition `α + n` via `n`-fold `Order.succ`. -/
def ordAddNat (α : Ordinal.{u}) : ℕ → Ordinal.{u}
  | 0 => α
  | n + 1 => Order.succ (ordAddNat α n)

theorem ordAddNat_le_of_le {α : Ordinal.{u}} {m n : ℕ} (h : m ≤ n) :
    ordAddNat α m ≤ ordAddNat α n := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact le_trans ih (Order.le_succ _)

theorem ordAddNat_lt_limit {α lam : Ordinal.{u}} (hα : α < lam)
    (hns : ∀ β, lam ≠ Order.succ β) (n : ℕ) : ordAddNat α n < lam := by
  induction n with
  | zero => exact hα
  | succ n ih =>
    rcases lt_or_eq_of_le (Order.succ_le_of_lt ih) with hlt | heq
    · exact hlt
    · exact (hns _ heq.symm).elim

theorem ordAddNat_zero_lt_omega0 (n : ℕ) : ordAddNat (0 : Ordinal.{u}) n < Ordinal.omega0 := by
  induction n with
  | zero => exact Ordinal.omega0_pos
  | succ n ih =>
    have hns : ∀ β : Ordinal.{u}, Ordinal.omega0 ≠ Order.succ β := fun β h => by
      have h1 := Ordinal.isSuccLimit_omega0.succ_lt (h ▸ Order.lt_succ β)
      exact lt_irrefl _ (h ▸ h1)
    exact ordAddNat_lt_limit Ordinal.omega0_pos hns (n + 1)

theorem omega_mem_lStage_omega_succ :
    ZFSet.omega.{u} ∈ lStage (Order.succ Ordinal.omega0.{u}) :=
  omega0_toZFSet_eq_omega ▸ toZFSet_mem_lStage_succ Ordinal.omega0

private theorem list_getD_eq_default {α : Type*} (l : List α) (d : α) {k : ℕ} (hk : l.length ≤ k) :
    l.getD k d = d := by
  simp only [List.getD, List.getElem?_eq_none hk, Option.getD_none]

/-- Any finite set of elements of `lStage α` lies in `lStage (Order.succ α)`. -/
theorem list_set_mem_lStage_succ {α : Ordinal.{u}} (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ lStage α) :
    ZFSet.sep (fun z => z ∈ l) (lStage α) ∈ lStage (Order.succ α) := by
  let mkDisj : ℕ → ZFFormula := fun n =>
    Nat.rec (.not (.eq 0 0)) (fun k acc => (ZFFormula.eq 0 (k + 1)).or acc) n
  have hDisj : ∀ (n : ℕ) (x : ZFSet.{u}) (L : List ZFSet.{u}),
      Realize { z : ZFSet.{u} | z ∈ lStage α } (mkDisj n) (envCons x (envOfList L)) ↔
        ∃ k < n, x = L.getD k ∅ := by
    intro n; induction n with
    | zero => intro x L; simp only [SetLike.setOfPred_mem_eq, Nat.rec_zero, realize_not,
        realize_eq, envCons_zero, not_true_eq_false, not_lt_zero, List.getD_eq_getElem?_getD,
        false_and, exists_const, mkDisj]
    | succ n ih =>
      intro x L
      simp only [mkDisj, realize_or, realize_eq, envCons_zero, envCons_succ, ih]
      constructor
      · rintro (h | ⟨k, hk, h⟩)
        · exact ⟨n, Nat.lt_succ_self n, h⟩
        · exact ⟨k, Nat.lt_succ_of_lt hk, h⟩
      · rintro ⟨k, hk, h⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
        · exact Or.inr ⟨k, hlt, h⟩
        · exact Or.inl h
  rw [lStage_succ]
  refine mem_defPowerset_of_list ZFSet.sep_subset (mkDisj l.length) l hl fun x hx => ?_
  rw [ZFSet.mem_sep, hDisj l.length x l, and_iff_right hx]
  constructor
  · intro hxl
    obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem hxl
    exact ⟨k, hk, (List.getD_eq_getElem l ∅ hk).symm⟩
  · rintro ⟨k, hk, rfl⟩
    rw [List.getD_eq_getElem l ∅ hk]
    exact List.getElem_mem hk

/-- Every finite set `s` whose elements lie in `lStage α` belongs to `lStage (Order.succ α)`. -/
theorem finite_mem_lStage_succ {α : Ordinal.{u}} {s : ZFSet.{u}}
    (hs : ∃ l : List ZFSet.{u}, ∀ z, z ∈ s ↔ z ∈ l) (hsub : s ⊆ lStage α) :
    s ∈ lStage (Order.succ α) := by
  obtain ⟨l, hl⟩ := hs
  have heq : s = ZFSet.sep (fun z => z ∈ l) (lStage α) := by
    ext z; rw [ZFSet.mem_sep, hl z]
    exact ⟨fun h => ⟨hsub ((hl z).mpr h), h⟩, And.right⟩
  rw [heq]
  exact list_set_mem_lStage_succ l fun x hx => hsub ((hl x).mpr hx)

/-- `lStage Ordinal.omega0` is closed under `∅`, `upair`, `pair`, `sUnion`, `insert`, and contains
every `zfNat n` and `codeFormula φ`. -/
theorem lStage_omega_mem_iff {x : ZFSet.{u}} :
    x ∈ lStage Ordinal.omega0.{u} ↔ ∃ n : ℕ, x ∈ lStage (n : Ordinal.{u}) := by
  have h0 : Ordinal.omega0.{u} ≠ 0 := ne_of_gt Ordinal.omega0_pos
  have hns : ∀ β : Ordinal.{u}, Ordinal.omega0 ≠ Order.succ β := fun β h => by
    have h1 := Ordinal.isSuccLimit_omega0.succ_lt (h ▸ Order.lt_succ β)
    exact lt_irrefl _ (h ▸ h1)
  rw [mem_lStage_limit h0 hns]
  constructor
  · rintro ⟨β, hβ, hx⟩; obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp hβ; exact ⟨n, hx⟩
  · rintro ⟨n, hx⟩; exact ⟨n, Ordinal.lt_omega0.mpr ⟨n, rfl⟩, hx⟩

theorem upair_mem_lStage_omega {x y : ZFSet.{u}}
    (hx : x ∈ lStage Ordinal.omega0.{u}) (hy : y ∈ lStage Ordinal.omega0.{u}) :
    ({x, y} : ZFSet.{u}) ∈ lStage Ordinal.omega0.{u} := by
  obtain ⟨m, hx⟩ := lStage_omega_mem_iff.mp hx
  obtain ⟨n, hy⟩ := lStage_omega_mem_iff.mp hy
  refine lStage_omega_mem_iff.mpr ⟨max m n + 1, ?_⟩
  have hEq : ((max m n + 1 : ℕ) : Ordinal.{u}) = Order.succ ((max m n : ℕ) : Ordinal.{u}) := by
    rw [Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
  rw [hEq]
  exact upair_mem_lStage_succ
    (lStage_mono (Nat.cast_le.mpr (le_max_left m n)) hx)
    (lStage_mono (Nat.cast_le.mpr (le_max_right m n)) hy)

theorem sUnion_mem_lStage_omega {x : ZFSet.{u}} (hx : x ∈ lStage Ordinal.omega0.{u}) :
    ZFSet.sUnion x ∈ lStage Ordinal.omega0.{u} := by
  obtain ⟨n, hx⟩ := lStage_omega_mem_iff.mp hx
  refine lStage_omega_mem_iff.mpr ⟨n + 1, ?_⟩
  have hEq : ((n + 1 : ℕ) : Ordinal.{u}) = Order.succ ((n : ℕ) : Ordinal.{u}) := by
    rw [Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
  rw [hEq]; exact sUnion_mem_lStage_succ hx

theorem pair_mem_lStage_omega {x y : ZFSet.{u}}
    (hx : x ∈ lStage Ordinal.omega0.{u}) (hy : y ∈ lStage Ordinal.omega0.{u}) :
    ZFSet.pair x y ∈ lStage Ordinal.omega0.{u} :=
  pair_mem_of_closed (fun _ ha _ hb => upair_mem_lStage_omega ha hb) hx hy

theorem insert_mem_lStage_omega {x y : ZFSet.{u}}
    (hx : x ∈ lStage Ordinal.omega0.{u}) (hy : y ∈ lStage Ordinal.omega0.{u}) :
    insert x y ∈ lStage Ordinal.omega0.{u} :=
  insert_mem_of_closed (fun _ ha _ hb => upair_mem_lStage_omega ha hb)
    (fun _ ha => sUnion_mem_lStage_omega ha) hx hy

theorem empty_mem_lStage_omega : (∅ : ZFSet.{u}) ∈ lStage Ordinal.omega0.{u} :=
  lStage_omega_mem_iff.mpr ⟨1, by
    simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩

theorem zfNat_mem_lStage_omega (n : ℕ) : zfNat.{u} n ∈ lStage Ordinal.omega0.{u} := by
  induction n with
  | zero => exact empty_mem_lStage_omega
  | succ n ih => exact insert_mem_lStage_omega ih ih

theorem codeFormula_mem_lStage_omega (φ : ZFFormula) :
    codeFormula.{u} φ ∈ lStage Ordinal.omega0.{u} := by
  induction φ with
  | mem i j =>
    exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 0)
      (pair_mem_lStage_omega (zfNat_mem_lStage_omega i) (zfNat_mem_lStage_omega j))
  | eq i j =>
    exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 1)
      (pair_mem_lStage_omega (zfNat_mem_lStage_omega i) (zfNat_mem_lStage_omega j))
  | not _ ih => exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 2) ih
  | and _ _ ih1 ih2 =>
    exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 3) (pair_mem_lStage_omega ih1 ih2)
  | ex _ ih => exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 4) ih

/-- Helper: defining a subset of `lStage α` via a `PureDelta0` predicate with parameters in
`lStage α` yields an element of `lStage (Order.succ α)`. -/
theorem sep_mem_lStage_succ_of_pureDelta0 {α : Ordinal.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : PureDelta0 P) (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ lStage α) :
    ZFSet.sep (fun x => P (envCons x (envOfList l))) (lStage α) ∈ lStage (Order.succ α) := by
  obtain ⟨φ, _, hφ⟩ := hP
  rw [lStage_succ]
  have h0 : (∅ : ZFSet.{u}) ∈ lStage α ∨ lStage α = ∅ := by
    by_cases hα : α = 0
    · right; rw [hα, lStage_zero]
    · left
      have h1 : Order.succ (0 : Ordinal.{u}) ≤ α :=
        Order.succ_le_of_lt (lt_of_le_of_ne bot_le (Ne.symm hα))
      exact lStage_mono h1 (empty_mem_lStage_succ 0)
  rcases h0 with h0 | h0
  · refine mem_defPowerset_of_list ZFSet.sep_subset φ l hl fun x hx => ?_
    rw [ZFSet.mem_sep, and_iff_right hx]
    refine (hφ { z | z ∈ lStage α } (fun _ _ ha hb => isTransitive_lStage α _ ha hb)
      (envCons x (envOfList l)) ?_).symm
    intro i; cases i with
    | zero => exact hx
    | succ i =>
      simp only [envCons_succ, envOfList, Set.mem_ofPred_eq]
      by_cases hi : i < l.length
      · rw [List.getD_eq_getElem l ∅ hi]; exact hl _ (List.getElem_mem hi)
      · rw [list_getD_eq_default l ∅ (Nat.le_of_not_lt hi)]; exact h0
  · rw [h0]
    have heq : ZFSet.sep (fun x => P (envCons x (envOfList l))) ∅ = ∅ := by ext z; simp only [
        ZFSet.sep_empty, ZFSet.notMem_empty]
    rw [heq]; exact mem_defPowerset_of_list (ZFSet.empty_subset _) (.not (.eq 0 0)) [] (by simp)
      fun _ _ => by simp only [ZFSet.notMem_empty, Set.ofPred_false, realize_not, realize_eq,
          envCons_zero, not_true_eq_false]

/-- Helper: defining a subset of `lStage α` via a `PureFormula` predicate with parameters in
`lStage α` yields an element of `lStage (Order.succ α)`. -/
theorem sep_mem_lStage_succ_of_pureFormula {α : Ordinal.{u}}
    {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ lStage α) :
    ZFSet.sep (fun x => P { z | z ∈ lStage α } (envCons x (envOfList l))) (lStage α) ∈
      lStage (Order.succ α) := by
  obtain ⟨φ, hφ⟩ := hP
  rw [lStage_succ]
  have h0 : (∅ : ZFSet.{u}) ∈ lStage α ∨ lStage α = ∅ := by
    by_cases hα : α = 0
    · right; rw [hα, lStage_zero]
    · left
      have h1 : Order.succ (0 : Ordinal.{u}) ≤ α :=
        Order.succ_le_of_lt (lt_of_le_of_ne bot_le (Ne.symm hα))
      exact lStage_mono h1 (empty_mem_lStage_succ 0)
  rcases h0 with h0 | h0
  · refine mem_defPowerset_of_list ZFSet.sep_subset φ l hl fun x hx => ?_
    rw [ZFSet.mem_sep, and_iff_right hx]
    refine (hφ { z | z ∈ lStage α } (fun _ _ ha hb => isTransitive_lStage α _ ha hb)
      (envCons x (envOfList l)) ?_).symm
    intro i; cases i with
    | zero => exact hx
    | succ i =>
      simp only [envCons_succ, envOfList, Set.mem_ofPred_eq]
      by_cases hi : i < l.length
      · rw [List.getD_eq_getElem l ∅ hi]; exact hl _ (List.getElem_mem hi)
      · rw [list_getD_eq_default l ∅ (Nat.le_of_not_lt hi)]; exact h0
  · rw [h0]
    have heq :
        ZFSet.sep (fun x => P { z | z ∈ (∅ : ZFSet.{u}) } (envCons x (envOfList l))) ∅ = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, Set.ofPred_false, ZFSet.sep_empty]
    rw [heq]; exact mem_defPowerset_of_list (ZFSet.empty_subset _) (.not (.eq 0 0)) [] (by simp)
      fun _ _ => by simp only [ZFSet.notMem_empty, Set.ofPred_false, realize_not, realize_eq,
          envCons_zero, not_true_eq_false]

end TopologyByExample.Forcing
