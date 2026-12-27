/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.Poset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cardinal bounds on the projections of a relation

Each projection injects into the original relation by choosing one
witnessing pair for each entry. Neither projection needs the relation
to be a function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R X : ZFSet.{u}}

/-- An internal choice from disjoint nonempty fibres is injective. -/
theorem hasInjectionIn_of_selector {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ V) (hr : R ∈ V) (hp : Definable2 V P)
    (h : ∀ x ∈ X, ∃ y ∈ R, P x y) (hi : ∀ x x' y, P x y → P x' y → x = x') :
    HasInjectionIn V X R := by
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hx hr hp h
  exact ⟨_, hf, isInjection_of_apply_inj hff
    (fun x hx x' hx' e ↦ hi x x' _ (he x hx) (e ▸ he x' hx'))⟩

/-- The first projection of a relation injects into it. -/
theorem hasInjectionIn_domain (hr : R ∈ V) : HasInjectionIn V (dom R) R := by
  have hm := ran_mem hr
  refine hasInjectionIn_of_selector (P := fun x z ↦ ∃ y ∈ ran R, z = ZFSet.pair x y)
    (dom_mem hr) hr (by zfdef) ?_ ?_
  · intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact ⟨_, hy, _, mem_ran.mpr ⟨_, hy⟩, rfl⟩
  rintro x x' z ⟨_, _, rfl⟩ ⟨_, _, h⟩
  exact (ZFSet.pair_inj.mp h).1

/-- The second projection also injects into the relation. -/
theorem hasInjectionIn_range (hr : R ∈ V) : HasInjectionIn V (ran R) R := by
  have hm := dom_mem hr
  refine hasInjectionIn_of_selector (P := fun y z ↦ ∃ x ∈ dom R, z = ZFSet.pair x y)
    (ran_mem hr) hr (by zfdef) ?_ ?_
  · intro y hy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨_, hx, _, mem_dom.mpr ⟨_, hx⟩, rfl⟩
  rintro y y' z ⟨_, _, rfl⟩ ⟨_, _, h⟩
  exact (ZFSet.pair_inj.mp h).2

theorem SmallIn.domain (h : SmallIn V R) (hr : R ∈ V) : SmallIn V (dom R) :=
  hasInjectionIn_trans (dom_mem hr) hr aleph1In_mem (hasInjectionIn_domain hr) h

theorem SmallIn.range (h : SmallIn V R) (hr : R ∈ V) : SmallIn V (ran R) :=
  hasInjectionIn_trans (ran_mem hr) hr aleph1In_mem (hasInjectionIn_range hr) h

end TopologyByExample.Forcing
