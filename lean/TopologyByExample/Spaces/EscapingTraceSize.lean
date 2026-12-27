/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceEmbedding
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# The number of extra points

Almost disjointness assigns distinct sets of integers to distinct
added limit points. Their number is therefore at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Filter Space Cardinal

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem support_injective :
    Function.Injective (fun i : Subtype M.Escapes ↦ M.support i.val) := by
  intro a b h
  change M.support a.val = M.support b.val at h
  apply Subtype.ext
  by_contra hn
  obtain ⟨k, hk⟩ := eventually_atTop.mp (M.almost _ _ hn)
  obtain ⟨n, hne, hu⟩ := a.property.1.exists_gt k
  exact hk n hu.le hne (h ▸ hne)

theorem size_bound : #M.Space ≤ #X + 𝔠 := by
  let f : M.Space → X ⊕ (ℕ ⊕ Set ℕ)
    | old x => .inl x
    | added n => .inr (.inl n)
    | limit a => .inr (.inr (M.support a.val))
  have hi : Function.Injective f := by
    rintro (x | n | a) (y | m | b) h <;> simp only [f, Sum.inl.injEq, Sum.inr.injEq,
      reduceCtorEq] at h
    · exact congrArg old h
    · exact congrArg added h
    exact congrArg limit (M.support_injective h)
  refine (mk_le_of_injective hi).trans_eq ?_
  simp only [mk_sum, mk_nat, mk_set_nat, lift_id,
    add_eq_right aleph0_le_continuum aleph0_le_continuum]

theorem size_continuum (h : #X = 𝔠) : #M.Space = 𝔠 := by
  refine le_antisymm (M.size_bound.trans_eq ?_) (h.symm.trans_le (mk_le_of_injective
    M.old_injective))
  rw [h, add_eq_left aleph0_le_continuum le_rfl]

end TopologyByExample.EscapingTraces.Data
