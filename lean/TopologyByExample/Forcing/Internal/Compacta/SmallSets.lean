/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Small
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Sets of size at most the continuum inside a model

Internal countable powers and unions indexed by at most the continuum preserve
this size bound. In particular it is preserved by taking a union along the
first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B C r : ZFSet.{u}}

theorem small_alephOne (M : Set ZFSet.{u}) [TransitiveModel M] : Small M (aleph1In M) :=
  hasInjectionIn_cardSuccIn_powersetIn omega_mem

theorem Small.sUnion (h : Small M A) (ha : A ∈ M) (hs : ∀ B ∈ A, Small M B) :
    Small M (ZFSet.sUnion A) := by
  have hR := powersetIn_mem (M := M) omega_mem
  have hr : Small M (powersetIn M ZFSet.omega) := hasInjectionIn_refl hR
  exact (h.prod hr ha hR).of_injection (sUnion_mem ha) (prod_mem ha hR)
    (hasInjectionIn_sUnion_prod ha hR hs)

theorem Small.sUnion_ran (h : Small M A) (ha : A ∈ M) (hr : r ∈ M)
    (hf : ZFSet.IsFunc A B r) (hs : ∀ i ∈ A, Small M (apply r i)) :
    Small M (ZFSet.sUnion (ran r)) := by
  have hm := ran_mem hr
  refine (h.of_injection hm ha (hasInjectionIn_ran_of_func ha hr hf)).sUnion hm ?_
  intro C hc
  rw [mem_ran_iff (isFunction_of_isFunc hf), dom_eq_of_isFunc hf] at hc
  obtain ⟨i, hi, rfl⟩ := hc
  exact hs i hi

end TopologyByExample.Forcing.Internal
