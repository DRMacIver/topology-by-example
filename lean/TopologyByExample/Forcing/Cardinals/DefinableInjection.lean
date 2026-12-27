/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Injections given by a definable relation

Suppose that a definable relation over a transitive model relates each member of `X` to some member
of `Y`, and no member of `Y` to two members of `X`. Then `X` injects into `Y` in the model. In
particular `X` is countable in the model if `Y` is, and the domain and the range of a relation
inject into the relation.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R X Y : ZFSet.{u}}

/-- A definable total relation into `Y` which relates no member of `Y` to two members of `X` gives
an injection. -/
theorem hasInjectionIn_of_selector {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ V) (hy : Y ∈ V) (hp : Definable2 V P) (h : ∀ x ∈ X, ∃ y ∈ Y, P x y)
    (hi : ∀ x ∈ X, ∀ x' ∈ X, ∀ y ∈ Y, P x y → P x' y → x = x') : HasInjectionIn V X Y := by
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hx hy hp h
  exact ⟨_, hf, isInjection_of_apply_inj hff fun x hx x' hx' e ↦
    hi x hx x' hx' _ (apply_mem_codomain hff hx) (he x hx) (e ▸ he x' hx')⟩

/-- A definable total relation into a countable set which relates none of its members to two members
of `P` shows that `P` is countable. -/
theorem SouslinPair.countable_of_relation {P Q : ZFSet.{u}} (hP : P ∈ V) (hQ : Q ∈ V)
    (hc : IsCountableIn V Q) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (ht : ∀ p ∈ P, ∃ q ∈ Q, R p q) (hi : ∀ p ∈ P, ∀ p' ∈ P, ∀ q ∈ Q, R p q → R p' q → p = p') :
    IsCountableIn V P :=
  isCountableIn_of_hasInjectionIn hP hQ (hasInjectionIn_of_selector hP hQ hR ht hi) hc

/-- The domain of a relation injects into it. -/
theorem hasInjectionIn_domain (hr : R ∈ V) : HasInjectionIn V (dom R) R := by
  have hm := ran_mem hr
  refine hasInjectionIn_of_selector (P := fun x z ↦ ∃ y ∈ ran R, z = ZFSet.pair x y)
    (dom_mem hr) hr (by zfdef) ?_ ?_
  · intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact ⟨_, hy, _, mem_ran.mpr ⟨_, hy⟩, rfl⟩
  rintro x - x' - z - ⟨_, _, rfl⟩ ⟨_, _, h⟩
  exact (ZFSet.pair_inj.mp h).1

/-- The range of a relation injects into it. -/
theorem hasInjectionIn_range (hr : R ∈ V) : HasInjectionIn V (ran R) R := by
  have hm := dom_mem hr
  refine hasInjectionIn_of_selector (P := fun y z ↦ ∃ x ∈ dom R, z = ZFSet.pair x y)
    (ran_mem hr) hr (by zfdef) ?_ ?_
  · intro y hy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨_, hx, _, mem_dom.mpr ⟨_, hx⟩, rfl⟩
  rintro y - y' - z - ⟨_, _, rfl⟩ ⟨_, _, h⟩
  exact (ZFSet.pair_inj.mp h).2

end TopologyByExample.Forcing
