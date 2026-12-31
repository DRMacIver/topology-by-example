/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Finite partial functions are absolute between transitive models

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Finite partial functions are precisely the finite, functional graphs in the product. -/
theorem mem_finPartialFunsIn_iff {V : Set ZFSet.{u}} [TransitiveModel V] {A B p : ZFSet.{u}}
    (ha : A ∈ V) (hb : B ∈ V) :
    p ∈ finPartialFunsIn V A B ↔ p ∈ finSubsetsIn V (ZFSet.prod A B) ∧ IsFunction p := by
  rw [mem_finPartialFunsIn ha hb, mem_finSubsetsIn (prod_mem ha hb)]
  exact ⟨fun ⟨hp, hs, hf, hd⟩ ↦ ⟨⟨hp, hs, isFiniteIn_of_isFunction_dom_finite hp hf hd⟩, hf⟩,
    fun ⟨⟨hp, hs, h⟩, hf⟩ ↦ ⟨hp, hs, hf, isFiniteIn_of_finite (dom_mem hp) (finite_dom h.finite)⟩⟩

/-- Finite partial functions between old sets are absolute. -/
theorem finPartialFunsIn_eq_of_subset {V W : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] (hs : V ⊆ W) {A B : ZFSet.{u}} (ha : A ∈ V) (hb : B ∈ V) :
    finPartialFunsIn W A B = finPartialFunsIn V A B := by
  ext p
  rw [mem_finPartialFunsIn_iff ha hb, mem_finPartialFunsIn_iff (hs ha) (hs hb),
    finSubsetsIn_eq_of_subset hs (prod_mem ha hb)]

end TopologyByExample.Forcing
