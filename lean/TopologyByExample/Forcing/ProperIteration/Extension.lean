/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# Extending generic conditions with an additional requirement

The extension theorem for countable support iterations of proper posets extends an
`(N, P_β)`-generic condition to an `(N, P_α)`-generic condition. Here the conditions are also
required to belong to a set `W` of pairs of a stage and a condition. It is enough that the
requirement can be met at successor stages, and that it holds at a limit stage when it holds
for the restrictions to a cofinal set of stages in `N`.

The argument adapts the proof of the extension theorem for proper iterations written by Gemini
(Google's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- The extension property at the stage `α` for the submodel `N` and the requirement `W`: every
generic condition of an earlier stage satisfying the requirement extends to one of stage `α`,
below a prescribed name for a condition. -/
def Ext {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (θ N W : ZFSet.{u})
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Prop :=
  ∀ {β q p_dot : ZFSet.{u}},
    powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ →
    csIterP M spec α ∈ N → csIterLe M spec α ∈ N →
    (hβ : β ∈ insert κ κ) → β ⊆ α → β ∈ N →
    q ∈ (csIterPoset M spec hβ).P → IsNGenericIn M.carrier (csIterPoset M spec hβ) N q →
    ZFSet.pair β q ∈ W →
    p_dot ∈ N → IsName (csIterPoset M spec hβ).P p_dot →
    CSIterForcesMemP M spec hβ hα q p_dot →
    ∃ r ∈ (csIterPoset M spec hα).P,
      restrict r β = q ∧
      IsNGenericIn M.carrier (csIterPoset M spec hα) N r ∧
      ZFSet.pair α r ∈ W ∧
      CSIterCoordLe M spec hβ hα r p_dot

private theorem limit_step_exists {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β_seq D_seq W r₀ p₀ : ZFSet.{u}} {m : ℕ}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (h1θ : aleph1In M.carrier ∈ θ)
    (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (hβInc : apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1)))
    (hDFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (ZFSet.sep (fun D => D ⊆ csIterP M spec α ∧ (csIterPoset M spec hα).IsDense D) N) D_seq)
    (hIH1 : Ext spec θ N W (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))).2)))
    (hr₀P : r₀ ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P)
    (hr₀Gen : IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))) N r₀)
    (hW₀ : ZFSet.pair (apply β_seq (zfNat.{u} m)) r₀ ∈ W)
    (hp₀N : p₀ ∈ N)
    (hp₀Name : IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P p₀)
    (hFM₀ : CSIterForcesMemP M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα r₀ p₀) :
    ∃ r₁ ∈ csIterP M spec α, ∃ p₁ ∈ N,
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} m) (ZFSet.pair r₀ p₀)
        (ZFSet.pair r₁ p₁) ∧ ZFSet.pair (apply β_seq (zfNat.{u} (m + 1))) r₁ ∈ W := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  let β₀ := apply β_seq (zfNat.{u} m)
  let β₁ := apply β_seq (zfNat.{u} (m + 1))
  let D := apply D_seq (zfNat.{u} m)
  have hβ₀I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
  have hβ₁I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))
  have hDI := ZFSet.mem_sep.mp (apply_mem_codomain hDFunc (zfNat_mem_omega m))
  have hβ₀κ : β₀ ∈ κ := csIter_subset_kappa spec hα hβ₀I.2
  have hβ₁κ : β₁ ∈ κ := csIter_subset_kappa spec hα hβ₁I.2
  have hβ₀In : β₀ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₀κ
  have hβ₁In : β₁ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₁κ
  have hαOrd := csIter_isOrdinal spec hα
  have hβ₀α : β₀ ⊆ α := hαOrd.isTransitive β₀ hβ₀I.2
  have hβ₁α : β₁ ⊆ α := hαOrd.isTransitive β₁ hβ₁I.2
  have hβ₀β₁ : β₀ ⊆ β₁ := (hαOrd.mem hβ₁I.2).isTransitive β₀ hβInc
  have hβ₀M := csIter_mem_M spec hβ₀In; have hβ₁M := csIter_mem_M spec hβ₁In
  have hαM := csIter_mem_M spec hα
  let P₀ := csIterPoset M spec hβ₀In; let P₁ := csIterPoset M spec hβ₁In
  let Pα := csIterPoset M spec hα
  obtain ⟨hP₁N, hLe₁N, hPow₁H⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ₁In hβ₁α hβ₁I.1
  -- 1. Build `p₀' ∈ N` evaluating to `restrict (val G p₀) β₁`, apply IH to `β₁`.
  obtain ⟨p₀', hp₀'N, hp₀'Name, hp₀'Val⟩ := csIter_restrict_name_in_submodel spec hθM hθReg hWθ hα
    hPowαH hEl hPαN hLeαN hβ₀In hβ₀α hβ₀I.1 hβ₁I.1 hp₀N hp₀Name
  have hFM' : CSIterForcesMemP M spec hβ₀In hβ₁In r₀ p₀' := fun G hG hr₀G => by
    obtain ⟨hvP, hvR⟩ := hFM₀ G hG hr₀G
    rw [hp₀'Val G hG hvP, restrict_restrict_of_subset hβ₀β₁]
    exact ⟨csIterP_restrict_mem spec (hαOrd.mem hβ₁I.2) hβ₁M hαM hvP, hvR⟩
  obtain ⟨r₁, hr₁P, hr₁R, hr₁Gen, hW₁, hr₁CL⟩ := hIH1 hPow₁H hP₁N hLe₁N hβ₀In hβ₀β₁
    hβ₀I.1 hr₀P hr₀Gen hW₀ hp₀'N hp₀'Name hFM'
  -- 2. `r₁` forces `restrict (val (G' ∩ P₀) p₀) β₁ ∈ G'` via `csIter_forces_mem_G_of_coord_le`.
  have hr₁Force : ∀ (G' : Set ZFSet.{u}), IsGeneric P₁ G' → r₁ ∈ G' →
      let Gβ := { p | p ∈ P₀.P ∧ p ∈ G' }
      val Gβ p₀ ∈ Pα.P ∧ restrict (val Gβ p₀) β₁ ∈ G' := by
    intro G' hG' hr₁G'
    let Gβ := { p | p ∈ P₀.P ∧ p ∈ G' }
    have hGβ : IsGeneric P₀ Gβ := csIter_generic_restrict spec hβ₀In hβ₁In hβ₀β₁ hG'
    have hr₀Gβ : r₀ ∈ Gβ := ⟨hr₀P, hr₁R ▸ hG'.upward hr₁G'
      (csIterP_mono spec hβ₀M hβ₁M hβ₀β₁
        (csIterP_restrict_mem spec (hαOrd.mem hβ₀I.2) hβ₀M hβ₁M hr₁P))
      (csIter_le_restrict_self spec hβ₀In hβ₁In hβ₀β₁ hr₁P)⟩
    have hvP := (hFM₀ Gβ hGβ hr₀Gβ).1
    have hv'G := csIter_forces_mem_G_of_coord_le spec hβ₀In hβ₁In hβ₀β₁ hr₁P
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₀'N)).1 hp₀'Name
      (hr₁R.symm ▸ hFM') hr₁CL hG' hr₁G'
    rw [hp₀'Val Gβ hGβ hvP] at hv'G; exact ⟨hvP, hv'G⟩
  -- 3. Build `p₁ ∈ N` via `csIter_dense_extension_name_in_submodel`.
  obtain ⟨p₁, hp₁N, hp₁Name, hp₁Spec⟩ := csIter_dense_extension_name_in_submodel spec hθM hθReg hWθ
    hα hPowαH hEl hPαN hLeαN hβ₀In hβ₁In hβ₀β₁ hβ₁α hβ₀I.1 hβ₁I.1 hDI.1 hDI.2.1 hDI.2.2
    hp₀N hp₀Name hr₁Force
  have hFM₁ : CSIterForcesMemP M spec hβ₁In hα r₁ p₁ := fun G' hG' hr₁G' =>
    ⟨hDI.2.1 (hp₁Spec G' hG' hr₁G').1, (hp₁Spec G' hG' hr₁G').2.2⟩
  have hFD : CSIterForcesDenseLe M spec hβ₀In hβ₁In hα D r₁ p₀ p₁ := fun G' hG' hr₁G' =>
    ⟨(hp₁Spec G' hG' hr₁G').1, (hp₁Spec G' hG' hr₁G').2.1⟩
  have hp₀M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₀N)).1
  have hp₁M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₁N)).1
  have hp₀'M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₀'N)).1
  have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDI.1)).1
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  -- 4. Package into `CSIterLimitStep`.
  have hGraph0 : ZFSet.pair β₀ (ZFSet.pair P₀.P P₀.le) ∈ csIterGraph M spec :=
    (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβ₀In, rfl, rfl⟩
  have hGraph1 : ZFSet.pair β₁ (ZFSet.pair P₁.P P₁.le) ∈ csIterGraph M spec :=
    (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβ₁In, rfl, rfl⟩
  refine ⟨r₁, csIterP_mono spec hβ₁M hαM hβ₁α hr₁P, p₁, hp₁N, ⟨r₀, p₀, r₁, p₁, rfl, rfl,
    β₀, hβ₀I.2, pair_apply_mem (isFunction_of_isFunc hβFunc)
      ((dom_eq_of_isFunc hβFunc).symm ▸ zfNat_mem_omega m),
    β₁, hβ₁I.2, pair_apply_mem (isFunction_of_isFunc hβFunc)
      ((dom_eq_of_isFunc hβFunc).symm ▸ zfNat_mem_omega (m + 1)),
    D, hDI.1, pair_apply_mem (isFunction_of_isFunc hDFunc)
      ((dom_eq_of_isFunc hDFunc).symm ▸ zfNat_mem_omega m),
    _, mem_ran.mpr ⟨β₀, hGraph0⟩, hGraph0, P₀.P, P₀.le, rfl,
    _, mem_ran.mpr ⟨β₁, hGraph1⟩, hGraph1, P₁.P, P₁.le, rfl,
    hr₁P, hr₁R, hp₁N, hp₁Name, ?_, ?_, ?_, ?_⟩, hW₁⟩
  · intro E hEN ⟨hESub, hEDense⟩ w hwP hwr₁
    obtain ⟨a, haInt, v, hvP, hvw, hva⟩ := hr₁Gen.2 E hEN hESub hEDense w hwr₁
    obtain ⟨haE, haN⟩ := ZFSet.mem_inter.mp haInt
    exact ⟨a, haE, haN, v, hvP, hvw, hva⟩
  · exact (csIterForcesMemP_iff_uniform spec hβ₁In hα hr₁P hp₁M hp₁Name).mp hFM₁
  · intro s hsP w hwP hwr₀ hUw γ hγβ₁ hγβ₀ vs hvsRan hγvs
    have hγOrd := (hαOrd.mem hβ₁I.2).mem hγβ₁
    have hγκ : γ ∈ κ := csIter_subset_kappa spec hβ₁In hγβ₁
    have hRestrP : restrict s β₁ ∈ P₁.P := csIterP_restrict_mem spec (hαOrd.mem hβ₁I.2) hβ₁M hαM hsP
    have hwEq : ForcesEq P₀ w p₀ (check ∅ s) :=
      (uniformForcesEq_iff_forcesEq P₀ (hTrans P₀.P_mem hwP) hp₀M
        (check_mem h0M (hTrans Pα.P_mem hsP))).mp hUw
    have hwEq' : ForcesEq P₀ w p₀' (check ∅ (restrict s β₁)) := by
      rw [forcesEq_iff_forall_generic M P₀ hwP hp₀'M (check_mem h0M (hTrans P₁.P_mem hRestrP))
        hp₀'Name (isName_check P₀.one_mem_P _)]
      intro G hG hwG
      have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
      have hsVal : val G p₀ = s :=
        ((truth_eq hG hp₀M (check_mem h0M (hTrans Pα.P_mem hsP)) hp₀Name
          (isName_check P₀.one_mem_P s)).mpr ⟨w, hwG, hwEq⟩).trans (val_check h0G s)
      rw [hp₀'Val G hG (hsVal.symm ▸ hsP), hsVal, val_check h0G]
    have hUw' := (uniformForcesEq_iff_forcesEq P₀ (hTrans P₀.P_mem hwP) hp₀'M
      (check_mem h0M (hTrans P₁.P_mem hRestrP))).mpr hwEq'
    have hγvsR : ZFSet.pair γ vs ∈ restrict s β₁ := mem_restrict.mpr ⟨hγvs, γ, hγβ₁, vs, rfl⟩
    have hU3 := (csIterCoordLe_iff_uniform spec hβ₀In hβ₁In hβ₀β₁ hr₁P hp₀'M hp₀'Name
      (hr₁R.symm ▸ hFM')).mp hr₁CL
    obtain ⟨vr, hvrRan, hγvr, hForU⟩ := hU3 (restrict s β₁) hRestrP w hwP (hr₁R.symm ▸ hwr₀) hUw'
      γ hγβ₁ hγβ₀ vs (mem_ran.mpr ⟨γ, hγvsR⟩) hγvsR
    have hGraphγ : ZFSet.pair γ (ZFSet.pair (csIterP M spec γ) (csIterLe M spec γ)) ∈
        csIterGraph M spec :=
      (pair_mem_wfRecGraph_csIter spec).mpr ⟨ZFSet.mem_insert_of_mem κ hγκ, rfl, rfl⟩
    exact ⟨vr, hvrRan, hγvr, _, mem_ran.mpr ⟨γ, hGraphγ⟩, hGraphγ,
      csIterP M spec γ, csIterLe M spec γ, rfl,
      (csIterStageQ M spec hγκ).qLe, (csIterStageQ M spec hγκ).Q_le_mem,
      csIterStageQ_Qle spec hγκ, hForU⟩
  · exact (csIterForcesDenseLe_iff_uniform spec hβ₀In hβ₁In hα hβ₀β₁ hDM hr₁P hp₀M hp₀Name
      hp₁M hp₁Name (hr₁R.symm ▸ hFM₀)).mp hFD

/-- The limit step of the extension theorem. -/
theorem limit_step {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N W α : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hWM : W ∈ M.carrier) (hα : α ∈ insert κ κ) (hαLim : ∀ γ ∈ α, insert γ γ ∈ α)
    (hlim : ∀ r ∈ csIterP M spec α, (∀ γ ∈ N, γ ∈ α → ∃ β ∈ N, β ∈ α ∧ γ ∈ β ∧
      ZFSet.pair β (restrict r β) ∈ W) → ZFSet.pair α r ∈ W)
    (hIH : ∀ δ (hδ : δ ∈ α), δ ∈ N → Ext spec θ N W
      (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hδ))) :
    Ext spec θ N W hα := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  let Pα := csIterPoset M spec hα
  intro β q p_dot hPowαH hPαN hLeαN hβ hβα hβN hqP hqGen hqW hpN hpName hFM
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  by_cases hβEq : β = α
  · subst β
    have hqRestr : restrict q α = q := by
      have hqS := (mem_csIterP spec hα).mp hqP
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hz
        exact ⟨hz, δ, hqS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
    exact ⟨q, hqP, hqRestr, hqGen, hqW, fun δ hδ hδNot => (hδNot hδ).elim⟩
  have hβαMem : β ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec hβ) hαOrd with h | h | h
    · exact h
    · exact (hβEq h).elim
    · exact (ZFSet.mem_irrefl α (hβα h)).elim
  obtain ⟨β_seq, hβsM, hβFunc, hβ0, hβInc, hβCof⟩ :=
    csIter_limit_cofinal_seq hθM hθReg hWθ hEl hαM hαOrd hαLim hβαMem hβN
  let 𝒟 := ZFSet.sep (fun D => D ⊆ Pα.P ∧ Pα.IsDense D) N
  have h𝒟M : 𝒟 ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ x ∈ ρ 0, x ∈ ρ 1) ∧ ∀ x ∈ ρ 1, ∃ y ∈ ρ 0, ZFSet.pair y x ∈ ρ 2) :=
      (PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [Pα.P, Pα.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact Pα.P_mem; exact Pα.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.IsDense, ForcingPoset.Le]; rfl) hEl.1
  have hPαIn𝒟 : Pα.P ∈ 𝒟 :=
    ZFSet.mem_sep.mpr ⟨hPαN, fun _ hx => hx, fun p hp => ⟨p, hp, Pα.le_refl p hp⟩⟩
  obtain ⟨D_seq, hDsM, hDSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒟M hW hPαIn𝒟
    (isCountableIn_of_subset h𝒟M hEl.1 ZFSet.sep_subset hEl.2.1)
  have hβIn : ∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ insert κ κ := fun m =>
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)
  let R (k r p r' p' : ZFSet.{u}) := CSIterLimitStep M spec α N β_seq D_seq k (ZFSet.pair r p)
      (ZFSet.pair r' p') ∧ ∃ β₁ ∈ α, ZFSet.pair (insert k k) β₁ ∈ β_seq ∧ ZFSet.pair β₁ r' ∈ W
  have hR : DefinablePred M.carrier (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
    have hne := TransitiveModel.nonempty (M := M.carrier)
    have h₁ := DefinablePred.ex (DefinablePred.ex
      (((Delta0Pred.isPair hTrans hne 3 4 1).toDefinable.and
        (Delta0Pred.isPair hTrans hne 5 6 0).toDefinable).and
        ((definable3_csIterLimitStep spec hαM hEl.1 hβsM hDsM).reindex
          (fun | 0 => 2 | 1 => 1 | _ => 0))))
    have hs : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        (∀ y ∈ ρ 0, y = ρ 2 ∨ y ∈ ρ 2) ∧ ρ 2 ∈ ρ 0 ∧ ∀ y ∈ ρ 2, y ∈ ρ 0) :=
      (PureDelta0.ball 0 ((PureDelta0.eq 0 3).or (PureDelta0.mem 0 3))).and
        ((PureDelta0.mem 2 0).and (PureDelta0.ball 2 (PureDelta0.mem 0 1)))
    have h₂ := DefinablePred.bex_const hTrans hαM (DefinablePred.ex
      (hs.toDefinablePred (M := M.carrier) |>.and
        ((Delta0Pred.pair_mem_const hTrans hne hβsM 0 1).toDefinable.and
          (Delta0Pred.pair_mem_const hTrans hne hWM 1 5).toDefinable)))
    refine (h₁.and h₂).of_iff fun ρ hρ ↦ and_congr ?_ (exists_congr fun β₁ ↦
      and_congr_right fun hβ₁ ↦ ?_)
    · constructor
      · rintro ⟨a, -, b, -, ⟨h1, h2⟩, h⟩
        change a = ZFSet.pair (ρ 1) (ρ 2) at h1
        change b = ZFSet.pair (ρ 3) (ρ 4) at h2
        subst h1 h2
        exact h
      · exact fun h ↦ ⟨_, TransitiveModel.pair_mem (hρ 1) (hρ 2), _,
          TransitiveModel.pair_mem (hρ 3) (hρ 4), ⟨rfl, rfl⟩, h⟩
    · constructor
      · rintro ⟨s, -, ⟨h1, h2, h3⟩, h⟩
        obtain rfl : s = insert (ρ 0) (ρ 0) := ZFSet.ext fun z ↦ by
          rw [ZFSet.mem_insert_iff]
          exact ⟨h1 z, fun hz ↦ hz.elim (fun h ↦ h ▸ h2) (h3 z)⟩
        exact h
      · exact fun h ↦ ⟨_, TransitiveModel.insert_mem (hρ 0) (hρ 0),
          ⟨fun _ hz ↦ ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz⟩, h⟩
  obtain ⟨seq, hSeqM, hSeqFunc, rSeq, pSeq, hr0, hp0, hSeqEq, hSeqStep⟩ :=
    PPointLimit.partial_sequence (csIterP_mem spec hαM) hEl.1
      (csIterP_mono spec (csIter_mem_M spec hβ) hαM hβα hqP) hpN hR
  let S (m : ℕ) : Prop := (rSeq m ∈ (csIterPoset M spec (hβIn m)).P ∧ pSeq m ∈ N ∧
      IsName (csIterPoset M spec (hβIn m)).P (pSeq m) ∧
      IsNGenericIn M.carrier (csIterPoset M spec (hβIn m)) N (rSeq m) ∧
      CSIterForcesMemP M spec (hβIn m) hα (rSeq m) (pSeq m)) ∧
      ZFSet.pair (apply β_seq (zfNat m)) (rSeq m) ∈ W
  have hRP' (m : ℕ) : S m ∧
      R (zfNat m) (rSeq m) (pSeq m) (rSeq (m + 1)) (pSeq (m + 1)) := by
    have hnext (m : ℕ) (hm : S m) :
        R (zfNat m) (rSeq m) (pSeq m) (rSeq (m + 1)) (pSeq (m + 1)) := by
      have hβI := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))
      obtain ⟨r', hr', p', hp', hs, hw⟩ := limit_step_exists spec hθM hθReg h1θ hα hPowαH hEl
        hPαN hLeαN hβFunc (hβInc m) hDSurj.1 (hIH _ hβI.2 hβI.1) hm.1.1 hm.1.2.2.2.1 hm.2
        hm.1.2.1 hm.1.2.2.1 hm.1.2.2.2.2
      exact hSeqStep m ⟨r', hr', p', hp', hs, _, hβI.2,
        pair_apply_mem (isFunction_of_isFunc hβFunc)
          ((dom_eq_of_isFunc hβFunc).symm ▸ zfNat_mem_omega (m + 1)), hw⟩
    induction m with
    | zero =>
      have h : S 0 := ⟨⟨hr0 ▸ hβ0.symm ▸ hqP, hp0 ▸ hpN, hp0 ▸ hβ0.symm ▸ hpName,
        hr0 ▸ hβ0.symm ▸ hqGen, fun G hG hqG => by
          rw [hp0, hβ0]; exact hFM G (hβ0 ▸ hG) (hr0 ▸ hqG)⟩, by rw [hβ0, hr0]; exact hqW⟩
      exact ⟨h, hnext 0 h⟩
    | succ j ih =>
      obtain ⟨⟨⟨_, hpjN, hpjName, _, hFMj⟩, _⟩, hSt, β₁, _, hβ₁, hw⟩ := ih
      obtain ⟨hr1P', _, hp1N', hp1Name, hr1Gen, hFM1, _, _⟩ := csIter_limit_unpack_step spec hα
        hEl.1 hβFunc (hβInc j) hDSurj.1 (hTrans hEl.1 hpjN) hpjName hFMj hSt
      have hβe : apply β_seq (zfNat (j + 1)) = β₁ :=
        apply_eq_of_mem (isFunction_of_isFunc hβFunc) hβ₁
      have h : S (j + 1) := ⟨⟨hr1P', hp1N', hp1Name, hr1Gen, hFM1⟩, hβe ▸ hw⟩
      exact ⟨h, hnext (j + 1) h⟩
  have hRP (m : ℕ) := And.intro (hSeqEq m) (hRP' m).1.1
  have hStepUnpack (m : ℕ) := csIter_limit_unpack_step spec hα hEl.1 hβFunc (hβInc m) hDSurj.1
    (hTrans hEl.1 (hRP m).2.2.1) (hRP m).2.2.2.1 (hRP m).2.2.2.2.2 (hRP' m).2.1
  obtain ⟨r, hrP, hrRestrM, hrSubM⟩ := csIter_limit_union_of_seq spec hα hEl.1 hSeqM hβFunc hβInc
    hSeqFunc rSeq pSeq (fun m => (hRP m).1) (fun m => (hRP m).2.1) (fun m => (hRP m).2.2.1)
    (fun m => (hStepUnpack m).2.1)
  have hrRestrβ : restrict r β = q := by
    have h0 := hrRestrM 0; rw [hβ0] at h0
    exact h0.trans hr0
  have hrCLAll (m : ℕ) : CSIterCoordLe M spec (hβIn m) hα r (pSeq m) :=
    csIter_limit_coord_le spec hθM hθReg hWθ hα hPowαH hEl hPαN hLeαN hβFunc hβInc hβCof
      rSeq pSeq hrP hrRestrM hrSubM (fun j => (hRP j).2.1) (fun j => (hRP j).2.2.1)
      (fun j => (hRP j).2.2.2.1) (fun j => (hRP j).2.2.2.2.1) (fun j => (hRP j).2.2.2.2.2)
      (fun j => (hStepUnpack j).2.2.2.2.2.2.1) (fun k => (hStepUnpack k).2.2.2.2.2.2.2) m
  have hrGen : IsNGenericIn M.carrier Pα N r := by
    refine ⟨hrP, fun D hDN hDSub hDDense w hwr => ?_⟩
    obtain ⟨n, hnW, hnD⟩ := hDSurj.2 D (ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDDense⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    have hDEq : apply D_seq (zfNat.{u} m) = D := apply_eq_of_mem (isFunction_of_isFunc hDSurj.1) hnD
    obtain ⟨G, hG, hwG⟩ := exists_generic M Pα hwr.mem_left
    have hrG : r ∈ G := hG.upward hwG hrP hwr
    have hβm1I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))
    have hβm1Sub := hαOrd.isTransitive _ hβm1I.2
    let Gm1 := { p | p ∈ (csIterPoset M spec (hβIn (m + 1))).P ∧ p ∈ G }
    have hGm1 : IsGeneric (csIterPoset M spec (hβIn (m + 1))) Gm1 :=
      csIter_generic_restrict spec (hβIn (m + 1)) hα hβm1Sub hG
    have hrm1Gm1 : rSeq (m + 1) ∈ Gm1 :=
      ⟨(hRP (m + 1)).2.1, hrRestrM (m + 1) ▸ hG.upward hrG
        (csIterP_mono spec (csIter_mem_M spec (hβIn (m + 1))) hαM hβm1Sub
          (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn (m + 1)))
            (csIter_mem_M spec (hβIn (m + 1))) hαM hrP))
        (csIter_le_restrict_self spec (hβIn (m + 1)) hα hβm1Sub hrP)⟩
    have hdD : val Gm1 (pSeq (m + 1)) ∈ D :=
      hDEq ▸ ((hStepUnpack m).2.2.2.2.2.2.1 Gm1 hGm1 hrm1Gm1).1
    obtain ⟨hPm1N, hLem1N, hPowm1H⟩ := csIter_reflect_stage spec hθM hθReg hα hPowαH hEl
      hPαN hLeαN (hβIn (m + 1)) hβm1Sub hβm1I.1
    have hdN : val Gm1 (pSeq (m + 1)) ∈ N := eval_mem_submodel_of_generic M _ hθM hθReg hWθ
      hPowm1H hEl hPm1N hLem1N hPαN (hRP (m + 1)).2.2.1 (hRP (m + 1)).2.2.2.1
      (hRP (m + 1)).2.2.2.2.1 hGm1 hrm1Gm1 (hDSub hdD)
    have hdG : val Gm1 (pSeq (m + 1)) ∈ G := csIter_forces_mem_G_of_coord_le spec (hβIn (m + 1))
      hα hβm1Sub hrP (hTrans hEl.1 (hRP (m + 1)).2.2.1) (hRP (m + 1)).2.2.2.1
      (hrRestrM (m + 1) ▸ (hRP (m + 1)).2.2.2.2.2) (hrCLAll (m + 1)) hG hrG
    obtain ⟨v, hvG, hvw, hvd⟩ := hG.directed hwG hdG
    exact ⟨val Gm1 (pSeq (m + 1)), ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, v, hG.subset hvG, hvw, hvd⟩
  have hrCL0 : CSIterCoordLe M spec hβ hα r p_dot := by
    have h0 := hrCLAll 0
    rw [hp0] at h0
    intro δ hδα hδβ; dsimp only; intro K hK hrδK hδd
    have hSetEq : { p | p ∈ (csIterPoset M spec (hβIn 0)).P ∧ p ∈ K } =
        { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ K } := by
      ext p; simp only [Set.mem_ofPred_eq, csIterPoset, hβ0]
    have hRes := h0 δ hδα (hβ0.symm ▸ hδβ) K hK hrδK (hSetEq.symm ▸ hδd)
    rwa [hSetEq] at hRes
  refine ⟨r, hrP, hrRestrβ, hrGen, hlim r hrP fun γ hγN hγα ↦ ?_, hrCL0⟩
  obtain ⟨m, hm⟩ := hβCof γ hγN hγα
  have hβI := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
  exact ⟨_, hβI.1, hβI.2, hm, by rw [hrRestrM m]; exact (hRP' m).1.2⟩

/-- The predecessor of a successor ordinal in an elementary submodel belongs to the submodel. -/
theorem pred_mem {V : Set ZFSet.{u}} [TransitiveModel V] {θ N γ : ZFSet.{u}} (hθM : θ ∈ V)
    (hθReg : IsRegularCardinalIn V θ) (hEl : IsCountableElemSubmodel V N (heredCardLtIn V θ))
    (hγ : ZFSet.IsOrdinal γ) (hγ1N : insert γ γ ∈ N) : γ ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨φ, -, hφ⟩ := (PureDelta0.mem 0 1).and
    ((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
      (PureDelta0.ball 0 (PureDelta0.mem 0 2)))
  have hγH := hHTrans _ (hEl.2.2.1 hγ1N) (ZFSet.mem_insert γ γ)
  refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φ) (ρ := fun _ => insert γ γ)
    (fun _ => hγ1N) hγH fun x hxH => ?_
  rw [hφ { z | z ∈ heredCardLtIn V θ } (fun _ _ ha hb => hHTrans _ ha hb) _
    (fun i => by cases i <;> [exact hxH; exact hEl.2.2.1 hγ1N])]
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hxIn, h1, _⟩
    rcases ZFSet.mem_insert_iff.mp hxIn with hEq | hxγ
    · exact hEq
    · exfalso
      rcases h1 γ (ZFSet.mem_insert γ γ) with hEq | hγx
      · exact ZFSet.mem_irrefl γ (hEq ▸ hxγ)
      · exact ZFSet.mem_irrefl γ (hγ.isTransitive x hxγ hγx)
  · rintro rfl
    exact ⟨ZFSet.mem_insert x x, fun z hz => ZFSet.mem_insert_iff.mp hz,
      fun z hz => ZFSet.mem_insert_of_mem x hz⟩

/-- The extension property holds at every stage of the submodel up to `δ`, when the requirement
can be met at successor stages and passes to limits. -/
theorem extension {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N W δ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hWM : W ∈ M.carrier)
    (hsucc : ∀ γ (hγ : γ ∈ κ) (hγ1 : insert γ γ ∈ insert κ κ), insert γ γ ⊆ δ → γ ∈ N →
      Ext spec θ N W (ZFSet.mem_insert_of_mem κ hγ) → Ext spec θ N W hγ1)
    (hlim : ∀ α ∈ insert κ κ, α ⊆ δ → α ∈ N → (∀ γ ∈ α, insert γ γ ∈ α) →
      ∀ r ∈ csIterP M spec α, (∀ γ ∈ N, γ ∈ α → ∃ β ∈ N, β ∈ α ∧ γ ∈ β ∧
        ZFSet.pair β (restrict r β) ∈ W) → ZFSet.pair α r ∈ W) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), α ⊆ δ → α ∈ N → Ext spec θ N W hα := by
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα hαδ hαN
    have := M.model
    have hαOrd := csIter_isOrdinal spec hα
    rcases ZFSet.eq_empty_or_nonempty α with rfl | hαNe
    · intro β q p_dot _ _ _ hβ hβα _ hqP hqGen hqW _ _ _
      obtain rfl : β = ∅ := ZFSet.ext fun z =>
        ⟨fun hz => hβα hz, fun hz => (ZFSet.notMem_empty z hz).elim⟩
      have hqR : restrict q ∅ = q := by
        have hqS := (mem_csIterP spec hα).mp hqP
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hz
          exact (ZFSet.notMem_empty δ (hqS.2.2.1 (mem_dom.mpr ⟨v, hz⟩))).elim⟩
      exact ⟨q, hqP, hqR, hqGen, hqW, fun δ hδ => (ZFSet.notMem_empty δ hδ).elim⟩
    · change Ext spec θ N W hα
      by_cases hLim : ∀ γ ∈ α, insert γ γ ∈ α
      · refine limit_step spec hθM hθReg h1θ hEl hWM hα hLim (hlim α hα hαδ hαN hLim)
          fun γ hγ hγN => ?_
        exact ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγ) rfl
          (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hγ))
          (fun x hx => hαδ (hαOrd.isTransitive γ hγ hx)) hγN
      · push Not at hLim
        obtain ⟨γ, hγα, hγ1Not⟩ := hLim
        have hαEq : α = insert γ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hαOrd.mem hγα)) hαOrd
            with h | h | h
          · exact (hγ1Not h).elim
          · exact h.symm
          · exfalso
            rcases ZFSet.mem_insert_iff.mp h with hEq | hαγ
            · exact ZFSet.mem_irrefl α (hEq ▸ hγα)
            · exact ZFSet.mem_irrefl α (hαOrd.isTransitive.mem_trans hαγ hγα)
        subst hαEq
        have hγκ : γ ∈ κ := csIter_subset_kappa spec hα (ZFSet.mem_insert γ γ)
        have hγN := pred_mem hθM hθReg hEl (hαOrd.mem hγα) hαN
        exact hsucc γ hγκ hα hαδ hγN (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγα) rfl
          (ZFSet.mem_insert_of_mem κ hγκ) (fun x hx => hαδ (ZFSet.mem_insert_of_mem _ hx)) hγN)

/-- The extension property gives generic extensions of single conditions which satisfy the
requirement. -/
theorem Ext.exists_le {M : CTM.{u}} {κ : ZFSet.{u}} {spec : CSIterSpec M κ}
    {θ N W α p : ZFSet.{u}} {hα : α ∈ insert κ κ} (hIH : Ext spec θ N W hα)
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPowαH : powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (h0W : ZFSet.pair ∅ ∅ ∈ W) (hpP : p ∈ (csIterPoset M spec hα).P) (hpN : p ∈ N) :
    ∃ r, (csIterPoset M spec hα).Le r p ∧
      IsNGenericIn M.carrier (csIterPoset M spec hα) N r ∧ ZFSet.pair α r ∈ W := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h0In : (∅ : ZFSet.{u}) ∈ insert κ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty spec.κ_ord with h | h | h
    · exact ZFSet.mem_insert_of_mem κ h
    · exact h ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.notMem_empty κ h).elim
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0P : (∅ : ZFSet.{u}) ∈ (csIterPoset M spec h0In).P :=
    empty_mem_csIterP spec (TransitiveModel.empty_mem M.carrier)
  have hP0_eq : ∀ u, u ∈ (csIterPoset M spec h0In).P → u = ∅ := fun u hu => by
    have huS := (mem_csIterP spec h0In).mp hu
    ext z; simp only [ZFSet.notMem_empty, iff_false]
    intro hz
    obtain ⟨γ, v, rfl⟩ := huS.2.1.1 z hz
    exact ZFSet.notMem_empty γ (huS.2.2.1 (mem_dom.mpr ⟨v, hz⟩))
  have h0Gen : IsNGenericIn M.carrier (csIterPoset M spec h0In) N ∅ := by
    refine ⟨h0P, fun D hDN hDSub hDDense w hwLe => ?_⟩
    obtain ⟨d, hdD, hdw⟩ := hDDense ∅ h0P
    have hd0 : d = ∅ := hP0_eq d (hDSub hdD)
    have hw0 : w = ∅ := hP0_eq w hwLe.mem_left
    exact ⟨∅, ZFSet.mem_inter.mpr ⟨hd0 ▸ hdD, h0N⟩, ∅, h0P,
      hw0.symm ▸ (csIterPoset M spec h0In).le_refl ∅ h0P,
      (csIterPoset M spec h0In).le_refl ∅ h0P⟩
  have hCkH : check (∅ : ZFSet.{u}) p ∈ heredCardLtIn M.carrier θ :=
    check_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 h0N) (hEl.2.2.1 hpN)
  have hCkN : check (∅ : ZFSet.{u}) p ∈ N := by
    obtain ⟨φCk, hφCk⟩ := pureFormula_isCheck.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φCk)
      (ρ := fun | 0 => ∅ | _ => p) (fun i => by cases i <;> [exact h0N; exact hpN]) hCkH
      fun c hcH => ?_
    rw [hφCk { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb)
      (envCons c (fun | 0 => ∅ | _ => p))
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hcH; exact hEl.2.2.1 h0N; exact hEl.2.2.1 hpN])]
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨f, _, hfA, hpd, hpc⟩
      exact (apply_eq_of_mem hfA.1 hpc).symm.trans (hfA.apply_eq hpd)
    · rintro rfl
      exact exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 h0N) (hEl.2.2.1 hpN)
  have hFM0 : CSIterForcesMemP M spec h0In hα ∅ (check ∅ p) := fun G hG _ => by
    rw [val_check (show (∅ : ZFSet.{u}) ∈ G from hG.one_mem) p]
    have hRestr0 : restrict p ∅ = ∅ := by
      ext z; simp only [mem_restrict, ZFSet.notMem_empty, false_and, exists_false, and_false]
    exact ⟨hpP, by rw [hRestr0]; exact hG.one_mem⟩
  obtain ⟨r, hrP, _, hrGen, hrW, hCL⟩ := hIH hPowαH hPαN hLeαN h0In
    (ZFSet.empty_subset α) h0N h0P h0Gen h0W hCkN (isName_check h0P p) hFM0
  have hrLe : (csIterPoset M spec hα).Le r p := by
    refine (csIterPoset_le_iff spec hα).mpr ⟨hrP, hpP, fun γ hγp => ?_, fun γ hγα hγp => ?_⟩
    · have hγα : γ ∈ α := ((mem_csIterP spec hα).mp hpP).2.2.1 hγp
      have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
      have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
      obtain ⟨K, hK, hrγK⟩ := exists_generic M (csIterPoset M spec hγIn)
        (csIterP_restrict_mem spec (spec.κ_ord.mem hγκ) hγM (csIter_mem_M spec hα) hrP)
      have hK0 : IsGeneric (csIterPoset M spec h0In)
          { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } :=
        csIter_generic_restrict spec h0In hγIn (ZFSet.empty_subset γ) hK
      have hValP : val { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } (check ∅ p) = p :=
        val_check (show (∅ : ZFSet.{u}) ∈ _ from hK0.one_mem) p
      exact (hCL γ hγα (ZFSet.notMem_empty γ) K hK hrγK (hValP.symm ▸ hγp)).1
    · have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
      have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
      let Pγ := csIterPoset M spec hγIn
      let Qγ := csIterStageQ M spec hγκ
      have hrγP : restrict r γ ∈ Pγ.P :=
        csIterP_restrict_mem spec (spec.κ_ord.mem hγκ) hγM (csIter_mem_M spec hα) hrP
      have hγr : γ ∈ dom r := by
        obtain ⟨K, hK, hrγK⟩ := exists_generic M Pγ hrγP
        have hK0 : IsGeneric (csIterPoset M spec h0In)
            { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } :=
          csIter_generic_restrict spec h0In hγIn (ZFSet.empty_subset γ) hK
        exact (hCL γ hγα (ZFSet.notMem_empty γ) K hK hrγK
          ((val_check (show (∅ : ZFSet.{u}) ∈ _ from hK0.one_mem) p).symm ▸ hγp)).1
      have hrγB := (((mem_csIterP spec hα).mp hrP).2.2.2.2 γ hγα hγr).1
      have hpγB := (((mem_csIterP spec hα).mp hpP).2.2.2.2 γ hγα hγp).1
      change ForcesMem Pγ (restrict r γ) (opairName Pγ.one (apply r γ) (apply p γ)) Qγ.qLe
      rw [forcesMem_iff_forall_generic M Pγ hrγP
        (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hrγB) (hTrans Qγ.B_mem hpγB)) Qγ.Q_le_mem
        (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hrγB) (Qγ.B_names _ hpγB)) Qγ.Q_le_name]
      intro K hK hrγK
      have hK0 : IsGeneric (csIterPoset M spec h0In)
          { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } :=
        csIter_generic_restrict spec h0In hγIn (ZFSet.empty_subset γ) hK
      have hValP : val { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } (check ∅ p) = p :=
        val_check (show (∅ : ZFSet.{u}) ∈ _ from hK0.one_mem) p
      rw [val_opairName hK.one_mem, ← Qγ.eval_le hK]
      have hLe := (hCL γ hγα (ZFSet.notMem_empty γ) K hK hrγK (hValP.symm ▸ hγp)).2
      rwa [hValP] at hLe
  exact ⟨r, hrLe, hrGen, hrW⟩

end TopologyByExample.Forcing.ProperIteration
