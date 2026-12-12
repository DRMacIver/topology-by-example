/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Regular

/-! # Consequences of regular extraction for the weight of a locally compact space

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals
open TopologyByExample.OpenProblems.Solutions.ScottBool

namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

variable {X : Type} [TopologicalSpace X]

/-- Picking one point in each member of a disjoint collection of nonempty regular
opens gives a discrete set with exactly the cardinality of that collection. -/
theorem discrete_of_antichain (U : Set (RegOpen X)) (hd : U.Pairwise Disjoint)
    (hn : ∀ u ∈ U, u ≠ ⊥) : ∃ D : Set X, IsDiscrete D ∧ #D = #U := by
  classical
  choose f hf using fun u : U ↦ Set.ne_empty_iff_nonempty.mp
    (RegOpen.eq_bot_iff'.not.mp (hn u u.property))
  have he (i j : U) (hij : i ≠ j) : f j ∉ i.val.val := by
    intro hj
    have hh := (hd i.property j.property (Subtype.coe_ne_coe.mpr hij)).eq_bot
    have hbot := RegOpen.eq_bot_iff'.mp hh
    exact (show f j ∈ (∅ : Set X) from hbot ▸ (show f j ∈ (i.val ⊓ j.val).val from ⟨hj,hf j⟩)).elim
  have hinj : Function.Injective f := by
    intro i j h
    by_contra hij
    exact he i j hij (h ▸ hf i)
  refine ⟨range f, ?_, Cardinal.mk_range_eq f hinj⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨i.val.val, i.val.isOpen, subset_antisymm ?_ (singleton_subset_iff.mpr
    ⟨hf i, mem_range_self _⟩)⟩
  rintro _ ⟨hx, j, rfl⟩
  by_cases hij : i = j
  · simp [hij]
  · exact (he i j hij hx).elim

variable [LocallyCompactSpace X] [RegularSpace X]

/-- A small-cellularity bound and a bound on the spread by 2^d imply that the
weight is bounded by 2^d as well. In particular this applies when d is the spread. -/
theorem weight_le_two_pow_of_bounds (d : Cardinal) (hd : ℵ₀ ≤ d)
    (hc : ∀ D : Set (RegOpen X), D.Pairwise Disjoint → (∀ a ∈ D, a ≠ ⊥) → #D ≤ d)
    (hs : ∀ D : Set X, IsDiscrete D → #D ≤ 2 ^ d) : weight X ≤ 2 ^ d := by
  by_contra! h
  have hω := hd.trans (Cardinal.cantor d).le
  let μ : Cardinal := Order.succ ((2 : Cardinal) ^ d)
  let κ := Order.succ d
  have hsκ : κ ≤ 2 ^ d := Order.succ_le_of_lt (Cardinal.cantor d)
  obtain ⟨D, hD, hμD⟩ := exists_discrete_of_regular (X := X) μ κ (isRegular_succ hω)
    (isRegular_succ hd) (hsκ.trans_lt (Order.lt_succ _)) (Order.succ_le_of_lt h)
    (fun U hU hn ↦ Order.lt_succ_of_le (hc U hU hn)) (fun b hb ↦ by
      refine ⟨2 ^ d, Order.lt_succ _, hsκ, Order.le_of_lt_succ hb, ?_⟩
      intro e he
      rw [← power_mul]
      exact power_le_power_left two_ne_zero (mul_le_of_le hd le_rfl (Order.le_of_lt_succ he)))
  exact (Order.lt_succ ((2 : Cardinal) ^ d)).not_ge (hμD.trans (hs D hD))

/-- The weight of a locally compact regular space is at most two to the power
of any infinite upper bound on the cardinalities of its discrete subsets. -/
theorem weight_le_two_pow (s : Cardinal) (hω : ℵ₀ ≤ s)
    (hs : ∀ D : Set X, IsDiscrete D → #D ≤ s) : weight X ≤ 2 ^ s := by
  refine weight_le_two_pow_of_bounds s hω (fun U hu hn ↦ ?_) fun D hd ↦
    (hs D hd).trans (Cardinal.cantor s).le
  obtain ⟨D, hd, he⟩ := discrete_of_antichain U hu hn
  exact he ▸ hs D hd

/-- If the infinite spread is attained on E, every discrete D satisfies
w(X)^|D| ≤ 2^|E|. -/
theorem weight_pow_le_of_attained (E : Set X) (hω : ℵ₀ ≤ #E)
    (hs : ∀ D : Set X, IsDiscrete D → #D ≤ #E) (D : Set X) (hd : IsDiscrete D) :
    weight X ^ #D ≤ 2 ^ #E := by
  apply (power_le_power_right (weight_le_two_pow #E hω hs)).trans
  rw [←power_mul]
  exact power_le_power_left two_ne_zero (mul_le_of_le hω le_rfl (hs D hd))

end TopologyByExample.OpenProblems.Solutions.ShelahWeight
