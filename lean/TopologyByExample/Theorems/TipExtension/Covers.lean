/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TipExtension.Basic
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.Refinements

/-!
# The exact para-Lindelöf threshold for ultrafilter extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting and extending an argument supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TipExtension

noncomputable section

variable {I : Type*} {U : I → Ultrafilter ℕ}

local notation "X" => Space U
local notation "a" => @Space.node I U
local notation "b" => @Space.tip I U


/-- The set of tips is closed and discrete, without any separation hypothesis. -/
theorem tips : IsClosed (range b) ∧ IsDiscrete (range b) := by
  have h : ∀ T ⊆ range b, IsClosed T := fun T ht ↦
    image_preimage_eq_of_subset ht ▸ tips_closed (b ⁻¹' T)
  exact ⟨h _ Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun V hv ↦ ⟨V, h _ hv, inter_eq_left.mpr hv⟩⟩

/-- The underlying set is the disjoint union of the nodes and the tips. -/
def equiv (U : I → Ultrafilter ℕ) : Space U ≃ ℕ ⊕ I where
  toFun
    | .node n => .inl n
    | .tip i => .inr i
  invFun := Sum.elim Space.node Space.tip
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

theorem para_iff : ParaLindelofSpace X ↔ Countable I := by
  constructor
  · intro h
    have : MetaLindelofSpace X := meta_of_para
    have : LindelofSpace X := lindelof_of_separable_metaLindelof
    have hi : Function.Injective b := fun _ _ e ↦ Space.tip.inj e
    have := ((tips (U := U)).1.isLindelof.countable_of_isDiscrete tips.2).to_subtype
    exact (rangeFactorization_injective.mpr hi).countable
  · intro h
    have : Countable X := (equiv U).injective.countable
    exact para_of_lindelof

theorem not_para [Uncountable I] : ¬ParaLindelofSpace X :=
  fun h ↦ not_countable_iff.mpr ‹Uncountable I› (para_iff.mp h)

end

end TopologyByExample.TipExtension
