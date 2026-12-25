/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Regression tests for `ElemTactic` (`d0f_auto`, `zfdef_auto`, `htheta_auto`, `elem_*`)

Exercises every tactic in `FormulaMeta/ElemTactic.lean` against the exact
patterns from `CaptureWideModels/IndExtTreeFilter.lean` (`D ∈ N` and
`∃ e₃ ∈ N, ...` combining `D0F.Forces`, `apply`, `normElemFn`, `check`, and
`P.Compat`) and `CaptureWideModels/IndExtTreeStepDone.lean` (`coneNodeD0` and
`definable_forcesConeSub`) without importing any `Capture*` or `Wip*` modules.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FormulaMeta.ElemTests

open TransitiveModel Tools

/-! ### 1. `d0f_auto` -/

/-- `d0f_auto` synthesizes a `D0F` formula for a bounded pair-membership and
subset conjunction in one line. -/
theorem test_d0f_auto_basic :
    ∃ φ : D0F, ∀ ρ : ℕ → ZFSet.{u},
      φ.eval ρ ↔ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∧ ρ 0 ⊆ ρ 3 := by
  d0f_auto

/-- `d0f_auto` synthesizes a `D0F` formula for bounded quantification over
ordered pairs and subset in one line. -/
theorem test_d0f_auto_bex :
    ∃ φ : D0F, ∀ ρ : ℕ → ZFSet.{u},
      φ.eval ρ ↔ ∃ x ∈ ρ 0, ZFSet.pair x (ρ 1) ∈ ρ 2 ∧ x ⊆ ρ 3 := by
  d0f_auto

/-! ### 2. Local copies of `IndExtTreeFilter` / `IndExtTreeStepDone` formulas -/

/-- `D0F` formula for `node ∈ R ∧ R ⊆ R₁ ∧ R ⊆ R₂` (`0=node, 1=R, 2=R₁, 3=R₂`),
mirroring `IndExtTreeFilter.lean`'s `D0F.interNodeD0`. -/
def interNodeD0 : D0F :=
  (D0F.mem 0 1).and
    ((D0F.ball 1 (D0F.mem 0 3)).and (D0F.ball 1 (D0F.mem 0 4)))

/-- `D0F` formula for cone membership (`0=Ω, 1=U, 2=(β,α), 3=(l,k)`),
mirroring `IndExtTreeStepDone.lean`'s `coneNodeD0`. -/
def coneNodeD0 : D0F :=
  D0F.bex 1 (D0F.bex 0 (D0F.bex 0 (
    (D0F.isPair 2 3 0).and
    (D0F.bex 0 (D0F.bex 0 (D0F.bex 0 (
      (D0F.isPair 2 8 0).and (D0F.mem 9 0))))))))

/-- Mirror of `IndExtTreeStepDone.lean`'s `ForcesConeSub` predicate. -/
def ForcesConeSubTest {M : Set ZFSet.{u}} [TransitiveModel M]
    (P PN : ForcingPoset M) (U X q α k e : ZFSet.{u}) : Prop :=
  q ∈ P.P ∧
  ∀ β ∈ aleph1In M, α ⊆ β → ∀ l ∈ ZFSet.omega.{u},
    ∀ q' ∈ P.P, P.Le q' q →
      coneNodeD0.Forces PN (normElemFn P.one q')
        (envCons (check PN.one (aleph1In M))
          (envCons U (envCons (check PN.one (ZFSet.pair β α))
            (fun _ ↦ check PN.one (ZFSet.pair l k))))) →
      (D0F.mem 0 1).Forces PN (normElemFn P.one q')
        (envCons (check PN.one (ZFSet.pair β l)) (fun _ ↦ apply X e))

/-! ### 3. `zfdef_auto` (including `IndExtTreeStepDone.definable_forcesConeSub`) -/

/-- `zfdef_auto` handles `P.Compat`, `ForcesMem`, `apply`, `check`, and
`normElemFn` in one line. -/
theorem test_zfdef_auto_combo {M : Set ZFSet.{u}} [TransitiveModel M]
    (P PN : ForcingPoset M) {r₀ X node e₁ : ZFSet.{u}}
    (hr₀ : r₀ ∈ M) (hX : X ∈ M) (hnode : node ∈ M) (he₁ : e₁ ∈ M) :
    Definable1 M (fun r ↦
      P.Compat r r₀ ∧
      ForcesMem PN (normElemFn P.one r) (check PN.one node) (apply X e₁)) := by
  zfdef_auto

/-- `zfdef_auto` synthesizes `definable_d0f_forces_list` on `coneNodeD0` in one line. -/
theorem test_zfdef_auto_coneNode {M : Set ZFSet.{u}} [TransitiveModel M]
    (P PN : ForcingPoset M) {U : ZFSet.{u}} (hU : U ∈ M) :
    Definable3 M (fun ba lk q' ↦
      coneNodeD0.Forces PN (normElemFn P.one q')
        (envCons (check PN.one (aleph1In M))
          (envCons U (envCons (check PN.one ba) (fun _ ↦ check PN.one lk))))) := by
  zfdef_auto

/-- `IndExtTreeStepDone.definable_forcesConeSub` pattern in ≤10 lines. -/
theorem test_definable_forcesConeSub {M : Set ZFSet.{u}} [TransitiveModel M]
    (P PN : ForcingPoset M) {U X : ZFSet.{u}} (hUm : U ∈ M) (hXm : X ∈ M) :
    DefinablePred M (fun ρ ↦
      ForcesConeSubTest P PN U X (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  unfold ForcesConeSubTest
  have _ : aleph1In M ∈ M := aleph1In_mem
  have _ : ZFSet.omega.{u} ∈ M := omega_mem
  zfdef_auto

/-! ### 4. `htheta_auto` -/

/-- `htheta_auto` synthesizes nested `HThetaTerm` compositions (`apply`, `check`,
`normElemFn`, `pair`). -/
theorem test_htheta_auto_terms {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) :
    HThetaTerm M θ (fun ρ ↦
      ZFSet.pair (normElemFn (ρ 0) (ρ 1))
        (ZFSet.pair (check (ρ 2) (ρ 3)) (apply (ρ 4) (ρ 5)))) := by
  htheta_auto

/-- `htheta_auto` synthesizes `HThetaFormula` combining `ForcesD0Rel`, `apply`,
`check`, and `normElemFn` in one line. -/
theorem test_htheta_auto_interNode {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) :
    HThetaFormula M θ (fun ρ ↦
      ForcesD0Rel M interNodeD0 (ρ 0) (ρ 1) (normElemFn (ρ 2) (ρ 3))
        (envCons (check (ρ 4) (ρ 5))
          (envCons (apply (ρ 6) (ρ 7))
            (envCons (ρ 8) (fun _ ↦ ρ 9))))) := by
  htheta_auto

/-! ### 5. `elem_sep_mem` & `elem_witness` (`IndExtTreeFilter` patterns) -/

/-- `IndExtTreeFilter.lean` `D ∈ N` pattern in ≤10 lines. -/
theorem test_elem_sep_mem_filter_D {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (P PN : ForcingPoset M)
    (hPN : P.P ∈ N) (hLN : P.le ∈ N) (h1N : P.one ∈ N)
    (hQPN : PN.P ∈ N) (hQLN : PN.le ∈ N)
    {entries r₀ Xn ckn R₁ R₂ : ZFSet.{u}}
    (hentN : entries ∈ N) (hr₀N : r₀ ∈ N) (hXN : Xn ∈ N)
    (hcknN : ckn ∈ N) (hR₁N : R₁ ∈ N) (hR₂N : R₂ ∈ N) :
    ZFSet.sep (fun r ↦
      (¬ ∃ w ∈ P.P, ZFSet.pair w r ∈ P.le ∧ ZFSet.pair w r₀ ∈ P.le) ∨
      ∃ e₃ ∈ entries,
        ForcesD0Rel M interNodeD0 PN.P PN.le (normElemFn P.one r)
          (envCons ckn (envCons (apply Xn e₃) (envCons R₁ (fun _ ↦ R₂))))) P.P ∈ N := by
  elem_sep_mem

/-- `IndExtTreeFilter.lean` `∃ e₃ ∈ N, ...` pattern in ≤10 lines. -/
theorem test_elem_witness_filter_e3 {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (PN : ForcingPoset M) (hQPN : PN.P ∈ N) (hQLN : PN.le ∈ N)
    {entries nr Xn ckn R₁ R₂ : ZFSet.{u}}
    (hentN : entries ∈ N) (hnrN : nr ∈ N) (hXN : Xn ∈ N)
    (hcknN : ckn ∈ N) (hR₁N : R₁ ∈ N) (hR₂N : R₂ ∈ N)
    (hw : ∃ e ∈ heredCardLtIn M θ, e ∈ entries ∧
      ForcesD0Rel M interNodeD0 PN.P PN.le nr
        (envCons ckn (envCons (apply Xn e) (envCons R₁ (fun _ ↦ R₂))))) :
    ∃ e₃ ∈ N, e₃ ∈ entries ∧
      ForcesD0Rel M interNodeD0 PN.P PN.le nr
        (envCons ckn (envCons (apply Xn e₃) (envCons R₁ (fun _ ↦ R₂)))) := by
  elem_witness using hw

/-! ### 6. Deep bounded-quantifier & `IndExtFan`-shaped regression tests -/

/-- `IndExtFan.lean` `hED_m` pattern: nested bounded quantifiers combining
`¬ Compat`, `Le`, `dom`, `restrict`, `apply`, `normElemFn`, and `ForcesMem`
inside default 200k heartbeats. -/
theorem test_zfdef_indextfan_hED_shape {M : Set ZFSet.{u}} [TransitiveModel M]
    (P PN : ForcingPoset M) {A U W E p₀ X δ τ : ZFSet.{u}}
    (hA : A ∈ M) (hU : U ∈ M) (hW : W ∈ M) (hE : E ∈ M)
    (hp₀ : p₀ ∈ M) (hX : X ∈ M) (hδ : δ ∈ M) (hτ : τ ∈ M) :
    Definable1 M (fun p ↦
      ∃ a ∈ A, ∃ u ∈ U, p = ZFSet.pair a u ∧ ∃ ur ∈ W, ur = restrict u δ ∧
        (¬ P.Compat (ZFSet.pair a ur) p₀ ∨
         (P.Le (ZFSet.pair a ur) p₀ ∧ δ ∈ dom u ∧
          ∃ e ∈ E, ZFSet.pair δ e ∈ u ∧
            ForcesMem PN (normElemFn P.one (ZFSet.pair a ur)) (apply X e) τ))) := by
  zfdef_auto

/-- 8-level nested bounded quantifier (modeled on `IndExtFan.lean`'s `hraw_def`)
combining `pair`, `restrict`, `dom`, `apply`, `⊆`, `¬`, `∨`, `∧`, `Compat`,
`Le`, `normElemFn`, and `ForcesMem` inside default 200k heartbeats. -/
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
            ForcesMem PN (normElemFn P.one (ZFSet.pair a ur))
              (apply X (ZFSet.pair idx ξ)) τ)))) := by
  zfdef_auto

/-- 8-level nested bounded quantifier for `htheta_auto` combining `ForcesMem`,
`normElemFn`, `Compat`, `Le`, `apply`, and `restrict` inside default 200k heartbeats. -/
theorem test_htheta_8level_bex_combo {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) :
    HThetaFormula M θ (fun ρ ↦
      ∃ x₁ ∈ ρ 0, ∃ x₂ ∈ ρ 1, ∃ x₃ ∈ ρ 2, ∃ x₄ ∈ ρ 3,
      ∃ x₅ ∈ ρ 4, ∃ x₆ ∈ ρ 5, ∃ x₇ ∈ ρ 6, ∃ x₈ ∈ ρ 7,
        ZFSet.pair x₁ x₂ = restrict x₃ x₄ ∧
        x₅ ∈ dom x₆ ∧
        apply x₇ x₈ ∈ x₁) := by
  htheta_auto

end TopologyByExample.Forcing.FormulaMeta.ElemTests
