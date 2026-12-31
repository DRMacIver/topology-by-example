/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Scheduling the cuts

The initial ordinal of the power set has cofinality greater than the size of
the underlying space. Partition it into equally large sets, one per request.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.ClopenRefinement

/-- Every list of stages indexed by points has a strict upper bound. -/
def BoundedStages (X J : Type*) [LinearOrder J] : Prop :=
  ∀ u : X → J, ∃ k, ∀ x, u x < k

/-- Every pair recurs cofinally often in the schedule. -/
def Repeats {J X : Type*} [LinearOrder J] (request : J → Set X × Set X) : Prop :=
  ∀ (A B : Set X) (k : J), ∃ j, k ≤ j ∧ request j = (A, B)

variable (X : Type*)

/-- Stages are indexed by the initial ordinal of the power set of the points. -/
abbrev Index := (#(Set X)).ord.ToType

/-- There are exactly as many stages as subsets of the underlying space. -/
theorem mk_index : #(Index X) = 2 ^ #X := by
  rw [Index, mk_toType, card_ord, mk_set]

variable [Infinite X]

/-- There are infinitely many stages. -/
theorem infinite_index : Infinite (Index X) := by
  rw [infinite_iff, mk_index]
  exact (aleph0_le_mk X).trans (cantor _).le

/-- König's theorem gives the bound on support needed at the final stage. -/
theorem bounded_index : BoundedStages X (Index X) := by
  intro u
  have h : ¬ IsCofinal (range u) := by
    intro hu
    have hc := (Order.cof_le hu).trans mk_range_le
    have hc' : (2 ^ #X : Cardinal).ord.cof ≤ #X := by
      simpa only [Index, Ordinal.cof_toType, mk_set] using hc
    exact (lt_cof_ord_power (aleph0_le_mk X) Cardinal.one_lt_two).not_ge hc'
  obtain ⟨k, hk⟩ := not_isCofinal_iff.mp h
  exact ⟨k, fun x ↦ hk _ (mem_range_self x)⟩

/-- Reserve a distinct stage for every pair of subsets and repetition index. -/
noncomputable def listing : ((Set X × Set X) × Index X) ≃ Index X := by
  apply Classical.choice
  apply Cardinal.eq.mp
  have h := (aleph0_le_mk X).trans (cantor _).le
  simp only [mk_prod, lift_id, mk_set, mk_index, mul_eq_self h]

/-- The schedule forgets the repetition index. -/
noncomputable def schedule (j : Index X) : Set X × Set X :=
  ((listing X).symm j).1

/-- Each pair recurs cofinally because no proper initial segment has full cardinality. -/
theorem repeats_schedule : Repeats (schedule X) := by
  intro A B k
  let f (i : Index X) := listing X ((A, B), i)
  have hc : IsCofinal (range f) := by
    by_contra h
    obtain ⟨j, hj⟩ := not_isCofinal_iff.mp h
    let g : Index X → Iio j := fun i ↦ ⟨f i, hj _ (mem_range_self i)⟩
    have hg : Function.Injective g := by
      intro i l he
      exact (Prod.mk.inj ((listing X).injective (congrArg Subtype.val he))).2
    exact (mk_Iio_lt j (by simp only [Index, mk_toType, card_ord, Ordinal.type_toType])).not_ge
      (mk_le_of_injective hg)
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hc k
  exact ⟨f i, hi, by simp only [schedule, f, Equiv.symm_apply_apply]⟩

end TopologyByExample.ClopenRefinement
