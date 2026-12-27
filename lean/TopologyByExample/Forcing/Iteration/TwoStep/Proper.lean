/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# Two-step iterations of proper posets

If the first poset is proper and forces that the second is proper, then the iteration is proper.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section TwoStepProper

/-- Let `q ∈ P.P` be `(N, P)`-generic, and let `τ₀ ∈ Q.B` be such that `q` forces `τ₀ ∈ Q_P` and
`τ₀ ∈ N[G]`. If `q` forces `Q` to be proper, then there is `τ ∈ Q.B` such that `q` forces `τ ≤ τ₀`
and `τ` to be `(N[G], Q_G)`-generic, and `(q, τ)` is `(N, twoStepPoset M P Q)`-generic. -/
theorem twoStep_exists_generic_coord (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P)
    {θ N q τ₀ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (h2PN : twoStepP M P Q ∈ N) (h2LeN : twoStepLe M P Q ∈ N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N)
    (hPProp : IsProperIn M.carrier P)
    (hqP : q ∈ P.P) (hqGen : IsNGenericIn M.carrier P N q)
    (hτ₀B : τ₀ ∈ Q.B)
    (hτ₀NG : ∀ (G : Set ZFSet.{u}), IsGeneric P G → q ∈ G →
      val G τ₀ ∈ genericSubmodel P N G)
    (hqτ₀ : ForcesMem P q τ₀ Q.qP)
    (hQProp : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G →
      IsProperIn (M.extend P hG).carrier (Q.eval hG)) :
    ∃ τ ∈ Q.B, ForcesMem P q τ Q.qP ∧
      ForcesMem P q (opairName P.one τ τ₀) Q.qLe ∧
      (∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G →
        IsNGenericIn (M.extend P hG).carrier (Q.eval hG) (genericSubmodel P N G) (val G τ)) ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hPH : P.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hLeH : P.le ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hLeN
  have hPowPH := twoStep_powerset_P_mem_heredCardLtIn M P Q hθM hθReg hWθ hPH hPowH
  obtain ⟨uTop, huTopN, huTopP, huTopMax⟩ : ∃ u ∈ N, u ∈ P.P ∧ ∀ v ∈ P.P, P.Le v u := by
    obtain ⟨φTop, _, hφTop⟩ :=
      (PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.pair_mem 0 1 3))
    have hExH : ∃ u ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φTop
          (envCons u (fun | 0 => P.P | _ => P.le)) := by
      have hOneH := hHTrans _ hPH P.one_mem_P
      refine ⟨P.one, hOneH, (hφTop _ (fun _ _ hu hv => hHTrans _ hu hv) _
        (fun i => by rcases i with _ | _ | _ <;> [exact hOneH; exact hPH; exact hLeH])).mpr
        ⟨P.one_mem_P, fun v hv => P.le_one v hv⟩⟩
    obtain ⟨u, huN, huR⟩ := elemSubmodel_witness hEl.2.2
      (ρ := fun | 0 => P.P | _ => P.le) (fun i => by cases i <;> [exact hPN; exact hLeN]) hExH
    have huSpec := (hφTop _ (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hEl.2.2.1 huN; exact hPH; exact hLeH])).mp huR
    exact ⟨u, huN, huSpec.1, huSpec.2⟩
  obtain ⟨QP_N, hQP_NM, hQP_NName, hQP_NInj2, _, hQP_NN, hQP_NMem, hQP_NVal⟩ :=
    twoStep_canonical_QP_name M P Q hθM hθReg hWθ hEl h2PN
  obtain ⟨Qle_N, _, _, hQleName, hQleN, hQleVal⟩ :=
    twoStep_canonical_Qle_name M P Q hθM hθReg hWθ hEl h2LeN huTopN huTopP huTopMax
      hQP_NMem hQP_NVal
  obtain ⟨φNG, _, hφNG⟩ := pureDelta0_isNGeneric
  let N_dot := genericSubmodelName P N
  have hN_dotM : N_dot ∈ M.carrier := genericSubmodelName_mem P hEl.1
  have hN_dotName : IsName P.P N_dot := isName_genericSubmodelName P N
  have hτ₀M : τ₀ ∈ M.carrier := hTrans Q.B_mem hτ₀B
  let Φ (r σ : ZFSet.{u}) : Prop :=
    ForcesMem P r σ Q.qP ∧
    ForcesMem P r (opairName P.one σ τ₀) Q.qLe ∧
    Forces P φNG r (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ)
  have hΦDef : Definable2 M.carrier Φ :=
    definable2_twoStep_coordPred M P Q hN_dotM hτ₀M
  have hΦDense : ∀ r ∈ P.P, P.Le r q → ∃ r' ∈ P.P, P.Le r' r ∧ ∃ σ ∈ Q.B, Φ r' σ := by
    intro r hrP hrq
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have hqG : q ∈ G := hG.upward hrG hqP hrq
    let MG := (M.extend P hG).carrier
    have : TransitiveModel MG := (M.extend P hG).model
    have hθMG : θ ∈ MG := subset_genericExtension P hG.one_mem hθM
    have hθRegG := isRegularCardinalIn_of_mem_heredCardLtIn M P hθM hθReg hWθ hPH hG
    have h1θG : aleph1In MG ∈ θ := by
      rw [proper_preserves_aleph1 M P hPProp hG]; exact h1θ
    have hNGEl := elemSubmodel_generic_extension M P hθM hθReg hWθ hPowPH hEl hPN hLeN hqGen hG hqG
    have hQP_in_NG : (Q.eval hG).P ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨QP_N, hQP_NN, hQP_NName, hQP_NVal G hG⟩
    have hQle_in_NG : (Q.eval hG).le ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨Qle_N, hQleN, hQleName, hQleVal G hG⟩
    have hτ₀_in_NG : val G τ₀ ∈ genericSubmodel P N G := hτ₀NG G hG hqG
    have hτ₀_in_QP : val G τ₀ ∈ (Q.eval hG).P := by
      rw [Q.eval_P hG]
      exact (truth_mem hG hτ₀M Q.Q_P_mem (Q.B_names τ₀ hτ₀B) Q.Q_P_name).mpr ⟨q, hqG, hqτ₀⟩
    have hPowQHG := twoStep_powerset_Q_mem_heredCardLtIn M P Q hθM hθReg hWθ hPowH
      hQP_NM hQP_NName hQP_NInj2 hQP_NMem hG hθRegG (hNGEl.2.2.1 hQP_in_NG) (hQP_NVal G hG)
    -- Apply properness of `Q.eval hG` in `MG`!
    obtain ⟨y, hyP, hyLe, hyGen⟩ :=
      hQProp G hG hqG θ hθMG hθRegG h1θG hPowQHG (genericSubmodel P N G) hNGEl
        hQP_in_NG hQle_in_NG (val G τ₀) hτ₀_in_QP hτ₀_in_NG
    have hyMG : y ∈ MG := (M.extend P hG).model.trans (Q.eval hG).P_mem hyP
    obtain ⟨σ₀, hσ₀M, hσ₀Name, hσ₀Val⟩ := hyMG
    obtain ⟨r₁, hr₁G, hr₁Mem⟩ := (truth_mem hG hσ₀M Q.Q_P_mem hσ₀Name Q.Q_P_name).mp
      (by rw [← Q.eval_P hG, hσ₀Val]; exact hyP)
    obtain ⟨σ, hσB, hr₁Eq⟩ := Q.B_full r₁ (hG.subset hr₁G) σ₀ hσ₀M hσ₀Name hr₁Mem
    have hσM := hTrans Q.B_mem hσB
    have hσVal : val G σ = y :=
      ((truth_eq hG hσM hσ₀M (Q.B_names σ hσB) hσ₀Name).mpr ⟨r₁, hr₁G, hr₁Eq⟩).trans hσ₀Val
    obtain ⟨r₂, hr₂G, hr₂Le⟩ := (truth_mem hG (opairName_mem P.one_mem hσM hτ₀M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₀ hτ₀B)) Q.Q_le_name).mp
      (by rw [val_opairName hG.one_mem, hσVal, ← Q.eval_le hG]; exact hyLe)
    let ρNG : ℕ → ZFSet.{u} := fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ
    have hρNGM : ∀ i, ρNG i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact Q.Q_P_mem; exact Q.Q_le_mem; exact hN_dotM; exact hσM]
    have hρNGN : ∀ i, IsName P.P (ρNG i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact Q.Q_P_name; exact Q.Q_le_name; exact hN_dotName; exact Q.B_names σ hσB]
    have hRealNG : Realize MG φNG (val G ∘ ρNG) := by
      rw [hφNG MG (M.extend P hG).model.trans (val G ∘ ρNG)
        (fun i => ⟨ρNG i, hρNGM i, hρNGN i, rfl⟩)]
      simp only [Function.comp_apply, ρNG, ← Q.eval_P hG, ← Q.eval_le hG, hσVal]
      refine ⟨hyGen.1, fun D hDNG ⟨hDSub, hDDense⟩ v hvP hvLe => ?_⟩
      obtain ⟨a, haInt, w, hwP, hwv, hwa⟩ := hyGen.2 D hDNG hDSub hDDense v hvLe
      obtain ⟨haD, haNG⟩ := ZFSet.mem_inter.mp haInt
      exact ⟨a, haD, haNG, w, hwP, hwv, hwa⟩
    obtain ⟨r₃, hr₃G, hr₃NG⟩ := (truth_lemma hG φNG hρNGM hρNGN).mp hRealNG
    obtain ⟨r₄, hr₄G, hr₄r, hr₄1⟩ := hG.directed hrG hr₁G
    obtain ⟨r₅, hr₅G, hr₅4, hr₅2⟩ := hG.directed hr₄G hr₂G
    obtain ⟨r', hr'G, hr'5, hr'3⟩ := hG.directed hr₅G hr₃G
    have hr'P := hG.subset hr'G
    have hr'Mem : ForcesMem P r' σ Q.qP := by
      rw [forcesMem_iff_forall_generic M P hr'P hσM Q.Q_P_mem (Q.B_names σ hσB) Q.Q_P_name]
      intro K hK hr'K
      have hr₁K : r₁ ∈ K := hK.upward hr'K (hG.subset hr₁G) ((hr'5.trans hr₅4).trans hr₄1)
      rw [(truth_eq hK hσM hσ₀M (Q.B_names σ hσB) hσ₀Name).mpr ⟨r₁, hr₁K, hr₁Eq⟩]
      exact (truth_mem hK hσ₀M Q.Q_P_mem hσ₀Name Q.Q_P_name).mpr ⟨r₁, hr₁K, hr₁Mem⟩
    exact ⟨r', hr'P, (hr'5.trans hr₅4).trans hr₄r, σ, hσB,
      hr'Mem, hr₂Le.mono (hr'5.trans hr₅2), hr₃NG.mono hr'3⟩
  -- Mix!
  obtain ⟨A, τ_mix, hAM, hAAnti, hASpec, hAPred, hτmM, hτmName⟩ :=
    mixName_exists M P hqP Q.B_mem Q.B_names hΦDef hΦDense
  -- Every `G ∋ q` meets `A`!
  have hGMeetsA : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G → ∃ a ∈ A, a ∈ G := by
    intro G hG hqG
    let E := ZFSet.sep (fun w => ∃ a ∈ A, P.Le w a) P.P
    have hEM : E ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (P.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) P.P_mem
    have hEDense : P.IsDenseBelow q E := fun u _ huq => by
      obtain ⟨a, haA, w, hwP, hwu, hwa⟩ := hAPred u huq
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwu⟩
    obtain ⟨w, hwG, hwE, _⟩ := hG.meets_denseBelow hqG hEM hEDense
    obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwE
    exact ⟨a, haA, hG.upward hwG (hAAnti.1 haA) hwa⟩
  have hqMixMem : ForcesMem P q τ_mix Q.qP := by
    rw [forcesMem_iff_forall_generic M P hqP hτmM Q.Q_P_mem hτmName Q.Q_P_name]
    intro G hG hqG
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hqG
    obtain ⟨_, σ, hσB, hΦa, haEq⟩ := hASpec a haA
    rw [(truth_eq hG hτmM (hTrans Q.B_mem hσB) hτmName (Q.B_names σ hσB)).mpr ⟨a, haG, haEq⟩]
    exact (truth_mem hG (hTrans Q.B_mem hσB) Q.Q_P_mem (Q.B_names σ hσB) Q.Q_P_name).mpr
      ⟨a, haG, hΦa.1⟩
  obtain ⟨τ, hτB, hqEq⟩ := Q.B_full q hqP τ_mix hτmM hτmName hqMixMem
  have hτM := hTrans Q.B_mem hτB
  have hqτMem : ForcesMem P q τ Q.qP := by
    rw [forcesMem_iff_forall_generic M P hqP hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name]
    intro G hG hqG
    rw [(truth_eq hG hτM hτmM (Q.B_names τ hτB) hτmName).mpr ⟨q, hqG, hqEq⟩]
    exact (truth_mem hG hτmM Q.Q_P_mem hτmName Q.Q_P_name).mpr ⟨q, hqG, hqMixMem⟩
  have hqτLe : ForcesMem P q (opairName P.one τ τ₀) Q.qLe := by
    rw [forcesMem_iff_forall_generic M P hqP (opairName_mem P.one_mem hτM hτ₀M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ hτB) (Q.B_names τ₀ hτ₀B)) Q.Q_le_name]
    intro G hG hqG
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hqG
    obtain ⟨_, σ, hσB, hΦa, haEq⟩ := hASpec a haA
    have hEqVal : val G τ = val G σ :=
      ((truth_eq hG hτM hτmM (Q.B_names τ hτB) hτmName).mpr ⟨q, hqG, hqEq⟩).trans
        ((truth_eq hG hτmM (hTrans Q.B_mem hσB) hτmName (Q.B_names σ hσB)).mpr ⟨a, haG, haEq⟩)
    rw [val_opairName hG.one_mem, hEqVal, ← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) hτ₀M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₀ hτ₀B)) Q.Q_le_name).mpr
      ⟨a, haG, hΦa.2.1⟩
  have hτGenG : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G →
      IsNGenericIn (M.extend P hG).carrier (Q.eval hG) (genericSubmodel P N G) (val G τ) := by
    intro G hG hqG
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hqG
    obtain ⟨_, σ, hσB, hΦa, haEq⟩ := hASpec a haA
    have hEqVal : val G τ = val G σ :=
      ((truth_eq hG hτM hτmM (Q.B_names τ hτB) hτmName).mpr ⟨q, hqG, hqEq⟩).trans
        ((truth_eq hG hτmM (hTrans Q.B_mem hσB) hτmName (Q.B_names σ hσB)).mpr ⟨a, haG, haEq⟩)
    rw [hEqVal]
    let ρNG : ℕ → ZFSet.{u} := fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ
    have hρNGM : ∀ i, ρNG i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact Q.Q_P_mem; exact Q.Q_le_mem; exact hN_dotM; exact hTrans Q.B_mem hσB]
    have hρNGN : ∀ i, IsName P.P (ρNG i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact Q.Q_P_name; exact Q.Q_le_name; exact hN_dotName; exact Q.B_names σ hσB]
    have hReal := (truth_lemma hG φNG hρNGM hρNGN).mpr ⟨a, haG, hΦa.2.2⟩
    rw [hφNG (genericExtension M.carrier P.P G) (M.extend P hG).model.trans (val G ∘ ρNG)
      (fun i => ⟨ρNG i, hρNGM i, hρNGN i, rfl⟩)] at hReal
    simp only [Function.comp_apply, ρNG, ← Q.eval_P hG, ← Q.eval_le hG] at hReal
    refine ⟨hReal.1, fun D hDNG hDSub hDDense v hvLe => ?_⟩
    obtain ⟨a', ha'D, ha'NG, w, hwP, hwv, hwa'⟩ :=
      hReal.2 D hDNG ⟨hDSub, hDDense⟩ v hvLe.mem_left hvLe
    exact ⟨a', ZFSet.mem_inter.mpr ⟨ha'D, ha'NG⟩, w, hwP, hwv, hwa'⟩
  exact ⟨τ, hτB, hqτMem, hqτLe, hτGenG,
    twoStep_isNGeneric_of_forced M P Q hθM hθReg hWθ hPowH hEl hPN hLeN
      (mem_twoStepP.mpr ⟨hqP, hτB, hqτMem⟩) hqGen hτGenG⟩

/-- If `P` is proper in `M` and `Q` is forced to be proper in `M[G]`, then `twoStepPoset M P Q`
(`P * Q̇`) is proper in `M`. -/
theorem twoStep_isProper (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)
    (hPProp : IsProperIn M.carrier P)
    (hQProp : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      IsProperIn (M.extend P hG).carrier (Q.eval hG)) :
    IsProperIn M.carrier (twoStepPoset M P Q) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  intro θ hθM hθReg h1θ hPowH N hEl h2PN h2LeN x hxP hxN
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h2PH : twoStepP M P Q ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 h2PN
  have h2LeH : twoStepLe M P Q ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 h2LeN
  -- Reflect `P.P ∈ N` (as `dom (twoStepP M P Q)`), `P.le ∈ N`, and `𝒫^M(P.P) ∈ H(θ)^M`!
  have hPN : P.P ∈ N := by
    have hDomP : P.P = dom (twoStepP M P Q) := by
      ext p; rw [mem_dom]
      exact ⟨fun hp => ⟨Q.qOne, pair_one_mem_twoStepP hp⟩,
        fun ⟨τ, hpτ⟩ => (mem_twoStepP.mp hpτ).1⟩
    have hPH : P.P ∈ heredCardLtIn M.carrier θ := by
      obtain ⟨κ, hκθ, h2Inj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 h2PH
      have hSubH : P.P ⊆ heredCardLtIn M.carrier θ := fun p hp =>
        hHTrans _ (hHTrans _ (hHTrans _ h2PH (pair_one_mem_twoStepP hp))
          (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
      have hPInj2 : HasInjectionIn M.carrier P.P (twoStepP M P Q) :=
        ⟨(twoStepFstEmbedding M P Q).fn, (twoStepFstEmbedding M P Q).fn_mem,
          (twoStepFstEmbedding M P Q).isFunc, fun p₁ hp₁ p₂ hp₂ y _ h1 h2 => by
            have h1' : y = ZFSet.pair p₁ Q.qOne :=
              (apply_eq_of_mem (isFunction_of_isFunc (twoStepFstEmbedding M P Q).isFunc)
                h1).symm.trans (twoStepFstEmbedding_apply hp₁)
            have h2' : y = ZFSet.pair p₂ Q.qOne :=
              (apply_eq_of_mem (isFunction_of_isFunc (twoStepFstEmbedding M P Q).isFunc)
                h2).symm.trans (twoStepFstEmbedding_apply hp₂)
            exact (ZFSet.pair_inj.mp (h1'.symm.trans h2')).1⟩
      exact mem_heredCardLtIn_of_subset hθM hθReg hWθ P.P_mem hSubH
        ⟨κ, hκθ, hasInjectionIn_trans P.P_mem (twoStepP_mem M P Q) (hTrans hθM hκθ) hPInj2 h2Inj⟩
    obtain ⟨φDom, _, hφDom⟩ := (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
      (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1))
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φDom) (ρ := fun _ => twoStepP M P Q)
      (fun _ => h2PN) hPH fun A hAH => ?_
    rw [hφDom { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hAH; exact h2PH])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by rw [hDomP]; exact ⟨h1 z, h2 z⟩,
      fun h => h ▸ ⟨fun z hz => hDomP ▸ hz, fun z hz => hDomP.symm ▸ hz⟩⟩
  have hPH : P.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hLeH : P.le ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 P.le_mem
      (prod_mem_heredCardLtIn hθM hθReg hWθ hPH hPH) P.le_subset
  have hLeN : P.le ∈ N := by
    have hLeChar : ∀ pr, pr ∈ P.le ↔ ∃ p' p, pr = ZFSet.pair p' p ∧
        ∃ u ∈ twoStepLe M P Q, ∃ x₁ x₂, u = ZFSet.pair x₁ x₂ ∧
          ∃ τ', x₁ = ZFSet.pair p' τ' ∧ ∃ τ, x₂ = ZFSet.pair p τ := fun pr => by
      constructor
      · intro hpr
        obtain ⟨p', hp'P, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hpr)
        refine ⟨p', p, rfl, ZFSet.pair (ZFSet.pair p' Q.qOne) (ZFSet.pair p Q.qOne), ?_,
          ZFSet.pair p' Q.qOne, ZFSet.pair p Q.qOne, rfl, Q.qOne, rfl, Q.qOne, rfl⟩
        have hM := (twoStepFstEmbedding M P Q).mono p' hp'P p hpP hpr
        rwa [twoStepFstEmbedding_apply hp'P, twoStepFstEmbedding_apply hpP] at hM
      · rintro ⟨p', p, rfl, u, hu, _, _, rfl, τ', rfl, τ, rfl⟩
        exact (twoStepPoset_le_iff.mp hu).2.2.1
    have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ pr ∈ ρ 0, ∃ u ∈ ρ 1, ∃ x₁ x₂, u = ZFSet.pair x₁ x₂ ∧
          ∃ p' τ', x₁ = ZFSet.pair p' τ' ∧ ∃ p τ, x₂ = ZFSet.pair p τ ∧
            pr = ZFSet.pair p' p) :=
      PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex_pair 0
        (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2 (PureDelta0.isPair 3 1 7)))))
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 1, ∀ x₁ x₂, u = ZFSet.pair x₁ x₂ →
          ∀ p' τ', x₁ = ZFSet.pair p' τ' → ∀ p τ, x₂ = ZFSet.pair p τ →
            ZFSet.pair p' p ∈ ρ 0) :=
      PureDelta0.ball 1 (PureDelta0.ball_pair 0 (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
        (PureDelta0.pair_mem 3 1 7))))
    obtain ⟨φLe, _, hφLe⟩ := hRaw1.and hRaw2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φLe) (ρ := fun _ => twoStepLe M P Q)
      (fun _ => h2LeN) hLeH fun R hRH => ?_
    rw [hφLe { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hRH; exact h2LeH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext pr; rw [hLeChar]
      constructor
      · intro hpr
        obtain ⟨u, hu, x₁, x₂, rfl, p', τ', rfl, p, τ, rfl, rfl⟩ := h1 pr hpr
        exact ⟨p', p, rfl, _, hu, _, _, rfl, τ', rfl, τ, rfl⟩
      · rintro ⟨p', p, rfl, u, hu, x₁, x₂, h1', τ', h2', τ, h3'⟩
        exact h2 u hu x₁ x₂ h1' p' τ' h2' p τ h3'
    · rintro rfl
      refine ⟨fun pr hpr => ?_, fun u hu x₁ x₂ h1 p' τ' h2 p τ h3 => ?_⟩
      · obtain ⟨p', p, rfl, u, hu, x₁, x₂, rfl, τ', rfl, τ, rfl⟩ := (hLeChar pr).mp hpr
        exact ⟨_, hu, _, _, rfl, p', τ', rfl, p, τ, rfl, rfl⟩
      · exact (hLeChar _).mpr ⟨p', p, rfl, u, hu, x₁, x₂, h1, τ', h2, τ, h3⟩
  have hPowPH := twoStep_powerset_P_mem_heredCardLtIn M P Q hθM hθReg hWθ hPH hPowH
  obtain ⟨p, hpP, τ₀, hτ₀B, rfl⟩ :=
    ZFSet.mem_prod.mp (ZFSet.sep_subset (show x ∈ twoStepP M P Q from hxP))
  have ⟨hpN, hτ₀N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl.2.2 hxN
  obtain ⟨q, hqP, hqp, hqGen⟩ := hPProp θ hθM hθReg h1θ hPowPH N hEl hPN hLeN p hpP hpN
  obtain ⟨τ, hτB, hqτMem, hqτLe, _, hqτGen⟩ := twoStep_exists_generic_coord M P Q
    hθM hθReg h1θ hPowH hEl h2PN h2LeN hPN hLeN hPProp hqP hqGen hτ₀B
    (fun G hG _ => (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨τ₀, hτ₀N, Q.B_names τ₀ hτ₀B, rfl⟩)
    ((mem_twoStepP.mp hxP).2.2.mono hqp) (fun G hG _ => hQProp G hG)
  exact ⟨ZFSet.pair q τ, mem_twoStepP.mpr ⟨hqP, hτB, hqτMem⟩,
    twoStepPoset_le_iff.mpr ⟨mem_twoStepP.mpr ⟨hqP, hτB, hqτMem⟩, hxP, hqp, hqτLe⟩, hqτGen⟩

end TwoStepProper

end TopologyByExample.Forcing
