/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.UnitInterval
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Size of the closure under segments and limits

Formal terms for two operations, drawing a segment and taking an
ultrafilter limit, are well-founded trees. Reading their labels at finite
addresses bounds the number of terms without a recursion through cardinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal unitInterval

namespace TopologyByExample.SignLimits

/-- Expressions formed from given labels by interpolation and indexed limits. -/
inductive Term (ι X : Type) where
  /-- The initial label at a point. -/
  | point (x : X)
  /-- A point on a segment between existing labels. -/
  | segment (t : I) (a b : Term ι X)
  /-- The limit of a family of labels. -/
  | limit (f : ι → Term ι X)

variable {ι X : Type}

private def code : Term ι X → List (Bool ⊕ ι) → Option (X ⊕ I)
  | .point x, _ => some (.inl x)
  | .segment t _ _, [] => some (.inr t)
  | .segment _ a _, .inl false :: l => code a l
  | .segment _ _ b, .inl true :: l => code b l
  | .segment _ _ _, .inr _ :: _ => none
  | .limit _, [] => none
  | .limit _, .inl _ :: _ => none
  | .limit f, .inr i :: l => code (f i) l

private theorem code_injective : Function.Injective (code (ι := ι) (X := X)) := by
  intro t u h
  induction t generalizing u with
  | point x =>
    have he := congrFun h []
    cases u with
    | point y => exact congrArg Term.point (by simpa [code] using he)
    | segment | limit => simp [code] at he
  | segment t a b ha hb =>
    have he := congrFun h []
    cases u with
    | point | limit => simp [code] at he
    | segment t' a' b' =>
      have ht : t = t' := by simpa [code] using he
      have h₁ : a = a' := ha (by
        funext l
        simpa [code] using congrFun h (.inl false :: l))
      have h₂ : b = b' := hb (by
        funext l
        simpa [code] using congrFun h (.inl true :: l))
      rw [ht, h₁, h₂]
  | limit f hf =>
    have he := congrFun h []
    cases u with
    | point | segment => simp [code] at he
    | limit g =>
      refine congrArg Term.limit (funext fun i ↦ hf i ?_)
      funext l
      simpa [code] using congrFun h (.inr i :: l)

/-- The cardinal bound on the interval, used also for the root coordinate. -/
theorem interval_size : #I ≤ 2 ^ ℵ₁ := by
  rw [mk_unitInterval, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero aleph0_lt_aleph_one.le

/-- Allowing up to aleph one inputs preserves the bound of two to aleph one. -/
theorem function_size (hι : #ι ≤ ℵ₁) (hX : #X ≤ 2 ^ ℵ₁) :
    #(ι → X) ≤ 2 ^ ℵ₁ := by
  rw [← power_def]
  refine (power_le_power_right hX).trans ?_
  rw [← power_mul]
  apply power_le_power_left two_ne_zero
  exact (mul_le_mul_right hι _).trans_eq (Cardinal.mul_eq_self aleph0_lt_aleph_one.le)

/-- There are at most two to aleph one well-founded expressions on a set of that size. -/
theorem term_size (hι : #ι ≤ ℵ₁) (hX : #X ≤ 2 ^ ℵ₁) :
    #(Term ι X) ≤ 2 ^ ℵ₁ := by
  have h₁ : ℵ₀ ≤ (ℵ₁ : Cardinal) := aleph0_lt_aleph_one.le
  have h₂ : ℵ₀ ≤ (2 : Cardinal) ^ ℵ₁ := h₁.trans (cantor _).le
  refine (mk_le_of_injective code_injective).trans (function_size ?_ ?_)
  · rw [mk_list_eq_max, mk_sum, lift_id, lift_id, mk_bool]
    exact max_le h₁ ((add_le_add ((natCast_le_aleph0 (n := 2)).trans h₁) hι).trans_eq
      (Cardinal.add_eq_self h₁))
  · rw [mk_option, mk_sum, lift_id, lift_id]
    have hs := (add_le_add hX interval_size).trans_eq (Cardinal.add_eq_self h₂)
    exact (add_le_add hs (one_le_aleph0.trans h₂)).trans_eq (Cardinal.add_eq_self h₂)

end TopologyByExample.SignLimits
