/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Supports
import Mathlib.Algebra.BigOperators.Fin

/-!
# Product formula and heights with a finite set of places

The logarithmic product formula is exact for S-units. For a nonzero number integral
outside S it gives a lower bound, since the omitted logarithms are nonpositive.
All omitted contributions to the height of such a number vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set NumberField Polynomial

namespace TopologyByExample.UnitEquation

open Real

variable {K : Type*} [Field K] [NumberField K]

private theorem index_multiset {α : Type*} (a : Multiset α) :
    ∃ N : ℕ, ∃ w : Fin N → α, ∀ f : α → ℝ, (∑ i, f (w i)) = (a.map f).sum := by
  induction a using Multiset.induction_on with
  | empty => exact ⟨0, Fin.elim0, by simp⟩
  | cons x a ih =>
    obtain ⟨n, w, hw⟩ := ih
    refine ⟨n + 1, Fin.cons x w, fun f ↦ ?_⟩
    simp only [Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ, hw, Multiset.map_cons,
      Multiset.sum_cons]

/-- Index all archimedean places with multiplicities and each selected finite place once. -/
theorem index_places (S : Finset (FinitePlace K)) :
    ∃ N : ℕ, ∃ w : Fin N → AbsoluteValue K ℝ, ∀ f : AbsoluteValue K ℝ → ℝ,
      (∑ i, f (w i)) = ((multisetInfinitePlace K).map f).sum + ∑ v ∈ S, f v.val := by
  obtain ⟨N, w, hw⟩ :=
    index_multiset (multisetInfinitePlace K + S.val.map fun v ↦ v.val)
  refine ⟨N, w, fun f ↦ ?_⟩
  rw [hw, Multiset.map_add, Multiset.sum_add, Multiset.map_map]
  rfl

variable {S : Finset (FinitePlace K)} {x : K}

/-- Logarithmic product formula with finite support. -/
theorem sum_log_eq_zero (hx : x ≠ 0) (h : ∀ v : FinitePlace K, v ∉ S → v x = 1) :
    ((multisetInfinitePlace K).map fun v ↦ log (v x)).sum + ∑ v ∈ S, log (v x) = 0 := by
  have hp : ((multisetInfinitePlace K).map (· x)).prod * ∏ᶠ v : FinitePlace K, v x = 1 :=
    Height.AdmissibleAbsValues.product_formula hx
  have hs : Function.mulSupport (fun v : FinitePlace K ↦ v x) ⊆ S :=
    fun v hv ↦ Classical.byContradiction fun hn ↦ hv (h v hn)
  rw [finprod_eq_prod_of_mulSupport_subset _ hs] at hp
  have hn := ne_zero_of_eq_one hp
  have ha : ∀ a ∈ (multisetInfinitePlace K).map (· x), a ≠ 0 := by
    intro a ha hz
    exact left_ne_zero_of_mul hn (Multiset.prod_eq_zero_iff.mpr (hz ▸ ha))
  have he := congrArg log hp
  rw [log_mul (left_ne_zero_of_mul hn) (right_ne_zero_of_mul hn), log_multiset_prod ha,
    Multiset.map_map, log_prod (fun _ _ ↦ (FinitePlace.pos_iff.mpr hx).ne'), log_one] at he
  exact he

/-- Lower product bound for a nonzero number integral at the omitted places. -/
theorem sum_log_nonneg (hx : x ≠ 0) (h : ∀ v : FinitePlace K, v ∉ S → v x ≤ 1) :
    0 ≤ ((multisetInfinitePlace K).map fun v ↦ log (v x)).sum + ∑ v ∈ S, log (v x) := by
  classical
  have hf := FinitePlace.hasFiniteMulSupport hx
  let T := S ∪ hf.toFinset
  have ht : ∀ v : FinitePlace K, v ∉ T → v x = 1 := by
    intro v hv
    exact Classical.byContradiction fun hn ↦ hv (Finset.mem_union_right _ (hf.mem_toFinset.mpr hn))
  rw [← sum_log_eq_zero hx ht]
  refine add_le_add_right (Finset.sum_le_sum_of_subset_of_nonpos
    (show S ⊆ T from Finset.subset_union_left) ?_) _
  exact fun v _ hv ↦ log_nonpos (v.val.nonneg _) (h v hv)

/-- The contribution of all other finite places to the logarithmic height vanishes. -/
theorem logHeight_eq_sum (h : ∀ v : FinitePlace K, v ∉ S → v x ≤ 1) :
    Height.logHeight₁ x = ((multisetInfinitePlace K).map fun v ↦ log (max 1 (v x))).sum +
      ∑ v ∈ S, log (max 1 (v x)) := by
  have he : Height.logHeight₁ x =
      ((multisetInfinitePlace K).map fun v ↦ log⁺ (v x)).sum +
      ∑ᶠ v : FinitePlace K, log⁺ (v x) :=
    Height.logHeight₁_eq x
  have hs : Function.support (fun v : FinitePlace K ↦ log⁺ (v x)) ⊆ S := by
    intro v hv
    by_contra hn
    apply hv
    change log⁺ (v x) = 0
    rw [posLog_eq_log_max_one (apply_nonneg v x), max_eq_left (h v hn), log_one]
  rw [he, finsum_eq_sum_of_support_subset _ hs]
  simp only [posLog_eq_log_max_one (apply_nonneg _ _)]

end TopologyByExample.UnitEquation
