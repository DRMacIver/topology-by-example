/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Logic.Relation

/-!
# Numbering the vertices of a graph of countable degree

Countable degree gives countable components. Assign distinct natural
numbers within each component so that each vertex has only finitely
many earlier neighbours.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Relation

variable {V : Type} {R : V → V → Prop}

private theorem countable_component (h : ∀ x, {y | R x y}.Countable) (x : V) :
    {y | ReflTransGen R x y}.Countable := by
  let N (S : Set V) := ⋃ y ∈ S, {z | R y z}
  have hn (n : ℕ) : (N^[n] {x}).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ih.biUnion fun y _ ↦ h y
  refine (countable_iUnion hn).mono ?_
  intro y hy
  change ReflTransGen R x y at hy
  induction hy with
  | refl => exact mem_iUnion.mpr ⟨0, mem_singleton _⟩
  | @tail y z _ hyz ih =>
    obtain ⟨n, hn⟩ := mem_iUnion.mp ih
    refine mem_iUnion.mpr ⟨n + 1, ?_⟩
    rw [Function.iterate_succ_apply']
    exact mem_iUnion₂.mpr ⟨y, hn, hyz⟩

/-- Number a graph of countable degree injectively on each component. -/
theorem finite_earlier (hs : ∀ x y, R x y → R y x) (h : ∀ x, {y | R x y}.Countable) :
    ∃ r : V → ℕ, (∀ x y, R x y → r x = r y → x = y) ∧
      ∀ x, {y | R x y ∧ r y < r x}.Finite := by
  classical
  let C (x : V) := {y | ReflTransGen R x y}
  have hc (x : V) : (C x).Countable := countable_component h x
  have he (x y : V) (hxy : R x y) : C x = C y :=
    Set.ext fun _ ↦ ⟨(ReflTransGen.single (hs _ _ hxy)).trans,
      (ReflTransGen.single hxy).trans⟩
  let f (S : Set V) : V → ℕ :=
    if hu : S.Countable then (countable_iff_exists_injOn.mp hu).choose else fun _ ↦ 0
  have hf (x : V) : InjOn (f (C x)) (C x) := by
    simp only [f, dite_eq_left (hc x)]
    exact (countable_iff_exists_injOn.mp (hc x)).choose_spec
  let r (x : V) := f (C x) x
  have hr (x y : V) (hxy : R x y) : r y = f (C x) y := by
    rw [he x y hxy]
  refine ⟨r, fun x y hxy hne ↦ hf x (show x ∈ C x from .refl)
    (show y ∈ C x from ReflTransGen.single hxy) (hne.trans (hr _ _ hxy)), fun x ↦ ?_⟩
  refine (finite_Iio (r x)).of_injOn (f := f (C x)) ?_ ((hf x).mono ?_)
  · intro y hy
    exact (hr x y hy.1).symm ▸ hy.2
  exact fun _ hy ↦ ReflTransGen.single hy.1

end TopologyByExample.MooreGraphs
