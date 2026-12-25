/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Regression tests for `ElemTactic` (`zfdef_auto`, `elem_*`)

Exercises every tactic in `FormulaMeta/ElemTactic.lean` against
`Forcing.Boolean.Elementary.ElemModel` and bare
`IsElemSubmodel (heredCardLtIn M θ) N` patterns, without importing
`Forcing.Tools`, `Capture*`, or `Wip/` modules.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FormulaMeta.ElemTests

open TransitiveModel Elementary

/-! ### 1. `zfdef_auto` -/

/-- `zfdef_auto` handles `P.Compat`, `ForcesMem`, `apply`, and `check` in one line. -/
theorem test_zfdef_auto_combo {M : Set ZFSet.{u}} [TransitiveModel M]
    (P PN : ForcingPoset M) {r₀ X node e₁ : ZFSet.{u}}
    (hr₀ : r₀ ∈ M) (hX : X ∈ M) (hnode : node ∈ M) (he₁ : e₁ ∈ M) :
    Definable1 M (fun r ↦
      P.Compat r r₀ ∧
      ForcesMem PN (check P.one r) (check PN.one node) (apply X e₁)) := by
  zfdef_auto

/-- `zfdef_auto` handles nested bounded quantifiers with `restrict`, `dom`,
`apply`, `Compat`, `Le`, and `ForcesMem`. -/
theorem test_zfdef_nested_bex_combo {M : Set ZFSet.{u}} [TransitiveModel M]
    (P PN : ForcingPoset M) {A U W E p₀ X δ τ : ZFSet.{u}}
    (hA : A ∈ M) (hU : U ∈ M) (hW : W ∈ M) (hE : E ∈ M)
    (hp₀ : p₀ ∈ M) (hX : X ∈ M) (hδ : δ ∈ M) (hτ : τ ∈ M) :
    Definable1 M (fun p ↦
      ∃ a ∈ A, ∃ u ∈ U, p = ZFSet.pair a u ∧ ∃ ur ∈ W, ur = restrict u δ ∧
        (¬ P.Compat (ZFSet.pair a ur) p₀ ∨
         (P.Le (ZFSet.pair a ur) p₀ ∧ δ ∈ dom u ∧
          ∃ e ∈ E, ZFSet.pair δ e ∈ u ∧
            ForcesMem PN (ZFSet.pair a ur) (apply X e) τ))) := by
  zfdef_auto

/-- 8-level nested bounded quantifier combining `pair`, `restrict`, `dom`, `apply`,
`⊆`, `Compat`, `Le`, and `ForcesMem`. -/
theorem test_zfdef_8level_bex_combo {M : Set ZFSet.{u}} [TransitiveModel M]
    (P PN : ForcingPoset M)
    {Q A B C D F G H J L X δ p₀ τ : ZFSet.{u}}
    (hQ : Q ∈ M) (hA : A ∈ M) (hB : B ∈ M) (hC : C ∈ M)
    (hD : D ∈ M) (hF : F ∈ M) (hG : G ∈ M) (hH : H ∈ M)
    (hJ : J ∈ M) (hL : L ∈ M) (hX : X ∈ M) (hδ : δ ∈ M)
    (hp₀ : p₀ ∈ M) (hτ : τ ∈ M) :
    Definable2 M (fun p z ↦
      z ∈ Q ∧ ∃ a ∈ A, ∃ u ∈ B, p = ZFSet.pair a u ∧
      ∃ ur ∈ C, ur = restrict u δ ∧ ∃ c ∈ D, c ⊆ ur ∧
      ∃ r ∈ F, r ⊆ c ∧ ∃ s ∈ G, ∃ t ∈ H,
        z = ZFSet.pair r (ZFSet.pair s t) ∧
        (¬ δ ∈ dom u ∨ ∃ idx ∈ J, ∃ ξ ∈ L,
          ZFSet.pair δ (ZFSet.pair idx ξ) ∈ u ∧
          (P.Compat (ZFSet.pair a ur) p₀ ∨
           (P.Le (ZFSet.pair a ur) p₀ ∧
            ForcesMem PN (ZFSet.pair a ur)
              (apply X (ZFSet.pair idx ξ)) τ)))) := by
  zfdef_auto

/-! ### 2. `elem_sep_mem`, `elem_witness`, and `elem_unique_mem` on `ElemModel` -/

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

/-! ### 3. `elem_sep_mem` & `elem_witness` on bare `IsElemSubmodel` -/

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
