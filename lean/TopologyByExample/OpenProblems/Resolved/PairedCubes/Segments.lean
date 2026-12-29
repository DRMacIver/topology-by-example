/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairedCubes.Columns
import Mathlib.Tactic.Abel

/-!
# Extending a coherent column

Extend one segment past the highest nonzero term of a prescribed combination,
then correct the new column at that term. A marker there leaves the old segment
unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PairedCubes

/-- Earlier columns agree at all earlier stages. -/
def Coherent (R : Seeds) (A : I → Col) (a : I) : Prop :=
  ∀ b < a, ∀ c < b, Agrees R c (A b) (A c)

/-- Possible tagged guesses for a set of finite combinations. -/
abbrev Request := Set (Bool × Word)

/-- A finite constraint on the earlier columns of a guessed combination. -/
def Meets (R : Seeds) (A : I → Col) (W : Request) (s : Bool)
    (F : Finset Coord) (v : Word) : Prop :=
  (s, v) ∈ W ∧ ∀ p ∈ F, read R A s v p = 0

/-- Finite tests on earlier coordinates can be met with arbitrarily high support. -/
def Ready (R : Seeds) (A : I → Col) (a : I) (W : Request) (s : Bool) : Prop :=
  ∀ i < a, ∀ F : Finset Coord, (∀ p ∈ F, p.1 < a) →
    ∃ b < a, ∃ v, Below b v ∧ Meets R A W s F v ∧ ∃ j ∈ v.support, i < j

/-- An initial segment of the new column. -/
structure Segment (R : Seeds) (A : I → Col) (a : I) where
  /-- Endpoint excluded from the initial segment. -/
  bound : I
  /-- The endpoint is below the current stage. -/
  lt : bound < a
  /-- Entries beyond the endpoint are immaterial. -/
  col : Col
  /-- The segment agrees with the column at its endpoint up to a correction. -/
  fit : Agrees R bound col (A bound)

variable {R : Seeds} {A : I → Col} {a b : I} {W : Request} {s : Bool}

/-- An earlier endpoint can be moved to any later one. -/
theorem Segment.extend (x : Segment R A a) (hc : Coherent R A a)
    (hab : b < a) (hxb : x.bound ≤ b) : ∃ y : Segment R A a,
    y.bound = b ∧ ∀ i < x.bound, y.col i = x.col i := by
  rcases hxb.eq_or_lt with he | ht
  · exact ⟨x, he, fun _ _ ↦ rfl⟩
  obtain ⟨z, hz, hzx⟩ := x.fit
  obtain ⟨w, hw, hwb⟩ := hc b hab _ ht
  refine ⟨⟨b, hab, A b + (z - w), z - w, hz.sub hw, fun _ _ ↦ rfl⟩, rfl, ?_⟩
  intro i hi
  change A b i + (z i - w i) = _
  rw [hwb i hi, hzx i hi]
  abel

/-- Correct a segment at its last active marker. -/
theorem Segment.adjust (x : Segment R A a) (s : Bool) (v : Word) (j : I)
    (hj : j ∈ v.support) (ht : ∀ k ∈ v.support, k ≤ j) :
    ∃ y : Segment R A a, y.bound = x.bound ∧ (∀ i < j, y.col i = x.col i) ∧
      test (signed s y.col) v = 0 := by
  by_cases h : test (signed s x.col) v = 0
  · exact ⟨x, rfl, fun _ _ ↦ rfl, h⟩
  have h1 : ∀ a : K, a ≠ 0 → a = 1 := by decide
  obtain ⟨z, hz, he⟩ := x.fit
  refine ⟨⟨x.bound, x.lt, x.col - mark R j, z - mark R j,
    hz.sub (correction_mark R j), ?_⟩, rfl, ?_, ?_⟩
  · intro i hi
    rw [Pi.sub_apply, Pi.sub_apply, he i hi, add_sub_assoc]
  · intro i hi
    change (x.col - mark R j) i = _
    simp [mark, hi]
  · have heq : signed s (x.col - mark R j) = signed s x.col - mark R j := by
      unfold signed
      abel
    change test (signed s (x.col - mark R j)) v = 0
    rw [heq, test_sub, h1 _ h, test_mark R j hj ht, sub_self]

/-- One step in the construction, including a new witness when the guess is viable. -/
theorem Segment.step (x : Segment R A a) (hc : Coherent R A a)
    (k : I) (hk : k < a) (F : Finset Coord) (hf : ∀ p ∈ F, p.1 < a)
    (W : Request) (s : Bool) :
    ∃ y : Segment R A a, x.bound ≤ y.bound ∧ k ≤ y.bound ∧
      (∀ i < x.bound, y.col i = x.col i) ∧
      (Ready R A a W s → ∃ v, Below y.bound v ∧ Meets R A W s F v ∧
        test (signed s y.col) v = 0) := by
  have hk' := max_lt x.lt hk
  by_cases h : Ready R A a W s
  · obtain ⟨b, hb, v, hv, hm, j, hj, hjk⟩ := h _ hk' F hf
    obtain ⟨i, hi, hi'⟩ := Finset.exists_max_image v.support id ⟨j, hj⟩
    have hji : j ≤ i := hi' j hj
    have hx : x.bound < i := lt_of_le_of_lt (le_max_left _ _) (hjk.trans_le hji)
    have hxb := hx.trans (hv i hi)
    have hkb := (lt_of_le_of_lt (le_max_right _ _) hjk).trans (hv j hj)
    obtain ⟨y, hy, he⟩ := x.extend hc hb hxb.le
    obtain ⟨z, hz, he', ht⟩ := y.adjust s v i hi hi'
    exact ⟨z, by rw [hz, hy]; exact hxb.le, by rw [hz, hy]; exact hkb.le,
      fun l hl ↦ (he' l (hl.trans hx)).trans (he l hl),
      fun _ ↦ ⟨v, by rw [hz, hy]; exact hv, hm, ht⟩⟩
  · obtain ⟨y, hy, he⟩ := x.extend hc hk' (le_max_left _ _)
    exact ⟨y, by rw [hy]; exact le_max_left _ _, by rw [hy]; exact le_max_right _ _,
      he, fun h' ↦ (h h').elim⟩

end TopologyByExample.OpenProblems.Resolved.PairedCubes
