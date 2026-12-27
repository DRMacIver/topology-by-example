/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SecondPage
public import Mathlib.Data.Finset.SymmDiff

/-!
# A filtered family of representatives

Some of the representatives are paired, with the target equal to the
boundary of the source and of filtration at least two higher. All others
are cocycles. The spanning and independence hypotheses concern only the
second calculation of the filtration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset
open scoped symmDiff

variable {I : Type*} {B E : SSet.{0}} {f : E ⟶ B}

theorem sum_symmDiff {M : Type*} [AddCommGroup M] [Module F M] [DecidableEq I]
    (s t : Finset I) (a : I → M) :
    ∑ i ∈ s ∆ t, a i = (∑ i ∈ s, a i) + ∑ i ∈ t, a i := by
  have he : s ∆ t = (s ∪ t) \ (s ∩ t) := by
    ext i
    simp only [mem_symmDiff, mem_sdiff, mem_inter, mem_union]
    tauto
  have h : s ∩ t ⊆ s ∪ t := inter_subset_left.trans subset_union_left
  rw [he, ← sum_union_inter, ← sum_cancel_iff]
  exact sum_sdiff h

theorem Pure.sum {s : Finset I} {v : I → Co E} {p : ℕ}
    (h : ∀ i ∈ s, Pure p (v i)) : Pure p (∑ i ∈ s, v i) := by
  intro x hx
  rw [Finset.sum_apply]
  exact Finset.sum_eq_zero fun i hi ↦ h i hi _ hx

theorem pure_d_primitive {v : Co E} {n : ℕ} (h : Pure (n + 1) (d v)) :
    d (part n v) = d v := by rw [← part_d, h.part_eq]

theorem pure_correction {p r n : ℕ} {a b : Co E} (ha : Pure n a) (hb : Pure n b)
    (h : EqF f p r a b) :
    ∃ t, W f r t ∧ Pure n (d t) ∧ W f (p + 1) (a + b + d t) := by
  obtain ⟨t, ht, he⟩ := h
  have hp := he.on_part n
  rw [map_add, map_add, ha.part_eq, hb.part_eq] at hp
  cases n with
  | zero =>
    rw [part_zero_d] at hp
    exact ⟨0, W.zero _ _, by rw [map_zero]; exact fun _ _ ↦ rfl, by rwa [map_zero]⟩
  | succ n =>
    rw [part_d] at hp
    exact ⟨_, ht.on_part n, (pure_part n t).d, hp⟩

/-- A partially paired family of filtered cochains. A source i has boundary
the entry at dest i. An index which is neither a source nor a target is
called permanent. -/
structure Resolution (f : E ⟶ B) (I : Type*) where
  /-- Representative of each index. -/
  term : I → Co E
  /-- Total degree. -/
  deg : I → ℕ
  /-- Filtration in the base. -/
  wt : I → ℕ
  /-- Indices of sources. -/
  source : I → Prop
  /-- Target index, specified only on sources. -/
  dest : I → I
  le : ∀ i, wt i ≤ deg i
  pure : ∀ i, Pure (deg i) (term i)
  weight : ∀ i, W f (wt i) (term i)
  inj : ∀ ⦃i j⦄, source i → source j → dest i = dest j → i = j
  target : ∀ ⦃i⦄, source i → ¬source (dest i)
  degree : ∀ ⦃i⦄, source i → deg (dest i) = deg i + 1
  jump : ∀ ⦃i⦄, source i → wt i + 2 ≤ wt (dest i)
  boundary : ∀ ⦃i⦄, source i → d (term i) = term (dest i)
  cycle : ∀ ⦃i⦄, ¬source i → d (term i) = 0

namespace Resolution

variable (R : Resolution f I) {n p N : ℕ} {s : Finset I}

/-- A representative which is neither source nor target. -/
def Permanent (i : I) : Prop :=
  ¬R.source i ∧ ¬∃ j, R.source j ∧ R.dest j = i

/-- Indices of one degree and weight. -/
def Level (n p : ℕ) (s : Finset I) : Prop :=
  ∀ i ∈ s, R.deg i = n ∧ R.wt i = p

/-- Indices of one degree below a cutoff on weight. -/
def Below (n N : ℕ) (s : Finset I) : Prop :=
  ∀ i ∈ s, R.deg i = n ∧ R.wt i < N

/-- Finite mod two combination of representatives. -/
def combine (s : Finset I) : Co E := ∑ i ∈ s, R.term i

/-- Spanning at one bidegree of the second calculation. -/
def Complete (n p : ℕ) : Prop :=
  ∀ ⦃a⦄, Pure n a → W f p a → W f (p + 2) (d a) →
    ∃ s, R.Level n p s ∧ EqF f p (p - 1) a (R.combine s)

/-- Independence at one bidegree of the second calculation. -/
def Independent (n p : ℕ) : Prop :=
  ∀ ⦃s⦄, R.Level n p s → EqF f p (p - 1) (R.combine s) 0 → s = ∅

theorem pure_combine (h : ∀ i ∈ s, R.deg i = n) : Pure n (R.combine s) :=
  Pure.sum fun i hi ↦ h i hi ▸ R.pure i

theorem weight_combine (h : ∀ i ∈ s, p ≤ R.wt i) : W f p (R.combine s) :=
  W.sum fun i hi ↦ (R.weight i).mono (h i hi)

theorem differential (i : I) : W f (R.wt i + 2) (d (R.term i)) := by
  by_cases h : R.source i
  · rw [R.boundary h]
    exact (R.weight _).mono (R.jump h)
  · rw [R.cycle h]
    exact W.zero _ _

theorem weight_d_combine (h : ∀ i ∈ s, p ≤ R.wt i) : W f (p + 2) (d (R.combine s)) := by
  rw [combine, map_sum]
  exact W.sum fun i hi ↦ (R.differential _).mono (Nat.add_le_add_right (h i hi) _)

theorem combine_empty : R.combine ∅ = 0 := Finset.sum_empty

theorem combine_add [DecidableEq I] (s t : Finset I) :
    R.combine (s ∆ t) = R.combine s + R.combine t := sum_symmDiff _ _ _

end Resolution

end TopologyByExample.CellLike
