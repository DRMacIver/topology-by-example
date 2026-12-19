/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideRows

/-!
# Refining cylinders by cones

A countable set of columns is distinguished at some common height.
This gives the density of the rows and a test for simultaneous realization
of a condition with a prescribed cylinder widened to cones.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.WideLindelof

open OrdinalCombinatorics

/-- Agreement down to a height implies agreement at every smaller height. -/
theorem cut_mono {x y : Column} {a b : I} (h : a ≤ b)
    (he : x ∩ Iio b = y ∩ Iio b) : x ∩ Iio a = y ∩ Iio a := by
  simpa only [inter_assoc, inter_eq_self_of_subset_right (Iio_subset_Iio h)] using
    congrArg (· ∩ Iio a) he

/-- Some countable height distinguishes all columns in the given countable set. -/
theorem distinguish {D : Set Column} (hd : D.Countable) :
    ∃ a : I, InjOn (fun x : Column ↦ x ∩ Iio a) D := by
  classical
  have hw (x y : Column) : ∃ i : I, (i ∈ x ↔ i ∈ y) → x = y := by
    by_contra! he
    obtain ⟨i⟩ := (inferInstance : Nonempty I)
    exact (he i).2 (Set.ext fun j ↦ (he j).1)
  choose w hw using hw
  obtain ⟨a, ha⟩ := exists_bound_of_countable
    ((hd.prod hd).image fun t ↦ w t.1 t.2)
  refine ⟨a, fun x hx y hy he ↦ hw x y ?_⟩
  have hi : w x y ∈ Iio a := ha ⟨(x, y), ⟨hx, hy⟩, rfl⟩
  change x ∩ Iio a = y ∩ Iio a at he
  simpa only [mem_inter_iff, hi, and_true] using
    (show w x y ∈ x ∩ Iio a ↔ w x y ∈ y ∩ Iio a by rw [he])

open Classical in
/-- Require the same bits as a row on the cones around a finite set of columns. -/
def lock (a : I) (E : Finset Column) (y : Row) : Condition :=
  E.image fun x ↦ rule a x (y x)

open Classical in
/-- The lock implies agreement on the specified columns. -/
theorem Realizes.agree {a : I} {E : Finset Column} {y z : Row}
    (h : Realizes z (lock a E y)) : ∀ x ∈ E, z x = y x :=
  fun x hx ↦ h (rule a x (y x)) (Finset.mem_image_of_mem _ hx) x rfl

/-- Simultaneous realization from agreement on all overlaps. -/
theorem compatible {a : I} {E : Finset Column} {y w : Row} {p : Condition}
    (ha : InjOn (fun x : Column ↦ x ∩ Iio a) E)
    (hp : Realizes w p)
    (ho : ∀ r ∈ p, ∀ x ∈ E, (∃ z ∈ r.cone, z ∩ Iio a = x ∩ Iio a) → y x = r.bit) :
    ∃ v, Realizes v p ∧ Realizes v (lock a E y) := by
  classical
  let v : Row := fun z ↦ if h : ∃ x ∈ E, z ∩ Iio a = x ∩ Iio a then y h.choose else w z
  refine ⟨v, ?_, ?_⟩
  · intro r hr z hz
    dsimp only [v]
    split
    · rename_i h
      exact ho r hr h.choose h.choose_spec.1 ⟨z, hz, h.choose_spec.2⟩
    exact hp r hr z hz
  intro r hr
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hr
  intro z hz
  have he : z ∩ Iio a = x ∩ Iio a := hz
  have h : ∃ u ∈ E, z ∩ Iio a = u ∩ Iio a := ⟨x, hx, he⟩
  dsimp only [v]
  rw [dite_eq_left h]
  exact congrArg y (ha h.choose_spec.1 hx (h.choose_spec.2.symm.trans he))

/-- The rows realize every finite pattern. -/
theorem Matrix.realize (m : Matrix) (E : Finset Column) (y : Row) :
    ∃ i, ∀ x ∈ E, m.row i x = y x := by
  obtain ⟨a, ha⟩ := distinguish E.countable_toSet
  obtain ⟨v, _, hv⟩ := compatible (y := y) ha (w := y) (p := ∅)
    (by simp [Realizes]) (by simp)
  obtain ⟨i, hi⟩ := m.seed ⟨_, v, hv⟩
  exact ⟨i, Realizes.agree hi⟩

end TopologyByExample.WideLindelof
