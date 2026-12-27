/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Indexing witnesses with constraints at each index

Inject a family of requests into a set of indices. At each index
select an allowed answer meeting the assigned request if possible.
The resulting family covers every request that has an allowed
answer at every index. A useful special case has no constraints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B I : ZFSet.{u}}
  {Q R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Cover all requests that can be answered subject to any one index constraint. -/
theorem HasInjectionIn.selectFor (h : HasInjectionIn V A I) (ha : A ∈ V) (hi : I ∈ V)
    (hb : B ∈ V) (hq : Definable2 V Q) (hr : Definable2 V R)
    (hne : ∀ i ∈ I, ∃ b ∈ B, Q i b) :
    ∃ f ∈ V, ZFSet.IsFunc I B f ∧ (∀ i ∈ I, Q i (apply f i)) ∧
      ∀ a ∈ A, (∀ i ∈ I, ∃ b ∈ B, Q i b ∧ R a b) → ∃ i ∈ I, R a (apply f i) := by
  obtain ⟨e, he, hf, hinj⟩ := h
  let P i b := Q i b ∧ ∀ a ∈ A, ZFSet.pair a i ∈ e → (∃ x ∈ B, Q i x ∧ R a x) → R a b
  have hd : Definable2 V P := by unfold P; zfdef [hq, hr]
  have hw (i) (hi : i ∈ I) : ∃ b ∈ B, P i b := by
    by_cases h : ∃ a ∈ A, ZFSet.pair a i ∈ e ∧ ∃ b ∈ B, Q i b ∧ R a b
    · obtain ⟨a, ha, hai, b, hb, hq, hr⟩ := h
      refine ⟨b, hb, hq, fun x hx hxi _ ↦ ?_⟩
      rwa [hinj x hx a ha i hi hxi hai]
    obtain ⟨b, hb, hq⟩ := hne i hi
    exact ⟨b, hb, hq, fun a ha hai hh ↦ (h ⟨a, ha, hai, hh⟩).elim⟩
  obtain ⟨f, hf', hg, hp⟩ := exists_selector_of_definable hi hb hd hw
  refine ⟨f, hf', hg, fun i hi ↦ (hp i hi).1, fun a ha h ↦ ?_⟩
  have hi := apply_mem_codomain hf ha
  have hai := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)
  exact ⟨_, hi, (hp _ hi).2 a ha hai (h _ hi)⟩

/-- Choose a family indexed by any sufficient bound on the number of requests. -/
theorem HasInjectionIn.select (h : HasInjectionIn V A I) (ha : A ∈ V) (hi : I ∈ V)
    (hb : B ∈ V) (hne : ∃ b, b ∈ B) (hr : Definable2 V R) :
    ∃ f ∈ V, ZFSet.IsFunc I B f ∧ ∀ a ∈ A, (∃ b ∈ B, R a b) → ∃ i ∈ I, R a (apply f i) := by
  obtain ⟨b, hb'⟩ := hne
  obtain ⟨f, hf, he, _, hh⟩ := h.selectFor ha hi hb (Q := fun _ _ ↦ True) (by zfdef) hr
    (fun _ _ ↦ ⟨b, hb', trivial⟩)
  exact ⟨f, hf, he, fun a ha ⟨_, hb, h⟩ ↦ hh a ha fun _ _ ↦ ⟨_, hb, trivial, h⟩⟩

end TopologyByExample.Forcing
