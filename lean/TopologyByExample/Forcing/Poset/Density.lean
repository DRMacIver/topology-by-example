/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Poset.Basic
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Density bounds inside a transitive model

A set of indices suffices to bound density if each index offers some conditions
and every condition is refined by all the choices at some index. When the
relation is definable the choices can be made together in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M) {κ μ : ZFSet.{u}}

/-- The model contains both a dense subset of `P` and an injection of it into `κ`.
The bound `κ` need not be a cardinal of this model. -/
def HasDenseSubset (κ : ZFSet.{u}) : Prop :=
  ∃ D ∈ M, D ⊆ P.P ∧ P.IsDense D ∧ HasInjectionIn M D κ

/-- A lower bound of the whole poset gives a one-element dense presentation. -/
theorem hasDenseSubset_of_le_all {x i : ZFSet.{u}} (hκ : κ ∈ M) (hi : i ∈ κ) (hx : x ∈ P.P)
    (h : ∀ p ∈ P.P, P.Le x p) : P.HasDenseSubset κ :=
  have hm := trans P.P_mem hx
  ⟨{x}, singleton_mem hm, fun _ hy ↦ (ZFSet.mem_singleton.mp hy).symm ▸ hx,
    fun p hp ↦ ⟨x, ZFSet.mem_singleton.mpr rfl, h p hp⟩, hasInjectionIn_singleton hm hκ hi⟩

/-- Choose one condition per index in the model. The last hypothesis ensures that
every such choice has dense range. -/
theorem hasDenseSubset_of_selector {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hμ : μ ∈ M) (hκ : κ ∈ M) (hi : HasInjectionIn M μ κ) (hR : Definable2 M R)
    (ht : ∀ i ∈ μ, ∃ q ∈ P.P, R i q)
    (hd : ∀ p ∈ P.P, ∃ i ∈ μ, ∀ q ∈ P.P, R i q → P.Le q p) :
    P.HasDenseSubset κ := by
  obtain ⟨f, hf, hfn, hs⟩ := exists_selector_of_definable hμ P.P_mem hR ht
  refine ⟨ran f, ran_mem hf, ran_subset_of_isFunc hfn, ?_,
    hasInjectionIn_trans (ran_mem hf) hμ hκ (hasInjectionIn_ran_of_func hμ hf hfn) hi⟩
  intro p hp
  obtain ⟨i, hi', h⟩ := hd p hp
  exact ⟨_, apply_mem_ran_of_isFunc hfn hi', h _ (apply_mem_codomain hfn hi') (hs i hi')⟩

end TopologyByExample.Forcing.ForcingPoset
