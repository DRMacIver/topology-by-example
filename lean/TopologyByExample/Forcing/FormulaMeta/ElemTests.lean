/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Regression tests for `ElemTactic` (`elem_*`)

Exercises every tactic in `FormulaMeta/ElemTactic.lean` against
`Forcing.Boolean.Elementary.ElemModel` and bare
`IsElemSubmodel (heredCardLtIn M θ) N` patterns.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FormulaMeta.ElemTests

open TransitiveModel Elementary

/-! ### `elem_sep_mem`, `elem_witness`, and `elem_unique_mem` on `ElemModel` -/

/-- `elem_sep_mem` closes separation by a bounded compatibility predicate on `ElemModel`. -/
theorem test_elem_sep_mem_model {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ K : ZFSet.{u}} (hK : ElemModel V θ K)
    (P : ForcingPoset V) (hPK : P.P ∈ K) (hLK : P.le ∈ K)
    {r₀ : ZFSet.{u}} (hr₀ : r₀ ∈ K) :
    ZFSet.sep (fun r ↦
      ¬ ∃ w ∈ P.P, ZFSet.pair w r ∈ P.le ∧ ZFSet.pair w r₀ ∈ P.le) P.P ∈ K := by
  elem_sep_mem

/-- `elem_witness` reflects a bounded existential witness into `ElemModel`. -/
theorem test_elem_witness_model {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ K : ZFSet.{u}} (hK : ElemModel V θ K)
    (P : ForcingPoset V) (hPK : P.P ∈ K) (hLK : P.le ∈ K)
    {r₀ : ZFSet.{u}} (hr₀ : r₀ ∈ K)
    (hw : ∃ r ∈ HThetaSpace V θ, r ∈ P.P ∧ ZFSet.pair r r₀ ∈ P.le) :
    ∃ r ∈ K, r ∈ P.P ∧ ZFSet.pair r r₀ ∈ P.le := by
  elem_witness using hw

/-- `elem_unique_mem` reflects a uniquely defined element into `ElemModel`. -/
theorem test_elem_unique_mem_model {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ K f x y : ZFSet.{u}} (hK : ElemModel V θ K)
    (hf : f ∈ K) (hx : x ∈ K) (hyH : y ∈ HThetaSpace V θ)
    (huniq : ∀ z ∈ HThetaSpace V θ, z = apply f x ↔ z = y) :
    y ∈ K := by
  elem_unique_mem [pure_apply 1 2 0] using huniq
  exact hyH

/-! ### `elem_sep_mem` & `elem_witness` on bare `IsElemSubmodel` -/

/-- `elem_sep_mem` works directly with bare `IsElemSubmodel (heredCardLtIn M θ) N`. -/
theorem test_elem_sep_mem_bare {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (P : ForcingPoset M) (hPN : P.P ∈ N) (hLN : P.le ∈ N)
    {r₀ : ZFSet.{u}} (hr₀ : r₀ ∈ N) :
    ZFSet.sep (fun r ↦
      (¬ ∃ w ∈ P.P, ZFSet.pair w r ∈ P.le ∧ ZFSet.pair w r₀ ∈ P.le) ∨
      ZFSet.pair r r₀ ∈ P.le) P.P ∈ N := by
  elem_sep_mem

/-- `elem_witness` works directly with bare `IsElemSubmodel (heredCardLtIn M θ) N`. -/
theorem test_elem_witness_bare {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (P : ForcingPoset M) (hPN : P.P ∈ N) (hLN : P.le ∈ N)
    {r₀ : ZFSet.{u}} (hr₀ : r₀ ∈ N)
    (hw : ∃ r ∈ heredCardLtIn M θ, r ∈ P.P ∧ ZFSet.pair r r₀ ∈ P.le) :
    ∃ r ∈ N, r ∈ P.P ∧ ZFSet.pair r r₀ ∈ P.le := by
  elem_witness using hw

end TopologyByExample.Forcing.FormulaMeta.ElemTests
