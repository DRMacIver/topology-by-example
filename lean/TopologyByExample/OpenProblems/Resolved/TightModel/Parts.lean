/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.OpenProblems.Resolved.TightModel.Graft

/-!
# Reading coded pairs

Use total projections with default value the empty set.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
variable {h l c d e v w γ L E F : ZFSet.{u}}

namespace Parts

/-- Project a coded pair. -/
def part (i : Bool) (p : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if h : ∃ x y, p = ZFSet.pair x y then
    if i then h.choose else h.choose_spec.choose
  else ∅

/-- First projection. -/
abbrev left := part.{u} true

/-- Second projection. -/
abbrev right := part.{u} false

/-- Projection on an ordered pair. -/
theorem part_pair (i : Bool) (x y : ZFSet.{u}) : part i (ZFSet.pair x y) = if i then x else y := by
  have h : ∃ a b, ZFSet.pair x y = ZFSet.pair a b := ⟨_, _, rfl⟩
  rw [part, dite_eq_left h]
  have e := ZFSet.pair_inj.mp h.choose_spec.choose_spec
  split
  · exact e.1.symm
  exact e.2.symm

/-- First entry. -/
@[simp] theorem left_pair (x y : ZFSet.{u}) : left (ZFSet.pair x y) = x :=
  part_pair true x y

/-- Second entry. -/
@[simp] theorem right_pair (x y : ZFSet.{u}) : right (ZFSet.pair x y) = y :=
  part_pair false x y

/-- Project in a transitive model. -/
theorem components (h : ZFSet.pair x y ∈ V) : x ∈ V ∧ y ∈ V := by
  have hp : ({x, y} : ZFSet.{u}) ∈ V := trans h (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨trans hp (ZFSet.mem_pair.mpr (.inl rfl)), trans hp (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- Both projections preserve the ground model. -/
theorem closed (hp : p ∈ V) : left p ∈ V ∧ right p ∈ V := by
  by_cases he : ∃ x y, p = ZFSet.pair x y
  · obtain ⟨x, y, rfl⟩ := he
    rw [left_pair, right_pair]
    exact components hp
  simp only [left, right, part, dite_eq_right he, empty_mem, and_self]

/-- The projections of an element of a product. -/
theorem of_prod (h : p ∈ ZFSet.prod X Y) : left p ∈ X ∧ right p ∈ Y ∧
    p = ZFSet.pair (left p) (right p) := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
  rw [left_pair, right_pair]
  exact ⟨hx, hy, rfl⟩

/-- Definability of the projections. -/
theorem def_part (i : Bool) : Definable2 V (fun z p ↦ z = part i p) := by
  have h : DefinablePred V (fun ρ ↦
      (∃ x ∈ V, ∃ y ∈ V, ρ 1 = ZFSet.pair x y ∧ ρ 0 = if i then x else y) ∨
      (¬ ∃ x ∈ V, ∃ y ∈ V, ρ 1 = ZFSet.pair x y) ∧ ρ 0 = ∅) := by
    cases i <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> zfdef
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  constructor
  · rintro (⟨x, _, y, _, he, hz⟩ | ⟨he, hz⟩)
    · rwa [he, part_pair]
    rw [part, dite_eq_right]
    · exact hz
    rintro ⟨x, y, hp⟩
    obtain ⟨hx, hy⟩ := components (hp ▸ hv 1 : ZFSet.pair x y ∈ V)
    exact he ⟨x, hx, y, hy, hp⟩
  intro h
  by_cases he : ∃ x y, ρ 1 = ZFSet.pair x y
  · obtain ⟨x, y, hp⟩ := he
    obtain ⟨hx, hy⟩ := components (hp ▸ hv 1 : ZFSet.pair x y ∈ V)
    exact .inl ⟨x, hx, y, hy, hp, h.trans ((congrArg (part i) hp).trans (part_pair i x y))⟩
  rw [part, dite_eq_right he] at h
  exact .inr ⟨fun ⟨x, _, y, _, hp⟩ ↦ he ⟨x, y, hp⟩, h⟩

end Parts

end TopologyByExample.Forcing.LevelSelection
