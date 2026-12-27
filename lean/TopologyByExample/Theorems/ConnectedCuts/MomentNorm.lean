/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.WeightedNorm
public import TopologyByExample.Theorems.ConnectedCuts.Periodic
public import TopologyByExample.Theorems.ConnectedCuts.Restriction

/-!
# The norm hull lies in the moment space

More annihilating summands than variables force a moment to vanish.
Resolve one coordinate into projected terms. In each term at most one
annihilator is lost, so the induction can continue on the remaining
variables.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

theorem vanish_of_splits {U : Window} {s : Finset ℕ} {f : Full}
    {W : ℕ → Window} {p : ℕ → V →ₗ[Scalar] V}
    (hp : Splits s W p) (hu : ∀ i ∈ s, (W i).val ≤ U.val)
    (hf : ∀ i ∈ s, (W i).norm f = 0) (t : Finset ℕ) (ht : t.card < s.card) :
    sumOn U t f = 0 := by
  induction t using Finset.induction_on generalizing s f with
  | empty =>
    obtain ⟨i, hi⟩ := Finset.card_pos.mp (Finset.card_empty ▸ ht)
    have hz := congrFun (Window.norm_mono (hu i hi) (hf i hi)) 0
    simpa only [sumOn_apply, mono, Finset.prod_empty, mul_one, Window.norm_apply,
      zero_add, Pi.zero_apply] using hz
  | @insert a t ha ih =>
    rw [Finset.card_insert_of_notMem ha] at ht
    let v := fun i ↦ (coord a).comp (p i)
    let r := coord a - ∑ i ∈ s, v i
    have hr : sumOn U t (weight f r) = 0 :=
      ih hp hu (fun j hj ↦ weighted_norm (hf j hj) (remainder_zero hp a hj)) (by omega)
    have hv : ∀ i ∈ s, sumOn U t (weight f (v i)) = 0 := by
      intro i hi
      have hp' : Splits (s.erase i) W p := by
        intro j hj x hx k hk
        exact hp j (Finset.mem_of_mem_erase hj) x hx k (Finset.mem_of_mem_erase hk)
      refine ih hp' (fun j hj ↦ hu j (Finset.mem_of_mem_erase hj)) ?_ ?_
      · intro j hj
        exact weighted_norm (hf j (Finset.mem_of_mem_erase hj)) (projected_zero hp hi hj a)
      · rw [Finset.card_erase_of_mem hi]
        omega
    have he : coord a = r + ∑ i ∈ s, v i := (sub_add_cancel _ _).symm
    rw [sumOn_insert ha, he, map_add, map_sum, map_add, map_sum, hr,
      Finset.sum_eq_zero hv, zero_add]

theorem fullHull_le : fullHull ≤ full := by
  intro f hf k
  obtain ⟨U, W, p, hp, hu, hw⟩ := exists_split_norms hf (Finset.range (k + 1))
  obtain ⟨m, hm⟩ := finite_subset_initial U.property
  refine ⟨m, fun n hn t ht ↦ ?_⟩
  apply vanish_of_splits hp (fun j hj _ hx ↦ initial_mono hn (hm (hu j hj hx))) hw
  rw [Finset.card_range]
  exact Nat.lt_succ_of_le ht

theorem hull_le : hull ≤ space := Submodule.map_mono fullHull_le

theorem subgroup_le : subgroup ≤ space := subgroup_le_hull.trans hull_le

theorem monochromatic (χ : Coordinate → Bool) :
    ∃ f ∈ space, f ≠ 0 ∧ ∃ b, ∀ v, f v ≠ 0 → χ v = b :=
  monochromatic_of_le subgroup_le χ

end Moment

end TopologyByExample.ConnectedCuts.Boolean
