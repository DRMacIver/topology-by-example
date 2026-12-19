/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Finset.Image
public import Mathlib.Algebra.Group.Prod
import Mathlib.Data.Fintype.Sets
import Mathlib.Tactic.Abel

/-!
# Independent tests on an abelian group

The two finite sets of a tag record positive and negative membership
requirements. Each subset of the index set gives a homomorphism by adding
the coefficients at the tags it satisfies. One extra summand makes it
easy to exchange any two tests by a shear.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FrechetJoin

variable {I G : Type} [AddCommGroup G]

/-- A positive and a negative list of coordinates. -/
abbrev Tag (I : Type) := Finset I × Finset I

/-- Tests are defined even on incompatible pairs of lists. -/
def Accepts (A : Set I) (p : Tag I) : Prop :=
  (∀ i ∈ p.1, i ∈ A) ∧ ∀ i ∈ p.2, i ∉ A

/-- A finite family of subsets can be separated by tests on finite lists. -/
theorem isolate (F : Finset (Set I)) (A : Set I) :
    ∃ p : Tag I, Accepts A p ∧ ∀ B ∈ F, Accepts B p → B = A := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨(∅, ∅), by simp [Accepts]⟩
  | @insert B F _ ih =>
    obtain ⟨⟨u, v⟩, ⟨hu, hv⟩, hh⟩ := ih
    by_cases h : B = A
    · exact ⟨(u, v), ⟨hu, hv⟩, fun C hc hC ↦
        (Finset.mem_insert.mp hc).elim (fun e ↦ e.trans h) fun h' ↦ hh C h' hC⟩
    obtain ⟨i, hi⟩ : ∃ i, ¬ (i ∈ A ↔ i ∈ B) := by
      by_contra! he
      exact h (Set.ext he).symm
    by_cases ha : i ∈ A
    · refine ⟨(insert i u, v), ⟨fun j hj ↦ ?_, hv⟩, fun C hc hC ↦ ?_⟩
      · exact (Finset.mem_insert.mp hj).elim (fun e ↦ e.symm ▸ ha) (hu j)
      rcases Finset.mem_insert.mp hc with rfl | hc
      · exact (hi (iff_of_true ha (hC.1 i (Finset.mem_insert_self _ _)))).elim
      exact hh C hc ⟨fun j hj ↦ hC.1 j (Finset.mem_insert_of_mem hj), hC.2⟩
    · refine ⟨(u, insert i v), ⟨hu, fun j hj ↦ ?_⟩, fun C hc hC ↦ ?_⟩
      · exact (Finset.mem_insert.mp hj).elim (fun e ↦ e.symm ▸ ha) (hv j)
      rcases Finset.mem_insert.mp hc with rfl | hc
      · exact (hi (iff_of_false ha (hC.2 i (Finset.mem_insert_self _ _)))).elim
      exact hh C hc ⟨hC.1, fun j hj ↦ hC.2 j (Finset.mem_insert_of_mem hj)⟩

/-- The coefficient group and the free first coordinate. -/
abbrev Letters (I G : Type) [AddCommGroup G] := G × (Tag I →₀ G)

/-- Add all coefficients at tags accepted by a set. -/
def subtotal (A : Set I) : (Tag I →₀ G) →+ G := by
  classical
  exact Finsupp.liftAddHom fun p ↦ if Accepts A p then AddMonoidHom.id G else 0

/-- Add the unrestricted coordinate to the subtotal. -/
def test (A : Set I) : Letters I G →+ G where
  toFun z := z.1 + subtotal A z.2
  map_zero' := by simp
  map_add' x y := by simp [add_add_add_comm]

/-- Any finitely many distinct tests admit simultaneous arbitrary values. -/
theorem interpolate (F : Finset (Set I)) (y : Set I → G) :
    ∃ z : Letters I G, ∀ A ∈ F, test A z = y A := by
  classical
  choose p hp he using fun A ↦ isolate F A
  refine ⟨(0, ∑ B ∈ F, Finsupp.single (p B) (y B)), fun A hA ↦ ?_⟩
  change (0 : G) + subtotal A (∑ B ∈ F, Finsupp.single (p B) (y B)) = y A
  rw [zero_add, map_sum, Finset.sum_eq_single_of_mem A hA]
  · simp [subtotal, Finsupp.liftAddHom_apply, hp]
  intro B _ hB
  have hn : ¬ Accepts A (p B) := fun h ↦ hB (he B A hA h).symm
  simp [subtotal, Finsupp.liftAddHom_apply, hn]

/-- A change of the first coordinate takes the second test back to the first. -/
def shear (A B : Set I) : Letters I G ≃+ Letters I G where
  toFun z := (z.1 + (subtotal A z.2 - subtotal B z.2), z.2)
  invFun z := (z.1 - (subtotal A z.2 - subtotal B z.2), z.2)
  left_inv z := by simp
  right_inv z := by simp
  map_add' x y := by
    apply Prod.ext
    · simp
      abel
    · rfl

/-- The shear intertwines the two tests. -/
theorem test_shear (A B : Set I) (z : Letters I G) :
    test B (shear A B z) = test A z := by
  change z.1 + (subtotal A z.2 - subtotal B z.2) + subtotal B z.2 = z.1 + subtotal A z.2
  abel

end TopologyByExample.FrechetJoin
