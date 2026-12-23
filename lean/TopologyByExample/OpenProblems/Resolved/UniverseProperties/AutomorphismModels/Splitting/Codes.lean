/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Generic
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Local

/-!
# Codes of countable towers and of names

A countable tower is coded by one real, and so is a name for the poset of a countable tower: the
code of the name contains a code of the tower and two relations between conditions and numbers. The
name can then be read for the conditions of each longer tower. All notions which occur in one step
of the construction of the tower are definable in terms of the codes.

* `part`, `stream`, `nameOf`: the parts of a code, the tower given by a code, and the name given by
  a code.
* `Valid`: the code gives a coherent name which is decided densely on the given tower.
* `towerIn_stream`, `nameIn_nameOf`: these objects belong to each model containing the codes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.FilterMiller

/-- The part with number `k` of a code. -/
@[expose] def part (α : Type) [Coded α] (k : ℕ) (y : Set (ℕ × ℕ)) : Set α :=
  {a | (k, Coded.enc a) ∈ y}

/-- The sequence of pairs given by a code. It starts with the empty pair. -/
@[expose] def stream (g : Set (ℕ × ℕ × ℕ)) : ℕ → Cond
  | 0 => (∅, ∅)
  | k + 1 => res {n | (k, 1, n) ∈ g} {n | (k, 0, n) ∈ g}

/-- The name given by a code. It is read for arbitrary conditions: a condition decides a number if
it extends one of the conditions listed in the code. -/
@[expose] def nameOf (y : Set (ℕ × ℕ)) : Name where
  yes p j := ∃ i : Idx, (i, j) ∈ part (Idx × ℕ) 1 y ∧
    Extends p (cond (stream (part (ℕ × ℕ × ℕ) 0 y)) i)
  no p j := ∃ i : Idx, (i, j) ∈ part (Idx × ℕ) 2 y ∧
    Extends p (cond (stream (part (ℕ × ℕ × ℕ) 0 y)) i)

/-- The code `y` gives a coherent name which is decided densely on the conditions of the tower with
the code `g`. -/
@[expose] def Valid (g : Set (ℕ × ℕ × ℕ)) (y : Set (ℕ × ℕ)) : Prop :=
  (∀ (i : Idx) (j : ℕ), (nameOf y).yes (cond (stream g) i) j →
    ¬ (nameOf y).no (cond (stream g) i) j) ∧
  ∀ (j : ℕ) (i : Idx), ∃ i' : Idx, Extends (cond (stream g) i') (cond (stream g) i) ∧
    ((nameOf y).yes (cond (stream g) i') j ∨ (nameOf y).no (cond (stream g) i') j)

theorem stream_sub (g : Set (ℕ × ℕ × ℕ)) (k : ℕ) : (stream g k).2 ⊆ (stream g k).1 := by
  cases k with
  | zero => exact fun _ h ↦ h
  | succ k => exact inter_subset_right

theorem Valid.coherent {g : Set (ℕ × ℕ × ℕ)} {y : Set (ℕ × ℕ)} (h : Valid g y) :
    (nameOf y).Coherent (towerPoset (range (stream g))) where
  yes_mono _ _ _ _ hqp _ := fun ⟨i, hi, h⟩ ↦ ⟨i, hi, hqp.trans h⟩
  no_mono _ _ _ _ hqp _ := fun ⟨i, hi, h⟩ ↦ ⟨i, hi, hqp.trans h⟩
  consistent _ hp j := by
    obtain ⟨i, rfl⟩ := exists_cond (stream_sub g) hp
    exact h.1 i j

theorem Valid.dense {g : Set (ℕ × ℕ × ℕ)} {y : Set (ℕ × ℕ)} (h : Valid g y) (j : ℕ) :
    ∀ p ∈ towerPoset (range (stream g)), ∃ q ∈ towerPoset (range (stream g)), Extends q p ∧
      ((nameOf y).yes q j ∨ (nameOf y).no q j) := by
  intro p hp
  obtain ⟨i, rfl⟩ := exists_cond (stream_sub g) hp
  obtain ⟨i', h1, h2⟩ := h.2 j i
  exact ⟨_, cond_mem i', h1, h2⟩

section Definable

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem part_sterm {α : Type} [Coded α] {y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hy : STerm N y)
    (k : ℕ) : STerm N (fun ρ ↦ part α k (y ρ)) :=
  .setOf (Term.mem (.prodMk (.const k) (Term.enc (.ofDef (.var 0)))) hy.shift)

variable {g g' : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ × ℕ)} {k n j : (ℕ → ZFSet.{u}) → ℕ}
  {i i' : (ℕ → ZFSet.{u}) → Idx}

theorem stream_dom (hg : STerm N g) (hk : Term N k) (hn : Term N n) :
    DefinablePred N (fun ρ ↦ n ρ ∈ (stream (g ρ) (k ρ)).1) := by
  have h : DefinablePred N (fun ρ ↦ ∃ l : ℕ, k ρ = l + 1 ∧ (l, 0, n ρ) ∈ g ρ) :=
    ex_coded (.and (Term.eq hk.shift (Term.succ (.ofDef (.var 0))))
      (Term.mem (.prodMk (.ofDef (.var 0)) (.prodMk (.const 0) hn.shift)) hg.shift))
  refine h.of_iff fun ρ _ ↦ ?_
  cases k ρ with
  | zero => exact ⟨fun ⟨l, h, _⟩ ↦ (Nat.succ_ne_zero l h.symm).elim, fun h ↦ h.elim⟩
  | succ k => exact ⟨fun ⟨l, h, h'⟩ ↦ by cases h; exact h', fun h ↦ ⟨k, rfl, h⟩⟩

theorem stream_val (hg : STerm N g) (hk : Term N k) (hn : Term N n) :
    DefinablePred N (fun ρ ↦ n ρ ∈ (stream (g ρ) (k ρ)).2) := by
  have h : DefinablePred N (fun ρ ↦ ∃ l : ℕ, k ρ = l + 1 ∧ (l, 1, n ρ) ∈ g ρ ∧
      (l, 0, n ρ) ∈ g ρ) :=
    ex_coded (.and (Term.eq hk.shift (Term.succ (.ofDef (.var 0))))
      (.and (Term.mem (.prodMk (.ofDef (.var 0)) (.prodMk (.const 1) hn.shift)) hg.shift)
        (Term.mem (.prodMk (.ofDef (.var 0)) (.prodMk (.const 0) hn.shift)) hg.shift)))
  refine h.of_iff fun ρ _ ↦ ?_
  cases k ρ with
  | zero => exact ⟨fun ⟨l, h, _⟩ ↦ (Nat.succ_ne_zero l h.symm).elim, fun h ↦ h.elim⟩
  | succ k => exact ⟨fun ⟨l, h, h'⟩ ↦ by cases h; exact h', fun h ↦ ⟨k, rfl, h⟩⟩

theorem cond_dom (hg : STerm N g) (hi : Term N i) (hn : Term N n) :
    DefinablePred N (fun ρ ↦ n ρ ∈ (cond (stream (g ρ)) (i ρ)).1) := by
  have h : DefinablePred N (fun ρ ↦ ¬ (n ρ ∈ (stream (g ρ) (i ρ).1).1 ↔ n ρ ∈ (i ρ).2.1)) :=
    .not (.iff (stream_dom hg hi.fst hn) (Term.finMem hn hi.snd.fst))
  exact h

theorem cond_val (hg : STerm N g) (hi : Term N i) (hn : Term N n) :
    DefinablePred N (fun ρ ↦ n ρ ∈ (cond (stream (g ρ)) (i ρ)).2) := by
  have h : DefinablePred N (fun ρ ↦ ¬ (n ρ ∈ (stream (g ρ) (i ρ).1).1 ↔ n ρ ∈ (i ρ).2.1) ∧
      ¬ (n ρ ∈ (stream (g ρ) (i ρ).1).2 ↔ n ρ ∈ (i ρ).2.2)) :=
    .and (.not (.iff (stream_dom hg hi.fst hn) (Term.finMem hn hi.snd.fst)))
      (.not (.iff (stream_val hg hi.fst hn) (Term.finMem hn hi.snd.snd)))
  exact h

theorem cond_extends (hg : STerm N g) (hi : Term N i) (hg' : STerm N g') (hi' : Term N i') :
    DefinablePred N (fun ρ ↦
      Extends (cond (stream (g ρ)) (i ρ)) (cond (stream (g' ρ)) (i' ρ))) := by
  have h : DefinablePred N (fun ρ ↦
      (∀ n, n ∈ (cond (stream (g' ρ)) (i' ρ)).1 → n ∈ (cond (stream (g ρ)) (i ρ)).1) ∧
      ∀ n, n ∈ (cond (stream (g' ρ)) (i' ρ)).1 →
        (n ∈ (cond (stream (g ρ)) (i ρ)).2 ↔ n ∈ (cond (stream (g' ρ)) (i' ρ)).2)) :=
    .and (all_coded (.imp (cond_dom hg'.shift hi'.shift (.ofDef (.var 0)))
      (cond_dom hg.shift hi.shift (.ofDef (.var 0)))))
      (all_coded (.imp (cond_dom hg'.shift hi'.shift (.ofDef (.var 0)))
        (.iff (cond_val hg.shift hi.shift (.ofDef (.var 0)))
          (cond_val hg'.shift hi'.shift (.ofDef (.var 0))))))
  exact h

theorem cond_fits (hg : STerm N g) (hi : Term N i) {S : (ℕ → ZFSet.{u}) → Set ℕ}
    (hS : STerm N S) : DefinablePred N (fun ρ ↦ Fits (cond (stream (g ρ)) (i ρ)) (S ρ)) := by
  have h : DefinablePred N (fun ρ ↦ ∀ n, n ∈ (cond (stream (g ρ)) (i ρ)).1 →
      (n ∈ S ρ ↔ n ∈ (cond (stream (g ρ)) (i ρ)).2)) :=
    all_coded (.imp (cond_dom hg.shift hi.shift (.ofDef (.var 0)))
      (.iff (Term.mem (.ofDef (.var 0)) hS.shift) (cond_val hg.shift hi.shift (.ofDef (.var 0)))))
  exact h

theorem below_def (hg : STerm N g) (hk : Term N k) (hn : Term N n) :
    DefinablePred N (fun ρ ↦ Below (stream (g ρ) (k ρ)) (stream (g ρ) (n ρ))) := by
  have h : DefinablePred N (fun ρ ↦ ∃ m : ℕ, ∀ l : ℕ, m ≤ l → l ∈ (stream (g ρ) (k ρ)).1 →
      l ∈ (stream (g ρ) (n ρ)).1 ∧
        (l ∈ (stream (g ρ) (k ρ)).2 ↔ l ∈ (stream (g ρ) (n ρ)).2)) :=
    ex_coded (all_coded (.imp (Term.le (.ofDef (.var 1)) (.ofDef (.var 0)))
      (.imp (stream_dom hg.shift.shift hk.shift.shift (.ofDef (.var 0)))
        (.and (stream_dom hg.shift.shift hn.shift.shift (.ofDef (.var 0)))
          (.iff (stream_val hg.shift.shift hk.shift.shift (.ofDef (.var 0)))
            (stream_val hg.shift.shift hn.shift.shift (.ofDef (.var 0))))))))
  exact h.of_iff fun ρ _ ↦ eventually_atTop.symm

theorem isTower_def (hg : STerm N g) :
    DefinablePred N (fun ρ ↦ IsTower (range (stream (g ρ)))) := by
  have h : DefinablePred N (fun ρ ↦ ∀ k l : ℕ, Below (stream (g ρ) k) (stream (g ρ) l) ∨
      Below (stream (g ρ) l) (stream (g ρ) k)) :=
    all_coded (all_coded (.or (below_def hg.shift.shift (.ofDef (.var 1)) (.ofDef (.var 0)))
      (below_def hg.shift.shift (.ofDef (.var 0)) (.ofDef (.var 1)))))
  refine h.of_iff fun ρ _ ↦ ⟨fun h ↦ ⟨⟨0, rfl⟩, ?_⟩, fun h k l ↦ h.linear _ ⟨k, rfl⟩ _ ⟨l, rfl⟩⟩
  rintro _ ⟨k, rfl⟩ _ ⟨l, rfl⟩
  exact h k l

theorem codes_def (hg : STerm N g) {S : (ℕ → ZFSet.{u}) → Set ℕ} (hS : STerm N S) :
    DefinablePred N (fun ρ ↦ Codes (S ρ) (range (stream (g ρ)))) := by
  have h : DefinablePred N (fun ρ ↦ ∀ k : ℕ, ∃ m : ℕ, ∀ l : ℕ, m ≤ l →
      l ∈ (stream (g ρ) k).1 → (l ∈ S ρ ↔ l ∈ (stream (g ρ) k).2)) :=
    have h2 := hg.shift.shift.shift
    all_coded (ex_coded (all_coded (.imp (Term.le (.ofDef (.var 1)) (.ofDef (.var 0)))
      (.imp (stream_dom h2 (.ofDef (.var 2)) (.ofDef (.var 0)))
        (.iff (Term.mem (.ofDef (.var 0)) hS.shift.shift.shift)
          (stream_val h2 (.ofDef (.var 2)) (.ofDef (.var 0))))))))
  refine h.of_iff fun ρ _ ↦ ⟨fun h ↦ ?_, fun h k ↦ eventually_atTop.mp (h _ ⟨k, rfl⟩)⟩
  rintro _ ⟨k, rfl⟩
  exact eventually_atTop.mpr (h k)

theorem nameOf_yes {y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hy : STerm N y) (hg : STerm N g)
    (hi : Term N i) (hj : Term N j) :
    DefinablePred N (fun ρ ↦ (nameOf (y ρ)).yes (cond (stream (g ρ)) (i ρ)) (j ρ)) := by
  have h : DefinablePred N (fun ρ ↦ ∃ i' : Idx, (i', j ρ) ∈ part (Idx × ℕ) 1 (y ρ) ∧
      Extends (cond (stream (g ρ)) (i ρ)) (cond (stream (part (ℕ × ℕ × ℕ) 0 (y ρ))) i')) :=
    ex_coded (.and (Term.mem (.prodMk (.ofDef (.var 0)) hj.shift) (part_sterm hy.shift 1))
      (cond_extends hg.shift hi.shift (part_sterm hy.shift 0) (.ofDef (.var 0))))
  exact h

theorem nameOf_no {y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hy : STerm N y) (hg : STerm N g)
    (hi : Term N i) (hj : Term N j) :
    DefinablePred N (fun ρ ↦ (nameOf (y ρ)).no (cond (stream (g ρ)) (i ρ)) (j ρ)) := by
  have h : DefinablePred N (fun ρ ↦ ∃ i' : Idx, (i', j ρ) ∈ part (Idx × ℕ) 2 (y ρ) ∧
      Extends (cond (stream (g ρ)) (i ρ)) (cond (stream (part (ℕ × ℕ × ℕ) 0 (y ρ))) i')) :=
    ex_coded (.and (Term.mem (.prodMk (.ofDef (.var 0)) hj.shift) (part_sterm hy.shift 2))
      (cond_extends hg.shift hi.shift (part_sterm hy.shift 0) (.ofDef (.var 0))))
  exact h

theorem valid_def {y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hg : STerm N g) (hy : STerm N y) :
    DefinablePred N (fun ρ ↦ Valid (g ρ) (y ρ)) := by
  have hg' := hg.shift.shift
  have hy' := hy.shift.shift
  exact .and (all_coded (all_coded (.imp (nameOf_yes hy' hg' (.ofDef (.var 1)) (.ofDef (.var 0)))
    (nameOf_no hy' hg' (.ofDef (.var 1)) (.ofDef (.var 0))).not)))
    (all_coded (all_coded (ex_coded (.and (cond_extends hg'.shift (.ofDef (.var 0)) hg'.shift
      (.ofDef (.var 1))) (.or (nameOf_yes hy'.shift hg'.shift (.ofDef (.var 0)) (.ofDef (.var 2)))
        (nameOf_no hy'.shift hg'.shift (.ofDef (.var 0)) (.ofDef (.var 2))))))))

/-- The values of the names given by codes are definable. -/
theorem val_sterm {y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hg : STerm N g) (hy : STerm N y)
    {S : (ℕ → ZFSet.{u}) → Set ℕ} (hS : STerm N S) :
    STerm N (fun ρ ↦ (nameOf (y ρ)).val (towerPoset (range (stream (g ρ)))) (S ρ)) := by
  have h : STerm N (fun ρ ↦ {j : ℕ | ∃ i : Idx, Fits (cond (stream (g ρ)) i) (S ρ) ∧
      (nameOf (y ρ)).yes (cond (stream (g ρ)) i) j}) :=
    .setOf (ex_coded (.and (cond_fits hg.shift.shift (.ofDef (.var 0)) hS.shift.shift)
      (nameOf_yes hy.shift.shift hg.shift.shift (.ofDef (.var 0)) (.ofDef (.var 1)))))
  convert h using 2 with ρ
  ext j
  exact exists_cond_iff (stream_sub (g ρ))

/-- The tower given by a code in the model is in the model. -/
theorem towerIn_stream {g : Set (ℕ × ℕ × ℕ)} (hg : FilterMiller.Real N g)
    (ht : IsTower (range (stream g))) : TowerIn N (stream g) := by
  have hg' : STerm N (fun _ ↦ g) := .const hg
  refine ⟨STerm.real (.setOf ?_), STerm.real (.setOf ?_), stream_sub g, ht⟩
  · exact stream_dom hg'.shift (.fst (.ofDef (.var 0))) (.snd (.ofDef (.var 0)))
  · exact stream_val hg'.shift (.fst (.ofDef (.var 0))) (.snd (.ofDef (.var 0)))

/-- The name given by a code in the model is in the model. -/
theorem nameIn_nameOf {g : Set (ℕ × ℕ × ℕ)} (hg : FilterMiller.Real N g) {y : Set (ℕ × ℕ)}
    (hy : FilterMiller.Real N y) : NameIn N (stream g) (nameOf y) := by
  have hg' : STerm N (fun _ ↦ g) := .const hg
  have hy' : STerm N (fun _ ↦ y) := .const hy
  refine ⟨STerm.real (.setOf ?_), STerm.real (.setOf ?_)⟩
  · exact nameOf_yes hy'.shift hg'.shift (.fst (.ofDef (.var 0))) (.snd (.ofDef (.var 0)))
  · exact nameOf_no hy'.shift hg'.shift (.fst (.ofDef (.var 0))) (.snd (.ofDef (.var 0)))

end Definable

end TopologyByExample.TrivialAutomorphisms
