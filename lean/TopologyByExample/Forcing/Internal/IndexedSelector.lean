/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.Forcing.Layer006
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Indexing witnesses to a definable relation

If the set of requests injects into an index set, we can choose an
internal indexed family containing a witness for every satisfiable
request. The unused indices and unsatisfiable requests take arbitrary
values in the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B I : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Choose a family indexed by any sufficient bound on the number of requests. -/
theorem HasInjectionIn.select (h : HasInjectionIn V A I) (ha : A ∈ V) (hi : I ∈ V)
    (hb : B ∈ V) (hne : ∃ b, b ∈ B) (hr : Definable2 V R) :
    ∃ f ∈ V, ZFSet.IsFunc I B f ∧ ∀ a ∈ A, (∃ b ∈ B, R a b) → ∃ i ∈ I, R a (apply f i) := by
  obtain ⟨e, he, hf, hinj⟩ := h
  let P i b := ∀ a ∈ A, ZFSet.pair a i ∈ e → (∃ x ∈ B, R a x) → R a b
  have hd : Definable2 V P := by unfold P; zfdef [hr]
  have hw (i) (hi : i ∈ I) : ∃ b ∈ B, P i b := by
    by_cases h : ∃ a ∈ A, ZFSet.pair a i ∈ e ∧ ∃ b ∈ B, R a b
    · obtain ⟨a, ha, hai, b, hb, hr⟩ := h
      refine ⟨b, hb, fun x hx hxi _ ↦ ?_⟩
      rwa [hinj x hx a ha i hi hxi hai]
    obtain ⟨b, hb⟩ := hne
    exact ⟨b, hb, fun a ha hai hh ↦ (h ⟨a, ha, hai, hh⟩).elim⟩
  obtain ⟨f, hf', hg, hp⟩ := exists_selector_of_definable hi hb hd hw
  refine ⟨f, hf', hg, fun a ha h ↦ ?_⟩
  have hi := apply_mem_codomain hf ha
  have hai := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)
  exact ⟨_, hi, hp _ hi a ha hai h⟩

end TopologyByExample.Forcing
