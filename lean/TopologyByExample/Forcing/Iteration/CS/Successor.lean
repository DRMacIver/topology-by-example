/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# The extension property at successors

If the extension property holds at a stage and the iterands are proper, then it holds at the next
stage.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ShelahPreservation

/-- Restricting an `(N, P_γ)`-generic condition `r₀ ∈ P_γ` to `β ∈ N` (`β ⊆ γ`) yields an
`(N, P_β)`-generic condition `restrict r₀ β ∈ P_β`. -/
theorem csIter_restrict_isNGeneric {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N γ β r₀ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hγ : γ ∈ insert κ κ) (hβ : β ∈ insert κ κ) (hβγ : β ⊆ γ)
    (hPγN : csIterP M spec γ ∈ N) (hβN : β ∈ N)
    (hr₀P : r₀ ∈ (csIterPoset M spec hγ).P)
    (hr₀Gen : IsNGenericIn M.carrier (csIterPoset M spec hγ) N r₀) :
    IsNGenericIn M.carrier (csIterPoset M spec hβ) N (restrict r₀ β) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pγ := csIterPoset M spec hγ
  let Pβ := csIterPoset M spec hβ
  have hβM := csIter_mem_M spec hβ
  have hγM := csIter_mem_M spec hγ
  have hr₀βP := csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM hr₀P
  refine ⟨hr₀βP, fun D hDN hDSub hDDense w hwLe => ?_⟩
  let D' := ZFSet.sep (fun u => restrict u β ∈ D) Pγ.P
  have hD'M : D' ∈ M.carrier := by
    have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDN)).1
    exact TransitiveModel.sep_mem_of_definable
      ((DefinablePred.ex (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).and
        ((DefinablePred.mem TransitiveModel.nonempty 1 0).spec hDM))).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨r, _, hr, hrD⟩ => hr ▸ hrD,
          fun hD => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, rfl, hD⟩⟩) Pγ.P_mem
  have hD'H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD'M (hEl.2.2.1 hPγN) ZFSet.sep_subset
  have hD'N : D' ∈ N := by
    obtain ⟨φR, hφR⟩ := PureFormula.ex ((pureDelta0_isRestrict 0 1 2).toPureFormula.and
      (PureDelta0.mem 0 3).toPureFormula)
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := φR)
      (ρ := fun | 0 => β | _ => D) (fun i => by cases i <;> [exact hβN; exact hDN])
      hPγN hD'H ZFSet.sep_subset fun u huP => ?_
    have huH := hHTrans _ (hEl.2.2.1 hPγN) huP
    have hrH : restrict u β ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (restrict_mem (hTrans Pγ.P_mem huP) hβM) huH
        fun z hz => (mem_restrict.mp hz).1
    rw [ZFSet.mem_sep, and_iff_right (show u ∈ Pγ.P from huP),
      hφR { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        (fun i => by rcases i with _ | _ | _ <;>
          [exact huH; exact hEl.2.2.1 hβN; exact hEl.2.2.1 hDN])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun hD => ⟨restrict u β, hrH, rfl, hD⟩, fun ⟨_, _, rfl, hD⟩ => hD⟩
  have hD'Dense : Pγ.IsDense D' := fun u huP => by
    obtain ⟨d, hdD, hdu⟩ := hDDense (restrict u β)
      (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM huP)
    obtain ⟨hcatP, hcatR, hcatLe, _⟩ := csIterConcat_props spec hβ hγ hβγ (hDSub hdD) huP hdu
    exact ⟨csIterConcat d β u, ZFSet.mem_sep.mpr ⟨hcatP, hcatR.symm ▸ hdD⟩, hcatLe⟩
  obtain ⟨hcatP, hcatR, hcatLe, _⟩ := csIterConcat_props spec hβ hγ hβγ hwLe.mem_left hr₀P hwLe
  obtain ⟨a, haInt, v, hvP, hvc, hva⟩ := hr₀Gen.2 D' hD'N ZFSet.sep_subset hD'Dense _ hcatLe
  obtain ⟨haD', haN⟩ := ZFSet.mem_inter.mp haInt
  have haR_N : restrict a β ∈ N := by
    obtain ⟨φR, _, hφR⟩ := pureDelta0_isRestrict 0 1 2
    have haH := hEl.2.2.1 haN
    have hrH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      (restrict_mem ((mem_heredCardLtIn hθM hθReg.1).mp haH).1 hβM) haH
      fun z hz => (mem_restrict.mp hz).1
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φR) (ρ := fun | 0 => a | _ => β)
      (fun i => by cases i <;> [exact haN; exact hβN]) hrH fun x hxH => ?_
    rw [hφR { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hxH; exact haH; exact hEl.2.2.1 hβN])]
    simp only [envCons_zero, envCons_succ]
  exact ⟨restrict a β, ZFSet.mem_inter.mpr ⟨(ZFSet.mem_sep.mp haD').2, haR_N⟩,
    restrict v β, csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM hvP,
    hcatR ▸ csIter_le_restrict spec hβ hγ hvc, csIter_le_restrict spec hβ hγ hva⟩

/-- If `f, x ∈ N` (`N ≺ H(θ)`), `IsFunction f`, and `x ∈ dom f`, then `apply f x ∈ N`. -/
theorem elemSubmodel_apply_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N f x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hfN : f ∈ N) (hxN : x ∈ N)
    (hfFn : IsFunction f) (hxd : x ∈ dom f) : apply f x ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨φP, _, hφP⟩ := PureDelta0.pair_mem 1 0 2
  have hPairM := pair_apply_mem hfFn hxd
  have hAppH := hHTrans _ (hHTrans _ (hHTrans _ (hEl.1 hfN) hPairM)
    (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
  obtain ⟨v, hvN, hvR⟩ := elemSubmodel_witness hEl (φ := φP) (ρ := fun | 0 => x | _ => f)
    (fun i => by cases i <;> [exact hxN; exact hfN])
    ⟨apply f x, hAppH, (hφP _ (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hAppH; exact hEl.1 hxN; exact hEl.1 hfN])).mpr hPairM⟩
  have hvIn : ZFSet.pair x v ∈ f := (hφP _ (fun _ _ ha hb => hHTrans _ ha hb) _
    (fun i => by rcases i with _ | _ | _ <;>
      [exact hEl.1 hvN; exact hEl.1 hxN; exact hEl.1 hfN])).mp hvR
  rwa [apply_eq_of_mem hfFn hvIn]

/-- Reflect a valid default coordinate name `τ_top ∈ Q_γ.B ∩ N` with `∅ ⊩ τ_top ∈ Q_γ.qP`. -/
private theorem csIter_reflect_tau_top {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N γ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hγ : γ ∈ κ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (h2PN : twoStepP M (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ))
      (csIterStageQ M spec hγ) ∈ N) :
    let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)
    let Qγ := csIterStageQ M spec hγ
    ∃ τ ∈ N, τ ∈ Qγ.B ∧ ForcesMem Pγ ∅ τ Qγ.qP := by
  have : TransitiveModel M.carrier := M.model
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)
  let Qγ := csIterStageQ M spec hγ
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, h2PN⟩
  obtain ⟨φT, _, hφT⟩ := PureDelta0.pair_mem 1 0 2
  have hPair1 : ZFSet.pair (∅ : ZFSet.{u}) Qγ.qOne ∈ twoStepP M Pγ Qγ :=
    pair_one_mem_twoStepP (empty_mem_csIterP spec (TransitiveModel.trans spec.κ_mem hγ))
  have hOneH := hHTrans _ (hHTrans _ (hHTrans _ (hEl.2.2.1 h2PN) hPair1)
    (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
  have hExH : ∃ τ ∈ heredCardLtIn M.carrier θ,
      Realize { z | z ∈ heredCardLtIn M.carrier θ } φT
        (envCons τ (fun | 0 => ∅ | _ => twoStepP M Pγ Qγ)) :=
    ⟨Qγ.qOne, hOneH, (hφT _ (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hOneH; exact hEl.2.2.1 h0N; exact hEl.2.2.1 h2PN])).mpr hPair1⟩
  obtain ⟨τ, hτN, hτR⟩ := elemSubmodel_witness hEl.2.2
    (ρ := fun | 0 => ∅ | _ => twoStepP M Pγ Qγ)
    (fun i => by cases i <;> [exact h0N; exact h2PN]) hExH
  have hPairT : ZFSet.pair (∅ : ZFSet.{u}) τ ∈ twoStepP M Pγ Qγ :=
    (hφT _ (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hEl.2.2.1 hτN; exact hEl.2.2.1 h0N; exact hEl.2.2.1 h2PN])).mp hτR
  exact ⟨τ, hτN, (mem_twoStepP.mp hPairT).2.1, (mem_twoStepP.mp hPairT).2.2⟩

/-- Given `(N, P_γ)`-generic `r₀ ∈ P_γ` forcing `p_dot ∈ P_{γ+1}` and `restrict p_dot γ ∈ G_γ`,
builds a `P_γ`-name `τ₀ ∈ Q_γ.B` forced by `r₀` to lie in `Q_γ.P ∩ N[G_γ]` and to equal `apply
(val (G_γ ∩ P_β) p_dot) γ` whenever `γ` lies in its domain. -/
theorem csIter_succ_coord_name {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N γ β r₀ p_dot : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hγ : γ ∈ κ) (hγ1In : insert γ γ ∈ insert κ κ)
    (hPowγ1H : TransitiveModel.powersetIn M.carrier (csIterP M spec (insert γ γ)) ∈
      heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPγ1N : csIterP M spec (insert γ γ) ∈ N) (hLeγ1N : csIterLe M spec (insert γ γ) ∈ N)
    (hγN : γ ∈ N) (hβ : β ∈ insert κ κ) (hβγ : β ⊆ γ) (hβN : β ∈ N)
    (hr₀P : r₀ ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)).P)
    (hr₀Gen : IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) N r₀)
    (hpN : p_dot ∈ N) (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hr₀Force : ∀ (G : Set ZFSet.{u}),
      IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) G → r₀ ∈ G →
      let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
      val Gβ p_dot ∈ (csIterPoset M spec hγ1In).P ∧ restrict (val Gβ p_dot) γ ∈ G) :
    let hγIn := ZFSet.mem_insert_of_mem κ hγ
    let Pγ := csIterPoset M spec hγIn
    let Qγ := csIterStageQ M spec hγ
    ∃ τ₀ ∈ Qγ.B, ForcesMem Pγ r₀ τ₀ Qγ.qP ∧
      (∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G →
        val G τ₀ ∈ genericSubmodel Pγ N G) ∧
      (∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G →
        let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
        γ ∈ dom (val Gβ p_dot) → val G τ₀ = val G (apply (val Gβ p_dot) γ)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγ
  have hγSub : γ ⊆ insert γ γ := fun x hx => ZFSet.mem_insert_of_mem γ hx
  have hβSub : β ⊆ insert γ γ := fun x hx => hγSub (hβγ hx)
  let Pγ := csIterPoset M spec hγIn
  let Pγ1 := csIterPoset M spec hγ1In
  let Pβ := csIterPoset M spec hβ
  let Qγ := csIterStageQ M spec hγ
  obtain ⟨hPβN, hLeβN, hPowβH⟩ :=
    csIter_reflect_stage spec hθM hθReg hγ1In hPowγ1H hEl hPγ1N hLeγ1N hβ hβSub hβN
  obtain ⟨h2PN, _, _⟩ := csIter_reflect_twoStep spec hθM hθReg hWθ hγ1In hPowγ1H hEl
    hPγ1N hLeγ1N (ZFSet.mem_insert γ γ) hγN
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ; have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hpN)).1
  obtain ⟨τ_top, hτtN, hτtB, hτtMem⟩ := csIter_reflect_tau_top spec hθM hθReg hWθ hγ hEl h2PN
  have hτtM := hTrans Qγ.B_mem hτtB
  -- Mix over `Pγ` below `r₀`!
  let Φ (w σ : ZFSet.{u}) : Prop :=
    ∃ s ∈ Pγ1.P, ForcesEq Pβ (restrict w β) p_dot (check ∅ s) ∧
      ((ZFSet.pair γ σ ∈ s ∧ ForcesMem Pγ w σ Qγ.qP) ∨
       ((∀ v ∈ ran s, ZFSet.pair γ v ∉ s) ∧ σ = τ_top))
  have hΦDef : Definable2 M.carrier Φ := by
    have hCkDef := definable2_check (M := M.carrier) h0M
    have hFEq := definable3_forcesEq Pβ
    have hFMem := definable3_forcesMem Pγ
    have hFRC : Definable2 M.carrier (fun w s => ForcesEq Pβ (restrict w β) p_dot (check ∅ s)) :=
      (DefinablePred.ex (DefinablePred.ex
        (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
            (fun | 0 => 1 | 1 => 2 | _ => 0) |>.and
          ((hCkDef.reindex (fun | 0 => 3 | _ => 0)).and
            (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
              (fun | 0 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨u, _, c, _, hu, hc, hF⟩ => hu ▸ hc ▸ hF,
          fun hF => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, check ∅ (ρ 1),
            check_mem h0M (hρ 1), rfl, rfl, hF⟩⟩
    have hFMQ : Definable2 M.carrier (fun w σ => ForcesMem Pγ w σ Qγ.qP) :=
      ((hFMem.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Qγ.Q_P_mem).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    -- `0=s, 1=w, 2=σ`
    have hC1 : DefinablePred M.carrier (fun ρ =>
        ZFSet.pair γ (ρ 2) ∈ ρ 0 ∧ ForcesMem Pγ (ρ 1) (ρ 2) Qγ.qP) :=
      (((PureDelta0.pair_mem 0 3 1).toDefinablePred.spec hγM).and
        (hFMQ.reindex (fun | 0 => 1 | _ => 2))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hC2 : DefinablePred M.carrier (fun ρ =>
        (∀ v ∈ ran (ρ 0), ZFSet.pair γ v ∉ ρ 0) ∧ ρ 2 = τ_top) :=
      ((DefinablePred.ball_ran_ 0
        (((PureDelta0.pair_mem 0 1 2).toDefinablePred.spec hγM).not)).and
        ((DefinablePred.eq TransitiveModel.nonempty 3 0).spec hτtM)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact (DefinablePred.bex_const hTrans Pγ1.P_mem
      ((hFRC.reindex (fun | 0 => 1 | _ => 0)).and (hC1.or hC2))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Φ]
  have hΦDense : ∀ w ∈ Pγ.P, Pγ.Le w r₀ → ∃ w' ∈ Pγ.P, Pγ.Le w' w ∧ ∃ σ ∈ Qγ.B, Φ w' σ := by
    intro w hwP hwr₀
    obtain ⟨G, hG, hwG⟩ := exists_generic M Pγ hwP
    have hr₀G : r₀ ∈ G := hG.upward hwG hr₀P hwr₀
    let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G }
    have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hγIn hβγ hG
    have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
    obtain ⟨hsP, hsRestrG⟩ := hr₀Force G hG hr₀G
    let s := val Gβ p_dot
    obtain ⟨u₁, hu₁Gβ, hu₁Eq⟩ := (truth_eq hGβ hpM (check_mem h0M (hTrans Pγ1.P_mem hsP)) hpName
      (isName_check Pβ.one_mem_P s)).mp (val_check h0Gβ s).symm
    obtain ⟨w₁, hw₁G, hw₁w, hw₁u₁⟩ := hG.directed hwG hu₁Gβ.2
    obtain ⟨w', hw'G, hw'1, hw's⟩ := hG.directed hw₁G hsRestrG
    have hw'P := hG.subset hw'G
    have hw'βu₁ : Pβ.Le (restrict w' β) u₁ := by
      have hRestrU : restrict u₁ β = u₁ := by
        have huS := (mem_csIterP spec hβ).mp hu₁Gβ.1
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨δ, valδ, rfl⟩ := huS.2.1.1 z hz
          exact ⟨hz, δ, huS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩), valδ, rfl⟩⟩
      rw [← hRestrU]; exact csIter_le_restrict spec hβ hγIn (hw'1.trans hw₁u₁)
    have hw'Eq : ForcesEq Pβ (restrict w' β) p_dot (check ∅ s) := hu₁Eq.mono hw'βu₁
    by_cases hγd : γ ∈ dom s
    · have hsS := (mem_csIterP spec hγ1In).mp hsP
      obtain ⟨hσB, hσMem⟩ := hsS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγd
      refine ⟨w', hw'P, hw'1.trans hw₁w, apply s γ, hσB, s, hsP, hw'Eq,
        Or.inl ⟨pair_apply_mem hsS.2.1 hγd, hσMem.mono hw's⟩⟩
    · refine ⟨w', hw'P, hw'1.trans hw₁w, τ_top, hτtB, s, hsP, hw'Eq,
        Or.inr ⟨fun v _ hγv => hγd (mem_dom.mpr ⟨v, hγv⟩), rfl⟩⟩
  obtain ⟨A, τ_mix, hAM, hAAnti, hASpec, hAPred, hτmM, hτmName⟩ :=
    mixName_exists M Pγ hr₀P Qγ.B_mem Qγ.B_names hΦDef hΦDense
  have hGMeetsA : ∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G → ∃ a ∈ A, a ∈ G := by
    intro G hG hr₀G
    let E := ZFSet.sep (fun w => ∃ a ∈ A, Pγ.Le w a) Pγ.P
    have hEM : E ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (Pγ.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) Pγ.P_mem
    have hEDense : Pγ.IsDenseBelow r₀ E := fun u _ hur₀ => by
      obtain ⟨a, haA, w, hwP, hwu, hwa⟩ := hAPred u hur₀
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwu⟩
    obtain ⟨w, hwG, hwE, _⟩ := hG.meets_denseBelow hr₀G hEM hEDense
    obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwE
    exact ⟨a, haA, hG.upward hwG (hAAnti.1 haA) hwa⟩
  have hr₀MixMem : ForcesMem Pγ r₀ τ_mix Qγ.qP := by
    rw [forcesMem_iff_forall_generic M Pγ hr₀P hτmM Qγ.Q_P_mem hτmName Qγ.Q_P_name]
    intro G hG hr₀G
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hr₀G
    obtain ⟨_, σ, hσB, ⟨s, _, _, hCase⟩, haEq⟩ := hASpec a haA
    rw [(truth_eq hG hτmM (hTrans Qγ.B_mem hσB) hτmName (Qγ.B_names σ hσB)).mpr ⟨a, haG, haEq⟩]
    rcases hCase with ⟨_, hFM⟩ | ⟨_, hEq⟩
    · exact (truth_mem hG (hTrans Qγ.B_mem hσB) Qγ.Q_P_mem (Qγ.B_names σ hσB) Qγ.Q_P_name).mpr
        ⟨a, haG, hFM⟩
    · rw [hEq]
      exact (truth_mem hG hτtM Qγ.Q_P_mem (Qγ.B_names τ_top hτtB) Qγ.Q_P_name).mpr
        ⟨∅, hG.one_mem, hτtMem⟩
  obtain ⟨τ₀, hτ₀B, hr₀Eq⟩ := Qγ.B_full r₀ hr₀P τ_mix hτmM hτmName hr₀MixMem
  have hτ₀M := hTrans Qγ.B_mem hτ₀B
  have hr₀τ₀Mem : ForcesMem Pγ r₀ τ₀ Qγ.qP := by
    rw [forcesMem_iff_forall_generic M Pγ hr₀P hτ₀M Qγ.Q_P_mem (Qγ.B_names τ₀ hτ₀B) Qγ.Q_P_name]
    intro G hG hr₀G
    rw [(truth_eq hG hτ₀M hτmM (Qγ.B_names τ₀ hτ₀B) hτmName).mpr ⟨r₀, hr₀G, hr₀Eq⟩]
    exact (truth_mem hG hτmM Qγ.Q_P_mem hτmName Qγ.Q_P_name).mpr ⟨r₀, hr₀G, hr₀MixMem⟩
  -- Helper: evaluate `τ₀` in any `G ∋ r₀`!
  have hEvalτ₀ : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric Pγ G), r₀ ∈ G →
      let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G }
      (γ ∈ dom (val Gβ p_dot) → val G τ₀ = val G (apply (val Gβ p_dot) γ)) ∧
      (γ ∉ dom (val Gβ p_dot) → val G τ₀ = val G τ_top) := by
    intro G hG hr₀G
    let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G }
    have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hγIn hβγ hG
    have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hr₀G
    obtain ⟨_, σ, hσB, ⟨s, hsP, haEqS, hCase⟩, haEq⟩ := hASpec a haA
    have haP := hG.subset haG
    have haβGβ : restrict a β ∈ Gβ :=
      ⟨csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM haP,
        hG.upward haG (csIterP_mono spec hβM hγM hβγ
          (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM haP))
          (csIter_le_restrict_self spec hβ hγIn hβγ haP)⟩
    have hsEq : val Gβ p_dot = s :=
      ((truth_eq hGβ hpM (check_mem h0M (hTrans Pγ1.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨restrict a β, haβGβ, haEqS⟩).trans (val_check h0Gβ s)
    have hValEq : val G τ₀ = val G σ :=
      ((truth_eq hG hτ₀M hτmM (Qγ.B_names τ₀ hτ₀B) hτmName).mpr ⟨r₀, hr₀G, hr₀Eq⟩).trans
        ((truth_eq hG hτmM (hTrans Qγ.B_mem hσB) hτmName (Qγ.B_names σ hσB)).mpr ⟨a, haG, haEq⟩)
    dsimp only; rw [hsEq, hValEq]
    rcases hCase with ⟨hγσ, _⟩ | ⟨hNo, rfl⟩
    · have hsFn := ((mem_csIterP spec hγ1In).mp hsP).2.1
      exact ⟨fun _ => by rw [apply_eq_of_mem hsFn hγσ],
        fun hNot => (hNot (mem_dom.mpr ⟨σ, hγσ⟩)).elim⟩
    · exact ⟨fun hIn => by
        obtain ⟨v, hγv⟩ := mem_dom.mp hIn; exact (hNo v (mem_ran.mpr ⟨γ, hγv⟩) hγv).elim,
        fun _ => rfl⟩
  refine ⟨τ₀, hτ₀B, hr₀τ₀Mem, fun G hG hr₀G => ?_, fun G hG hr₀G hγd => (hEvalτ₀ G hG hr₀G).1 hγd⟩
  let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G }
  have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hγIn hβγ hG
  obtain ⟨hPγN, _, _⟩ :=
    csIter_reflect_stage spec hθM hθReg hγ1In hPowγ1H hEl hPγ1N hLeγ1N hγIn hγSub hγN
  have hr₀βGen : IsNGenericIn M.carrier Pβ N (restrict r₀ β) :=
    csIter_restrict_isNGeneric spec hθM hθReg hEl hγIn hβ hβγ hPγN hβN hr₀P hr₀Gen
  have hr₀βGβ : restrict r₀ β ∈ Gβ :=
    ⟨csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM hr₀P,
      hG.upward hr₀G (csIterP_mono spec hβM hγM hβγ
        (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM hr₀P))
        (csIter_le_restrict_self spec hβ hγIn hβγ hr₀P)⟩
  have hsN : val Gβ p_dot ∈ N := eval_mem_submodel_of_generic M Pβ hθM hθReg hWθ hPowβH hEl
    hPβN hLeβN hPγ1N hpN hpName hr₀βGen hGβ hr₀βGβ (hr₀Force G hG hr₀G).1
  by_cases hγd : γ ∈ dom (val Gβ p_dot)
  · rw [(hEvalτ₀ G hG hr₀G).1 hγd]
    have hsP := (hr₀Force G hG hr₀G).1
    have hsFn := ((mem_csIterP spec hγ1In).mp hsP).2.1
    have hAppB := (((mem_csIterP spec hγ1In).mp hsP).2.2.2.2 γ (ZFSet.mem_insert _ _) hγd).1
    have hAppN : apply (val Gβ p_dot) γ ∈ N :=
      elemSubmodel_apply_mem hθM hθReg hEl.2.2 hsN hγN hsFn hγd
    exact (mem_genericSubmodel_iff Pγ hG.one_mem).mpr ⟨apply (val Gβ p_dot) γ, hAppN,
      Qγ.B_names _ hAppB, rfl⟩
  · rw [(hEvalτ₀ G hG hr₀G).2 hγd]
    exact (mem_genericSubmodel_iff Pγ hG.one_mem).mpr ⟨τ_top, hτtN, Qγ.B_names _ hτtB, rfl⟩

/-- Transfer `(N, twoStepPoset M P_γ Q_γ)`-genericity of `(r₀, τ)` to `(N, P_{γ+1})`-genericity
of `insert (γ, τ) r₀`. -/
theorem csIter_succ_isNGeneric_of_twoStep {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {θ N γ r₀ τ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hγ : γ ∈ κ) (hγ1In : insert γ γ ∈ insert κ κ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hγN : γ ∈ N)
    (h2PN : twoStepP M (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ))
      (csIterStageQ M spec hγ) ∈ N)
    (hPairMem : ZFSet.pair r₀ τ ∈ twoStepP M
      (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) (csIterStageQ M spec hγ))
    (hr₀τGen : IsNGenericIn M.carrier
      (twoStepPoset M (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) (csIterStageQ M spec hγ))
      N (ZFSet.pair r₀ τ)) :
    IsNGenericIn M.carrier (csIterPoset M spec hγ1In) N (insert (ZFSet.pair γ τ) r₀) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγ
  have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  have hγ1M : insert γ γ ∈ M.carrier := TransitiveModel.insert_mem hγM hγM
  let Pγ := csIterPoset M spec hγIn
  let Pγ1 := csIterPoset M spec hγ1In
  let Qγ := csIterStageQ M spec hγ
  obtain ⟨hrP, hrRestrγ, hrAppγ⟩ := csIter_succ_insert spec hγ hγ1In hPairMem
  refine ⟨hrP, fun D hDN hDSub hDDense w hwLe => ?_⟩
  let D₂ := ZFSet.sep (fun z => ∃ u σ, z = ZFSet.pair u σ ∧
      insert (ZFSet.pair γ σ) u ∈ D) (twoStepP M Pγ Qγ)
  have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDN)).1
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u σ, ρ 0 = ZFSet.pair u σ ∧ ∃ p ∈ ρ 2,
        (∀ x ∈ p, x = ZFSet.pair (ρ 1) σ ∨ x ∈ u) ∧
        ZFSet.pair (ρ 1) σ ∈ p ∧ ∀ x ∈ u, x ∈ p) :=
    PureDelta0.bex_pair 0 (PureDelta0.bex 4
      ((PureDelta0.ball 0 ((PureDelta0.isPair 5 2 0).or (PureDelta0.mem 0 3))).and
        ((PureDelta0.pair_mem 4 1 0).and (PureDelta0.ball 2 (PureDelta0.mem 0 1)))))
  have hD₂M : D₂ ∈ M.carrier := by
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [γ, D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact hγM; exact hDM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun u => exists_congr fun σ => and_congr_right fun _ => ?_
      constructor
      · rintro ⟨p, hpD, h1, h2, h3⟩
        have hpEq : p = insert (ZFSet.pair γ σ) u := by
          ext x; rw [ZFSet.mem_insert_iff]
          exact ⟨h1 x, fun hx => hx.elim (fun h => h ▸ h2) (h3 x)⟩
        rwa [← hpEq]
      · intro hIn
        exact ⟨insert (ZFSet.pair γ σ) u, hIn, fun x hx => ZFSet.mem_insert_iff.mp hx,
          ZFSet.mem_insert _ _, fun x hx => ZFSet.mem_insert_of_mem _ hx⟩)
      (twoStepP_mem M Pγ Qγ)
  have hD₂H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD₂M (hEl.2.2.1 h2PN) ZFSet.sep_subset
  have hD₂N : D₂ ∈ N := by
    obtain ⟨φD₂, _, hφD₂⟩ := hRaw
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := φD₂) (ρ := fun | 0 => γ | _ => D)
      (fun i => by cases i <;> [exact hγN; exact hDN]) h2PN hD₂H ZFSet.sep_subset fun z hz2 => ?_
    rw [ZFSet.mem_sep, and_iff_right hz2,
      hφD₂ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        (fun i => by rcases i with _ | _ | _ <;>
          [exact hHTrans _ (hEl.2.2.1 h2PN) hz2; exact hEl.2.2.1 hγN; exact hEl.2.2.1 hDN])]
    simp only [envCons_zero, envCons_succ]
    refine exists_congr fun u => exists_congr fun σ => and_congr_right fun _ => ?_
    constructor
    · intro hIn
      exact ⟨insert (ZFSet.pair γ σ) u, hIn, fun x hx => ZFSet.mem_insert_iff.mp hx,
        ZFSet.mem_insert _ _, fun x hx => ZFSet.mem_insert_of_mem _ hx⟩
    · rintro ⟨p, hpD, h1, h2, h3⟩
      have hpEq : p = insert (ZFSet.pair γ σ) u := by
        ext x; rw [ZFSet.mem_insert_iff]
        exact ⟨h1 x, fun hx => hx.elim (fun h => h ▸ h2) (h3 x)⟩
      rwa [← hpEq]
  have hD₂Dense : (twoStepPoset M Pγ Qγ).IsDense D₂ := fun z hz2 => by
    obtain ⟨u, _, σ, _, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.sep_subset (show z ∈ twoStepP M Pγ Qγ from hz2))
    obtain ⟨hpP, hpR, hpA⟩ := csIter_succ_insert spec hγ hγ1In hz2
    obtain ⟨d, hdD, hdp⟩ := hDDense _ hpP
    have hdP := hDSub hdD; have hdS := (mem_csIterP spec hγ1In).mp hdP
    have hγd : γ ∈ dom d := ((csIterPoset_le_iff spec hγ1In).mp hdp).2.2.1
      (mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩)
    have hdEq : insert (ZFSet.pair γ (apply d γ)) (restrict d γ) = d := by
      ext x; rw [ZFSet.mem_insert_iff, mem_restrict]
      constructor
      · rintro (rfl | ⟨hxd, _⟩)
        · exact pair_apply_mem hdS.2.1 hγd
        · exact hxd
      · intro hxd
        obtain ⟨δ, v, rfl⟩ := hdS.2.1.1 x hxd
        rcases ZFSet.mem_insert_iff.mp (hdS.2.2.1 (mem_dom.mpr ⟨v, hxd⟩)) with rfl | hδγ
        · exact Or.inl (by rw [apply_eq_of_mem hdS.2.1 hxd])
        · exact Or.inr ⟨hxd, δ, hδγ, v, rfl⟩
    have hd2 : ZFSet.pair (restrict d γ) (apply d γ) ∈ twoStepP M Pγ Qγ :=
      mem_twoStepP.mpr ⟨csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hdP,
        (hdS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγd).1, (hdS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγd).2⟩
    have hdLe2 : (twoStepPoset M Pγ Qγ).Le (ZFSet.pair (restrict d γ) (apply d γ))
        (ZFSet.pair u σ) := by
      refine twoStepPoset_le_iff.mpr ⟨hd2, hz2, hpR ▸ csIter_le_restrict spec hγIn hγ1In hdp, ?_⟩
      have h1 := ((csIterPoset_le_iff spec hγ1In).mp hdp).2.2.2 γ (ZFSet.mem_insert _ _)
        (mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩)
      dsimp only at h1; rwa [hpA] at h1
    exact ⟨ZFSet.pair (restrict d γ) (apply d γ),
      ZFSet.mem_sep.mpr ⟨hd2, restrict d γ, apply d γ, rfl, hdEq.symm ▸ hdD⟩, hdLe2⟩
  have hwP := hwLe.mem_left; have hwS := (mem_csIterP spec hγ1In).mp hwP
  have hγw : γ ∈ dom w := ((csIterPoset_le_iff spec hγ1In).mp hwLe).2.2.1
    (mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩)
  have hw2 : ZFSet.pair (restrict w γ) (apply w γ) ∈ twoStepP M Pγ Qγ :=
    mem_twoStepP.mpr ⟨csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hwP,
      (hwS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγw).1, (hwS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγw).2⟩
  have hwLe2 : (twoStepPoset M Pγ Qγ).Le (ZFSet.pair (restrict w γ) (apply w γ))
      (ZFSet.pair r₀ τ) := by
    refine twoStepPoset_le_iff.mpr ⟨hw2, hPairMem,
      hrRestrγ ▸ csIter_le_restrict spec hγIn hγ1In hwLe, ?_⟩
    have h1 := ((csIterPoset_le_iff spec hγ1In).mp hwLe).2.2.2 γ (ZFSet.mem_insert _ _)
      (mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩)
    dsimp only at h1; rwa [hrAppγ] at h1
  obtain ⟨z, hzInt, v2, hv2P, hv2w, hv2z⟩ := hr₀τGen.2 D₂ hD₂N ZFSet.sep_subset hD₂Dense _ hwLe2
  obtain ⟨hzD₂, hzN⟩ := ZFSet.mem_inter.mp hzInt
  obtain ⟨hz2, u, σ, rfl, huσD⟩ := ZFSet.mem_sep.mp hzD₂
  obtain ⟨v, _, ρ, _, rfl⟩ :=
    ZFSet.mem_prod.mp (ZFSet.sep_subset (show v2 ∈ twoStepP M Pγ Qγ from hv2P))
  obtain ⟨huN, hσN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl.2.2 hzN
  have huσN : insert (ZFSet.pair γ σ) u ∈ N :=
    elemSubmodel_insert_mem hθM hθReg hWθ hEl.2.2
      (elemSubmodel_pair_mem hθM hθReg hWθ hEl.2.2 hγN hσN) huN
  obtain ⟨hvP, hvR, hvA⟩ := csIter_succ_insert spec hγ hγ1In hv2P
  have hInsLe : ∀ {x : ZFSet.{u}}, x ∈ Pγ1.P → γ ∈ dom x →
      (twoStepPoset M Pγ Qγ).Le (ZFSet.pair v ρ) (ZFSet.pair (restrict x γ) (apply x γ)) →
      Pγ1.Le (insert (ZFSet.pair γ ρ) v) x := fun {x} hxP hγx hLe2 => by
    obtain ⟨_, _, hvx, hρx⟩ := twoStepPoset_le_iff.mp hLe2
    have hxS := (mem_csIterP spec hγ1In).mp hxP; have hvS := (mem_csIterP spec hγ1In).mp hvP
    refine (csIterPoset_le_iff spec hγ1In).mpr ⟨hvP, hxP, fun δ hδx => ?_, fun δ hδ1 hδx => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp (hxS.2.2.1 hδx) with rfl | hδγ
      · exact mem_dom.mpr ⟨ρ, ZFSet.mem_insert _ _⟩
      · have hδR : δ ∈ dom (restrict x γ) := by
          obtain ⟨valδ, hδv⟩ := mem_dom.mp hδx
          exact mem_dom.mpr ⟨valδ, mem_restrict.mpr ⟨hδv, δ, hδγ, valδ, rfl⟩⟩
        obtain ⟨valδ, hδv⟩ := mem_dom.mp (((csIterPoset_le_iff spec hγIn).mp hvx).2.2.1 hδR)
        exact mem_dom.mpr ⟨valδ, ZFSet.mem_insert_of_mem _ hδv⟩
    · rcases ZFSet.mem_insert_iff.mp hδ1 with rfl | hδγ
      · dsimp only; rw [hvR, hvA]; exact hρx
      · have hδR : δ ∈ dom (restrict x γ) := by
          obtain ⟨valδ, hδv⟩ := mem_dom.mp hδx
          exact mem_dom.mpr ⟨valδ, mem_restrict.mpr ⟨hδv, δ, hδγ, valδ, rfl⟩⟩
        have h1 := ((csIterPoset_le_iff spec hγIn).mp hvx).2.2.2 δ hδγ hδR
        have hAppV : apply (insert (ZFSet.pair γ ρ) v) δ = apply v δ :=
          apply_eq_of_mem hvS.2.1 (ZFSet.mem_insert_of_mem _ (pair_apply_mem
            ((mem_csIterP spec hγIn).mp (mem_twoStepP.mp hv2P).1).2.1
            (((csIterPoset_le_iff spec hγIn).mp hvx).2.2.1 hδR)))
        have hAppX : apply (restrict x γ) δ = apply x δ :=
          apply_eq_of_mem ((mem_csIterP spec hγIn).mp
            (csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hxP)).2.1
            (mem_restrict.mpr ⟨pair_apply_mem hxS.2.1 hδx, δ, hδγ, apply x δ, rfl⟩)
        dsimp only at h1 ⊢
        rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hγ).isTransitive δ hδγ), hvR, hAppV]
        rwa [hAppX] at h1
  obtain ⟨huσP, huσR, huσA⟩ := csIter_succ_insert spec hγ hγ1In hz2
  exact ⟨insert (ZFSet.pair γ σ) u, ZFSet.mem_inter.mpr ⟨huσD, huσN⟩,
    insert (ZFSet.pair γ ρ) v, hvP, hInsLe hwP hγw hv2w,
    hInsLe huσP (mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩) (by rwa [huσR, huσA])⟩

/-- If `CSIterAllProper M spec` and `CSIterShelahIH M spec γ`, then `CSIterShelahIH M spec (γ +
1)`. -/
theorem csIter_shelah_succ_step {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hAllProp : CSIterAllProper M spec) {γ : ZFSet.{u}} (hγ : γ ∈ κ)
    (hγ1In : insert γ γ ∈ insert κ κ)
    (hIH : CSIterShelahIH M spec (ZFSet.mem_insert_of_mem κ hγ)) :
    CSIterShelahIH M spec hγ1In := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγ
  have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  have hγ1M : insert γ γ ∈ M.carrier := TransitiveModel.insert_mem hγM hγM
  have hγSub : γ ⊆ insert γ γ := fun x hx => ZFSet.mem_insert_of_mem γ hx
  let Pγ := csIterPoset M spec hγIn
  let Pγ1 := csIterPoset M spec hγ1In
  let Qγ := csIterStageQ M spec hγ
  intro θ N β q p_dot hθM hθReg h1θ hPowγ1H hEl hPγ1N hLeγ1N hβ hβSub hβN hqP hqGen hpN hpName hFM
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  by_cases hβEq : β = insert γ γ
  · subst hβEq
    have hqRestr : restrict q (insert γ γ) = q := by
      have hqS := (mem_csIterP spec hγ1In).mp hqP
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hz
        exact ⟨hz, δ, hqS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
    exact ⟨q, hqP, hqRestr, hqGen, fun δ hδ hδNot => (hδNot hδ).elim⟩
  have hβγ : β ⊆ γ := fun x hx => by
    have hx1 := hβSub hx
    rcases ZFSet.mem_insert_iff.mp hx1 with hEq | hxγ
    · exfalso; apply hβEq
      ext z; refine ⟨fun hz => hβSub hz, fun hz => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with hEqZ | hzγ
      · exact hEqZ.symm ▸ hEq ▸ hx
      · exact (csIter_isOrdinal spec hβ).isTransitive γ (hEq ▸ hx) hzγ
    · exact hxγ
  have hγ1N : insert γ γ ∈ N := csIter_reflect_ord spec hθM hθReg hWθ hEl hγ1In hPγ1N
  have hγN : γ ∈ N := by
    obtain ⟨φPred, _, hφPred⟩ := (PureDelta0.mem 0 1).and
      ((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        (PureDelta0.ball 0 (PureDelta0.mem 0 2)))
    have hγH := hHTrans _ (hEl.2.2.1 hγ1N) (ZFSet.mem_insert γ γ)
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φPred) (ρ := fun _ => insert γ γ)
      (fun _ => hγ1N) hγH fun x hxH => ?_
    rw [hφPred { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by cases i <;> [exact hxH; exact hEl.2.2.1 hγ1N])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨hxIn, h1, _⟩
      rcases ZFSet.mem_insert_iff.mp hxIn with hEq | hxγ
      · exact hEq
      · exfalso
        rcases h1 γ (ZFSet.mem_insert γ γ) with hEq | hγx
        · exact ZFSet.mem_irrefl γ (hEq ▸ hxγ)
        · exact ZFSet.mem_irrefl γ ((spec.κ_ord.mem hγ).isTransitive x hxγ hγx)
    · rintro rfl
      exact ⟨ZFSet.mem_insert x x, fun z hz => ZFSet.mem_insert_iff.mp hz,
        fun z hz => ZFSet.mem_insert_of_mem x hz⟩
  obtain ⟨hPγN, hLeγN, hPowγH⟩ :=
    csIter_reflect_stage spec hθM hθReg hγ1In hPowγ1H hEl hPγ1N hLeγ1N hγIn hγSub hγN
  obtain ⟨h2PN, h2LeN, hPow2H⟩ := csIter_reflect_twoStep spec hθM hθReg hWθ hγ1In hPowγ1H hEl
    hPγ1N hLeγ1N (ZFSet.mem_insert γ γ) hγN
  obtain ⟨p_dot', hp'N, hp'Name, hp'Val⟩ := csIter_restrict_name_in_submodel spec hθM hθReg hWθ
    hγ1In hPowγ1H hEl hPγ1N hLeγ1N hβ hβSub hβN hγN hpN hpName
  have hFM' : CSIterForcesMemP M spec hβ hγIn q p_dot' := fun G hG hqG => by
    obtain ⟨hvP, hvR⟩ := hFM G hG hqG
    rw [hp'Val G hG hvP, restrict_restrict_of_subset hβγ]
    exact ⟨csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hvP, hvR⟩
  obtain ⟨r₀, hr₀P, hr₀R, hr₀Gen, hr₀CL⟩ := hIH hθM hθReg h1θ hPowγH hEl hPγN hLeγN hβ hβγ hβN
    hqP hqGen hp'N hp'Name hFM'
  have hr₀Force : ∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G →
      let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
      val Gβ p_dot ∈ Pγ1.P ∧ restrict (val Gβ p_dot) γ ∈ G := by
    intro G hG hr₀G
    let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
    have hGβ : IsGeneric (csIterPoset M spec hβ) Gβ := csIter_generic_restrict spec hβ hγIn hβγ hG
    have hqGβ : q ∈ Gβ := ⟨hqP, hr₀R ▸ hG.upward hr₀G
      (csIterP_mono spec (csIter_mem_M spec hβ) hγM hβγ
        (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) (csIter_mem_M spec hβ) hγM hr₀P))
      (csIter_le_restrict_self spec hβ hγIn hβγ hr₀P)⟩
    have hvP := (hFM Gβ hGβ hqGβ).1
    have hv'G := csIter_forces_mem_G_of_coord_le spec hβ hγIn hβγ hr₀P
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp'N)).1 hp'Name
      (hr₀R.symm ▸ hFM') hr₀CL hG hr₀G
    rw [hp'Val Gβ hGβ hvP] at hv'G
    exact ⟨hvP, hv'G⟩
  obtain ⟨τ₀, hτ₀B, hr₀τ₀Mem, hτ₀NG, hτ₀Eq⟩ := csIter_succ_coord_name spec hθM hθReg hWθ hγ hγ1In
    hPowγ1H hEl hPγ1N hLeγ1N hγN hβ hβγ hβN hr₀P hr₀Gen hpN hpName hr₀Force
  obtain ⟨τ, hτB, hr₀τMem, hr₀τLe, _, hr₀τGen⟩ := twoStep_exists_generic_coord M Pγ Qγ hθM hθReg
    h1θ hPow2H hEl h2PN h2LeN hPγN hLeγN (csIter_isProper_of_shelahIH spec hγIn hIH)
    hr₀P hr₀Gen hτ₀B hτ₀NG hr₀τ₀Mem (fun G hG _ => hAllProp γ hγ G hG)
  have hPairMem : ZFSet.pair r₀ τ ∈ twoStepP M Pγ Qγ := mem_twoStepP.mpr ⟨hr₀P, hτB, hr₀τMem⟩
  obtain ⟨hrP, hrRestrγ, hrAppγ⟩ := csIter_succ_insert spec hγ hγ1In hPairMem
  let r := insert (ZFSet.pair γ τ) r₀
  have hrRestrβ : restrict r β = q := by rw [← restrict_restrict_of_subset hβγ, hrRestrγ, hr₀R]
  have hrGen : IsNGenericIn M.carrier Pγ1 N r :=
    csIter_succ_isNGeneric_of_twoStep spec hθM hθReg hWθ hγ hγ1In hEl hγN h2PN hPairMem hr₀τGen
  have hrCL : CSIterCoordLe M spec hβ hγ1In r p_dot := by
    intro δ hδ1 hδβ; dsimp only; intro K hK hrδK hδd
    rcases ZFSet.mem_insert_iff.mp hδ1 with hEq | hδγ
    · subst δ; rw [hrRestrγ] at hrδK
      have hrγIn : γ ∈ dom r := mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩
      refine ⟨hrγIn, ?_⟩
      rw [hrAppγ, ← hτ₀Eq K hK hrδK hδd]
      change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
      rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
      exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hτB) (hTrans Qγ.B_mem hτ₀B))
        Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names τ hτB) (Qγ.B_names τ₀ hτ₀B))
        Qγ.Q_le_name).mpr ⟨r₀, hrδK, hr₀τLe⟩
    · have hδSub : δ ⊆ γ := (spec.κ_ord.mem hγ).isTransitive δ hδγ
      have hrδEq : restrict r δ = restrict r₀ δ := by
        rw [← restrict_restrict_of_subset hδSub, hrRestrγ]
      rw [hrδEq] at hrδK
      have hβSubδ : β ⊆ δ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec hβ)
          ((spec.κ_ord.mem hγ).mem hδγ) with h | rfl | h
        · exact ((spec.κ_ord.mem hγ).mem hδγ).isTransitive β h
        · exact fun _ hx => hx
        · exact (hδβ h).elim
      let Kβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ K }
      have hKβ : IsGeneric (csIterPoset M spec hβ) Kβ := csIter_generic_restrict spec hβ _ hβSubδ hK
      have hqKβ : q ∈ Kβ := by
        have hr₀δR : restrict (restrict r₀ δ) β = q := by
          rw [restrict_restrict_of_subset hβSubδ, hr₀R]
        exact ⟨hqP, hr₀δR ▸ hK.upward hrδK (csIterP_mono spec (csIter_mem_M spec hβ)
          (hTrans hγM hδγ) hβSubδ (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ)
            (csIter_mem_M spec hβ) (hTrans hγM hδγ) (hK.subset hrδK)))
          (csIter_le_restrict_self spec hβ _ hβSubδ (hK.subset hrδK))⟩
      have hvP := (hFM Kβ hKβ hqKβ).1
      have hδd' : δ ∈ dom (val Kβ p_dot') := by
        rw [hp'Val Kβ hKβ hvP]
        obtain ⟨valδ, hδv⟩ := mem_dom.mp hδd
        exact mem_dom.mpr ⟨valδ, mem_restrict.mpr ⟨hδv, δ, hδγ, valδ, rfl⟩⟩
      obtain ⟨hδr₀, hLeδ⟩ := hr₀CL δ hδγ hδβ K hK hrδK hδd'
      have hAppR : apply r δ = apply r₀ δ := apply_eq_of_mem ((mem_csIterP spec hγ1In).mp hrP).2.1
        (ZFSet.mem_insert_of_mem _ (pair_apply_mem ((mem_csIterP spec hγIn).mp hr₀P).2.1 hδr₀))
      have hAppV : apply (val Kβ p_dot') δ = apply (val Kβ p_dot) δ := by
        rw [hp'Val Kβ hKβ hvP]
        exact apply_eq_of_mem ((mem_csIterP spec hγIn).mp
          (csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hvP)).2.1
          (mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP spec hγ1In).mp hvP).2.1 hδd,
            δ, hδγ, apply (val Kβ p_dot) δ, rfl⟩)
      refine ⟨by obtain ⟨v, hv⟩ := mem_dom.mp hδr₀
                 exact mem_dom.mpr ⟨v, ZFSet.mem_insert_of_mem _ hv⟩, ?_⟩
      rw [hAppR, ← hAppV]; exact hLeδ
  exact ⟨r, hrP, hrRestrβ, hrGen, hrCL⟩

end ShelahPreservation

end TopologyByExample.Forcing
