/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Codes

/-!
# A simultaneous choice of point ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open Cardinal hiding univ
open BooleanLuzin

/-- Suppose there are fewer point-record pairs than labels and, for fixed
source label, point pair and record, at most one target label is possible.
We can label all the points so no two distinct points carry records in
both directions. -/
theorem avoid_pairs {A C L : Type} [Nonempty L] (h : #(A × C) < #L)
    (R : A → L → A → L → C → Prop)
    (hu : ∀ x i y c j k, R x i y j c → R x i y k c → j = k) :
    ∃ f : A → L, ∀ x y c d, R x (f x) y (f y) c → R y (f y) x (f x) d → x = y := by
  classical
  obtain ⟨_, hw⟩ := exists_wellFoundedLT A
  have step (y : A) (rec : ∀ x, x < y → L) :
      ∃ j, ∀ x (h : x < y) c, ¬ R x (rec x h) y j c := by
    have possible (t : (Iio y) × C) :
        ∃ j, ∀ k, R t.1.val (rec _ t.1.property) y k t.2 → j = k := by
      by_cases he : ∃ k, R t.1.val (rec _ t.1.property) y k t.2
      · obtain ⟨j, hj⟩ := he
        exact ⟨j, fun k ↦ hu _ _ _ _ _ _ hj⟩
      exact ⟨Classical.arbitrary L, fun k hk ↦ (he ⟨k, hk⟩).elim⟩
    choose bad hbad using possible
    have hn : ¬ Surjective bad := by
      intro hs
      have hm : #(Iio y × C) ≤ #(A × C) := by
        simp only [mk_prod, lift_id]
        exact mul_le_mul' (mk_set_le _) le_rfl
      exact h.not_ge ((mk_le_of_surjective hs).trans hm)
    obtain ⟨j, hj⟩ := not_forall.mp hn
    exact ⟨j, fun x hx c hr ↦ hj ⟨(⟨x, hx⟩, c), hbad _ j hr⟩⟩
  choose g hg using step
  let f := WellFounded.fix (C := fun _ : A ↦ L) hw g
  have avoid (x y : A) (hx : x < y) (c : C) : ¬ R x (f x) y (f y) c := by
    have he : f y = g y fun z _ ↦ f z := WellFounded.fix_eq _ _ _
    rw [he]
    exact hg y (fun z _ ↦ f z) x hx c
  exact ⟨f, fun x y c d hc hd ↦ le_antisymm
    (le_of_not_gt fun h ↦ avoid y x h d hd) (le_of_not_gt fun h ↦ avoid x y h c hc)⟩

/-- A choice of all the shell prescriptions excluding all distinct
mutually compatible pairs, simultaneously for every countable record. -/
theorem exists_prescription :
    ∃ f : Branch → Free, ∀ x y c d,
      Compatible c (choice x (f x)).point (choice y (f y)).point →
      Compatible d (choice y (f y)).point (choice x (f x)).point → x = y := by
  have : Nonempty Free := ⟨⟨Ultrafilter.of atTop, Ultrafilter.of_le _⟩⟩
  have h : #(Branch × Code) < #Free := by
    rw [mk_prod, lift_id, lift_id, mk_branch, mk_codes, continuum_mul_self]
    exact many_free
  exact avoid_pairs h
    (fun x i y j c ↦ Compatible c (choice x i).point (choice y j).point)
    (fun _ _ _ _ _ _ ↦ unique_target)

/-- The prescribed shell ultrafilter at each branch. -/
def prescription := exists_prescription.choose

/-- The same direction on Baire space will be used on every dense subset. -/
def direction : Direction Branch where
  point x := (choice x (prescription x)).point
  converges x := (choice x _).converges
  avoids x := (choice x _).avoids

theorem direction_remote (x : Branch) {D : Set Branch} (ho : IsOpen D) (hd : Dense D) :
    ∃ V ∈ direction.point x, IsOpen V ∧ closure V ⊆ insert x D :=
  (choice x _).remote D ho hd

theorem direction_unique {x y : Branch} {c d : Code}
    (h : Compatible c (direction.point x) (direction.point y))
    (k : Compatible d (direction.point y) (direction.point x)) : x = y :=
  exists_prescription.choose_spec x y c d h k

end TopologyByExample.RigidTraces
