/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5208: not T₀, normal, not completely normal, connected, separable, not Lindelöf, WLC

We prove the row using `(LeftRay × Prop) × IndiscreteBool`. The left ray topology on `ω₁` is
normal, connected, separable, not Lindelöf, and weakly locally compact, and has `⊥ ⤳ Order.succ ⊥`
with `⊥ ∉ closure {Order.succ ⊥}`; multiplying by the Sierpiński space `Prop` destroys complete
normality while preserving normality and the other properties, and multiplying by `IndiscreteBool`
destroys T₀ while preserving the remaining properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5208

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5208 holds: `(LeftRay × Prop) × IndiscreteBool` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x075NotT0AndNormalAndNotCompletelyNormalAndConnecteH68DC72 := by
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : NormalSpace (LeftRay × Prop) := normalSpace_prod_prop
  have : NormalSpace ((LeftRay × Prop) × IndiscreteBool) :=
    normalSpace_prod_iff_of_indiscreteTopology.2 inferInstance
  have hnotCN : ¬CompletelyNormalSpace (LeftRay × Prop) := by
    obtain ⟨x, hx⟩ := exists_ne (⊥ : LeftRay)
    have hlt : (⊥ : LeftRay) < x := bot_lt_iff_ne_bot.2 hx
    have hmem : x ∈ closure ({(⊥ : LeftRay)} : Set LeftRay) := by
      rw [LeftRay.closure_singleton]
      exact Set.mem_Ici.2 bot_le
    have hdisj : Disjoint (closure ({x} : Set LeftRay)) {(⊥ : LeftRay)} := by
      rw [LeftRay.closure_singleton]
      exact Set.disjoint_singleton_right.2 (not_le.2 hlt)
    exact not_completelyNormalSpace_prod_prop_of_mem_closure_disjoint hmem hdisj
  refine ⟨(LeftRay × Prop) × IndiscreteBool, inferInstance,
    fun h ↦ hnotCN (completelyNormalSpace_prod_iff_of_indiscreteTopology.1 h),
    inferInstance,
    fun h ↦ by
      have : LindelofSpace (LeftRay × Prop) := lindelofSpace_prod_iff_of_indiscreteTopology.1 h
      exact LeftRay.not_lindelofSpace (lindelofSpace_of_prod_left (Y := Prop)),
    inferInstance,
    inferInstance,
    not_t0Space_prod_indiscreteBool,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5208
