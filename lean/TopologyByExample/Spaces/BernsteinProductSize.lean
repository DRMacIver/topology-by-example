/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinProductBasic

/-!
# Size of a product of distinct factors

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCross

open BernsteinAction

variable (A : Set Index)

/-- A binary choice can be made independently at each index. -/
theorem lower : 2 ^ #A ≤ #(Product A) := by
  classical
  have (i : A) : 2 ≤ #(Space i.val) := by
    have := nontrivial i.val
    exact two_le_iff.mpr (exists_pair_ne _)
  have h (i : A) : Nonempty (Bool ↪ Space i.val) := by
    rw [← Cardinal.le_def, mk_bool]
    exact this i
  let e (i : A) := Classical.choice (h i)
  let f (x : A → Bool) : Product A := fun i ↦ e i (x i)
  have hf : Injective f := fun x y h ↦ funext fun i ↦ (e i).injective (congrFun h i)
  exact (show 2 ^ #A = #(A → Bool) by rw [← power_def, mk_bool]).trans_le
    (mk_le_of_injective hf)

/-- Each coordinate is a point of the plane. -/
theorem cardinality [Infinite A] : #(Product A) = 2 ^ #A := by
  let f (x : Product A) (i : A) : Plane := (x i).val
  have hf : Injective f := fun _ _ h ↦ funext fun i ↦ Subtype.ext (congrFun h i)
  refine le_antisymm ((mk_le_of_injective hf).trans_eq ?_) (lower A)
  rw [← power_def, show #Plane = 𝔠 by
    rw [Plane, mk_prod, lift_id, mk_real, mul_eq_self aleph0_le_continuum],
    ← two_power_aleph0, ← power_mul, aleph0_mul_mk_eq]

theorem continuum_power (h : #A = 𝔠) : #(Product A) = 2 ^ 𝔠 := by
  have : Infinite A := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans_eq h.symm)
  rw [cardinality A, h]

theorem very_large (h : #A = 2 ^ 𝔠) : ¬#(Product A) ≤ 2 ^ 𝔠 :=
  ((cantor (2 ^ 𝔠)).trans_le (h ▸ lower A)).not_ge

/-- A continuum-sized set of indices with a canonical parametrisation. -/
def singletons : Set Index := range fun r : ℝ ↦ ({r} : Set ℝ)

theorem singleton_card : #singletons = 𝔠 := by
  rw [singletons, mk_range_eq _ (by intro x y; simp), mk_real]

theorem full_card : #(univ : Set Index) = 2 ^ 𝔠 := by rw [mk_univ, size]

theorem uncountable_of_small (h : #A = 𝔠) : Uncountable A :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq h.symm)

theorem uncountable_of_large (h : 𝔠 < #A) : Uncountable A :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans h)

end TopologyByExample.BernsteinCross
