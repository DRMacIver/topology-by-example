/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Choose
import TopologyByExample.Forcing.FormulaMeta.ElemTactic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Tables on a product

Turn a family of rows into a single table indexed by ordered pairs.
The rows can have different ranges. All that matters is their evaluation
on the prescribed indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V] {D I T : ZFSet.{u}}

/-- Flatten a table of tables in a transitive model. -/
theorem exists_uncurry_apply (hd : D ∈ V) (hi : I ∈ V) (ht : T ∈ V) :
    ∃ X ∈ V, ∀ d ∈ D, ∀ i ∈ I, apply X (ZFSet.pair d i) = apply (apply T d) i := by
  let R (e y : ZFSet.{u}) :=
    ∃ d ∈ D, ∃ i ∈ I, e = ZFSet.pair d i ∧ y = apply (apply T d) i
  have hr : Definable2 V R := by
    have ha : Definable3 V fun y f i ↦ y = apply f i :=
      DefinablePred.eq' (.var 0) (FormulaMeta.defTerm_apply (.var 1) (.var 2))
    have hm : ∀ f ∈ V, ∀ i ∈ V, apply f i ∈ V := fun _ h _ hi ↦ apply_mem h hi
    unfold R
    zfdef [ha, hm]
  obtain ⟨X, hx, _, _, _, he⟩ := exists_selector_in_model (prod_mem hd hi) hr fun _ hx ↦ by
    obtain ⟨d, h, i, k, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ⟨_, apply_mem (apply_mem ht (trans hd h)) (trans hi k), d, h, i, k, rfl, rfl⟩
  refine ⟨X, hx, fun d h i k ↦ ?_⟩
  obtain ⟨_, _, _, _, hp, e⟩ := he _ (ZFSet.pair_mem_prod.mpr ⟨h, k⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact e

end TopologyByExample.Forcing
