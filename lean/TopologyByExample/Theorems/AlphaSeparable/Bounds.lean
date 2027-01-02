/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSeparable.Nodes
public import TopologyByExample.Theorems.AlphaCp.Images
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Uniform bounds on the finite parts of Borel families

The indices of the surviving traces need have no regularity. Instead
bound all finite intersections, giving the empty set to an infinite
intersection. This operation can be applied twice, once on each row
and once across the rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Transversal

open PsiPartitions SelectionPrinciples CardinalCharacteristics

/-- Keep a set if it is finite, otherwise discard it. -/
def part (A : Set ℕ) := {p | p ∈ A ∧ A.Finite}

theorem finite_part (A : Set ℕ) : (part A).Finite := by
  by_cases ha : A.Finite
  · exact ha.subset fun _ h ↦ h.1
  exact finite_empty.subset fun _ h ↦ (ha h.2).elim

/-- A cutoff that bounds every element if the set is finite. -/
noncomputable def cut (A : Set ℕ) := sSup (insert 0 (part A))

theorem le_cut {A : Set ℕ} (ha : A.Finite) {p : ℕ} (hp : p ∈ A) : p ≤ cut A :=
  le_csSup ((finite_part A).insert 0).bddAbove (.inr ⟨hp, ha⟩)

section Measurable

variable {X : Type} [MeasurableSpace X] {A : X → Set ℕ}

private theorem measurable_finite (ha : ∀ p, MeasurableSet {x | p ∈ A x}) :
    MeasurableSet {x | (A x).Finite} := by
  have he : {x | (A x).Finite} = ⋃ n : ℕ, (⋃ p ∈ Ioi n, {x | p ∈ A x})ᶜ := by
    ext x
    constructor
    · intro hx
      obtain ⟨n, hn⟩ := (show (A x).Finite from hx).bddAbove
      refine mem_iUnion.mpr ⟨n, fun h ↦ ?_⟩
      obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp h
      exact (show n < p from hp).not_ge (hn hxp)
    intro hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact (finite_Iic n).subset fun p hp ↦ mem_Iic.mpr (le_of_not_gt fun hg ↦
      hn (mem_iUnion₂.mpr ⟨p, hg, hp⟩))
  rw [he]
  exact MeasurableSet.iUnion fun _ ↦
    (MeasurableSet.biUnion (to_countable _) fun p _ ↦ ha p).compl

private theorem measurable_part (ha : ∀ p, MeasurableSet {x | p ∈ A x}) (p) :
    MeasurableSet {x | p ∈ part (A x)} := (ha p).inter (measurable_finite ha)

private theorem measurable_cut (ha : ∀ p, MeasurableSet {x | p ∈ A x}) :
    Measurable fun x ↦ cut (A x) := by
  refine measurable_of_Ioi fun m ↦ ?_
  have he : (fun x ↦ cut (A x)) ⁻¹' Ioi m = ⋃ p ∈ Ioi m, {x | p ∈ part (A x)} := by
    ext x
    change m < sSup (insert 0 (part (A x))) ↔ _
    rw [lt_csSup_iff ((finite_part _).insert 0).bddAbove (insert_nonempty _ _)]
    constructor
    · rintro ⟨p, hp, hm⟩
      rcases hp with rfl | hp
      · exact (Nat.not_lt_zero _ hm).elim
      exact mem_iUnion₂.mpr ⟨p, hm, hp⟩
    intro hx
    obtain ⟨p, hp, hh⟩ := mem_iUnion₂.mp hx
    exact ⟨p, .inr hh, hp⟩
  rw [he]
  exact MeasurableSet.biUnion (to_countable _) fun p _ ↦ measurable_part ha p

end Measurable

variable {T : Set Bits}

/-- Borel families have uniform eventual cutoffs on a QN set. -/
theorem uniform (hq : QN T) (A : T → ℕ → Set ℕ)
    (ha : ∀ j p, MeasurableSet[borel T] {x | p ∈ A x j}) :
    ∃ b : ℕ → ℕ, ∀ x, (fun j ↦ cut (A x j)) ≤ᶠ[atTop] b := by
  let : MeasurableSpace T := borel T
  have hm : Measurable (fun x j ↦ cut (A x j)) :=
    Measurable.of_eval fun j ↦ measurable_cut (ha j)
  rw [BorelSpace.measurable_eq (α := ℕ → ℕ)] at hm
  obtain ⟨b, hb⟩ := qn_iff_borel_bounded.mp hq _ hm
  exact ⟨b, fun x ↦ hb _ (mem_range_self x)⟩

private theorem measurable_row (n : ℕ) (S : Set ℕ) (p : ℕ) :
    MeasurableSet[borel T] {x : T | p ∈ S ∩ row x n} := by
  rw [← BorelSpace.measurable_eq (α := T)]
  by_cases hp : p ∈ S
  · have he : {x : T | p ∈ S ∩ row x n} = ⋃ m, {x : T | node x n m = p} := by
      ext x
      simp only [mem_ofPred_eq, mem_inter_iff, hp, true_and, row, mem_range, mem_iUnion]
    rw [he]
    exact MeasurableSet.iUnion fun m ↦
      (branches.isOpen_codes (X := T) (Nat.pair n ⁻¹' {p}) (n + m)).measurableSet
  rw [eq_empty_of_forall_notMem (s := {x : T | p ∈ S ∩ row x n}) (fun _ h ↦ hp h.1)]
  exact MeasurableSet.empty

/-- The union of the finite intersections, ignoring infinite ones. -/
def pieces (x : T) (S : Set ℕ) := ⋃ n, part (S ∩ row x n)

theorem cutoffs (hq : QN T) (s : ℕ → Set ℕ) :
    ∃ b : ℕ → ℕ, (∀ n (x : T), (fun j ↦ cut (s j ∩ row x n)) ≤ᶠ[atTop] b) ∧
      ∀ x : T, (fun j ↦ cut (pieces x (s j))) ≤ᶠ[atTop] b := by
  choose f hf using fun n ↦ uniform hq (fun x j ↦ s j ∩ row x n)
    (fun j ↦ measurable_row n (s j))
  have hm (j p : ℕ) : MeasurableSet[borel T] {x : T | p ∈ pieces x (s j)} := by
    let : MeasurableSpace T := borel T
    have he : {x : T | p ∈ pieces x (s j)} = ⋃ n, {x : T | p ∈ part (s j ∩ row x n)} :=
      by ext x; simp only [pieces, mem_ofPred_eq, mem_iUnion]
    rw [he]
    exact MeasurableSet.iUnion fun n ↦ measurable_part (measurable_row n (s j)) p
  obtain ⟨g, hg⟩ := uniform hq (fun x j ↦ pieces x (s j)) hm
  obtain ⟨b, hb⟩ := isEventuallyBounded_of_countable ((countable_range f).insert g)
  exact ⟨b, fun n x ↦ (hf n x).trans (hb _ (.inr (mem_range_self n))),
    fun x ↦ (hg x).trans (hb _ (.inl rfl))⟩

end TopologyByExample.Alpha.Transversal
