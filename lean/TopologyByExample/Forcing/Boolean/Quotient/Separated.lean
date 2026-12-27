/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Counting labels by incompatible witnesses

An internal family of labels is countable if each label has a witness in
a ccc forcing and compatible witnesses must have the same label. Select
one witness per label in the ground. The range of the selector is an
antichain and the selector is injective.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M}

theorem HasCCC.countable_of_separated (h : HasCCC M Q) {X : ZFSet.{u}}
    (hX : X ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (ht : ∀ x ∈ X, ∃ p ∈ Q.P, R x p)
    (hs : ∀ x ∈ X, ∀ y ∈ X, ∀ p ∈ Q.P, ∀ q ∈ Q.P, R x p → R y q → Q.Compat p q → x = y) :
    IsCountableIn M X := by
  obtain ⟨f, hf, hfn, hv⟩ := exists_selector_of_definable hX Q.P_mem hR ht
  have he {x y : ZFSet.{u}} (hx : x ∈ X) (hy : y ∈ X)
      (hc : Q.Compat (apply f x) (apply f y)) : x = y :=
    hs x hx y hy _ (apply_mem_codomain hfn hx) _ (apply_mem_codomain hfn hy) (hv x hx) (hv y hy) hc
  have hr : Q.IsAntichain (ran f) := by
    constructor
    · intro q hq
      obtain ⟨x, hx⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (hfn.1 hx)).2
    · intro p hp q hq hne hc
      obtain ⟨x, hx⟩ := mem_ran.mp hp
      obtain ⟨y, hy⟩ := mem_ran.mp hq
      have hm := (ZFSet.pair_mem_prod.mp (hfn.1 hx)).1
      have hn := (ZFSet.pair_mem_prod.mp (hfn.1 hy)).1
      have hfunc := isFunction_of_isFunc hfn
      rw [← apply_eq_of_mem hfunc hx, ← apply_eq_of_mem hfunc hy] at hc
      obtain rfl := he hm hn hc
      exact hne (hfunc.2 _ _ _ hx hy)
  have hf' := (isFunction_of_isFunc hfn).isFunc_dom_ran
  rw [dom_eq_of_isFunc hfn] at hf'
  refine isCountableIn_of_hasInjectionIn hX (ran_mem hf)
    ⟨f, hf, isInjection_of_apply_inj hf' ?_⟩ (h _ (ran_mem hf) hr)
  intro x hx y hy heq
  apply he hx hy
  rw [heq]
  exact .refl (apply_mem_codomain hfn hy)

end TopologyByExample.Forcing
