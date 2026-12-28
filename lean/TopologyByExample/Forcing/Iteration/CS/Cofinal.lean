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
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# A cofinal sequence of a limit stage

The relations in the extension property are equivalent to statements which quantify only over the
model. For a limit stage `α` and a countable elementary submodel `N` there is in the model an
increasing sequence in `N ∩ α` which is cofinal in `N ∩ α`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ShelahPreservation

/-- Two-variable definability of `IsName P τ` inside `M`. -/
theorem definable2_isName {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M (fun P τ => IsName P τ) := by
  have hTrans := TransitiveModel.trans (M := M)
  -- `0=S, 1=P, 2=τ`: `IsNameSet (ρ 1) (ρ 0)`
  have hNS : Delta0Pred M (fun ρ => IsNameSet (ρ 1) (ρ 0)) :=
    (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0
      (Delta0Pred.bex hTrans 2 (Delta0Pred.bex hTrans 4
        (Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, IsNameSet]
  exact (DefinablePred.ex ((DefinablePred.mem TransitiveModel.nonempty 2 0).and
    hNS.toDefinable)).of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨S, _, hτS, hS⟩ => hS.isName hτS, fun h => h.exists_nameSet_mem (hρ 0) (hρ 1)⟩

/-- `r' ∈ P_{β'}` forces `p_next ∈ D` and `p_next ≤_α p_dot`. -/
def CSIterForcesDenseLe (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β β' α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (D r' p_dot p_next : ZFSet.{u}) : Prop :=
  ∀ (G' : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ') G' → r' ∈ G' →
    let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G' }
    val G' p_next ∈ D ∧ (csIterPoset M spec hα).Le (val G' p_next) (val Gβ p_dot)

/-- Uniform internal characterization of `CSIterForcesMemP` (quantifying only over `M`). -/
theorem csIterForcesMemP_iff_uniform {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α q p_dot : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (hqP : q ∈ (csIterPoset M spec hβ).P) (hpM : p_dot ∈ M.carrier)
    (hpName : IsName (csIterPoset M spec hβ).P p_dot) :
    CSIterForcesMemP M spec hβ hα q p_dot ↔
    ∀ w ∈ (csIterPoset M spec hβ).P, (csIterPoset M spec hβ).Le w q →
      ∃ u ∈ (csIterPoset M spec hβ).P, (csIterPoset M spec hβ).Le u w ∧
        ∃ s ∈ (csIterPoset M spec hα).P,
          (csIterPoset M spec hβ).Le u (restrict s β) ∧
          UniformForcesEq M.carrier (csIterPoset M spec hβ).P (csIterPoset M spec hβ).le
            u p_dot (check ∅ s) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let Pβ := csIterPoset M spec hβ
  let Pα := csIterPoset M spec hα
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ
  constructor
  · intro hFM w hwP hwq
    obtain ⟨G, hG, hwG⟩ := exists_generic M Pβ hwP
    have hqG : q ∈ G := hG.upward hwG hqP hwq
    obtain ⟨hsP, hsRG⟩ := hFM G hG hqG
    let s := val G p_dot
    have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
    obtain ⟨u₁, hu₁G, hu₁Eq⟩ := (truth_eq hG hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
      (isName_check Pβ.one_mem_P s)).mp (val_check h0G s).symm
    obtain ⟨u₂, hu₂G, hu₂w, hu₂1⟩ := hG.directed hwG hu₁G
    obtain ⟨u, huG, hu2, hus⟩ := hG.directed hu₂G hsRG
    refine ⟨u, hG.subset huG, hu2.trans hu₂w, s, hsP, hus, ?_⟩
    exact (uniformForcesEq_iff_forcesEq Pβ (hTrans Pβ.P_mem (hG.subset huG)) hpM
      (check_mem h0M (hTrans Pα.P_mem hsP))).mpr (hu₁Eq.mono (hu2.trans hu₂1))
  · intro hU G hG hqG
    let E := ZFSet.sep (fun u => ∃ s ∈ Pα.P, Pβ.Le u (restrict s β) ∧
        ForcesEq Pβ u p_dot (check ∅ s)) Pβ.P
    have hEM : E ∈ M.carrier := by
      have hCkDef := definable2_check (M := M.carrier) h0M
      have hFEq := definable3_forcesEq Pβ
      have hFEqP : Definable2 M.carrier (fun u s => ForcesEq Pβ u p_dot (check ∅ s)) :=
        (DefinablePred.ex ((hCkDef.reindex (fun | 0 => 2 | _ => 0)).and
          (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
            (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
            fun hF => ⟨check ∅ (ρ 1), check_mem h0M (hρ 1), rfl, hF⟩⟩
      have hLeR : Definable2 M.carrier (fun u s => Pβ.Le u (restrict s β)) :=
        (DefinablePred.ex ((((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
            (fun | 0 => 0 | _ => 2)).and (Pβ.delta0_le 1 0).toDefinable)).of_iff fun ρ hρ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
            fun hLe => ⟨restrict (ρ 1) β, restrict_mem (hρ 1) hβM, rfl, hLe⟩⟩
      exact TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans Pα.P_mem
          ((hLeR.reindex (fun | 0 => 1 | _ => 0)).and
            (hFEqP.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]) Pβ.P_mem
    have hEDense : Pβ.IsDenseBelow q E := fun w hwP hwq => by
      obtain ⟨u, huP, huw, s, hsP, hus, hUF⟩ := hU w hwP hwq
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, s, hsP, hus,
        (uniformForcesEq_iff_forcesEq Pβ (hTrans Pβ.P_mem huP) hpM
          (check_mem h0M (hTrans Pα.P_mem hsP))).mp hUF⟩,
        huw⟩
    obtain ⟨u, huG, huE, _⟩ := hG.meets_denseBelow hqG hEM hEDense
    obtain ⟨_, s, hsP, hus, huEq⟩ := ZFSet.mem_sep.mp huE
    have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
    have hsEq : val G p_dot = s :=
      ((truth_eq hG hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨u, huG, huEq⟩).trans (val_check h0G s)
    rw [hsEq]
    exact ⟨hsP, hG.upward huG hus.mem_right hus⟩

/-- Uniform internal characterization of `CSIterCoordLe` (quantifying only over `M`). -/
theorem csIterCoordLe_iff_uniform {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α r p_dot : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (_hβα : β ⊆ α)
    (hrP : r ∈ (csIterPoset M spec hα).P) (hpM : p_dot ∈ M.carrier)
    (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hFM : CSIterForcesMemP M spec hβ hα (restrict r β) p_dot) :
    CSIterCoordLe M spec hβ hα r p_dot ↔
    ∀ s ∈ (csIterPoset M spec hα).P, ∀ w ∈ (csIterPoset M spec hβ).P,
      (csIterPoset M spec hβ).Le w (restrict r β) →
      UniformForcesEq M.carrier (csIterPoset M spec hβ).P (csIterPoset M spec hβ).le
        w p_dot (check ∅ s) →
      ∀ (γ : ZFSet.{u}) (hγα : γ ∈ α), γ ∉ β → ∀ vs ∈ ran s, ZFSet.pair γ vs ∈ s →
        ∃ vr ∈ ran r, ZFSet.pair γ vr ∈ r ∧
          let hγκ := csIter_subset_kappa spec hα hγα
          let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)
          ∀ u ∈ Pγ.P, Pγ.Le u (restrict r γ) →
            (csIterPoset M spec hβ).Le (restrict u β) w →
            UniformForcesMem M.carrier Pγ.P Pγ.le u (opairName ∅ vr vs)
              (csIterStageQ M spec hγκ).qLe := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let Pβ := csIterPoset M spec hβ
  let Pα := csIterPoset M spec hα
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ; have hαM := csIter_mem_M spec hα
  have hβOrd := csIter_isOrdinal spec hβ; have hαOrd := csIter_isOrdinal spec hα
  constructor
  · intro hCL s hsP w hwP hwr hUw γ hγα hγβ vs _ hγvs
    have hγκ := csIter_subset_kappa spec hα hγα
    have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
    have hγOrd := spec.κ_ord.mem hγκ
    have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
    have hβSubγ : β ⊆ γ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with h | rfl | h
      · exact hγOrd.isTransitive β h
      · exact fun _ hx => hx
      · exact (hγβ h).elim
    let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
    have hrγP : restrict r γ ∈ Pγ.P := csIterP_restrict_mem spec hγOrd hγM hαM hrP
    have hwEq : ForcesEq Pβ w p_dot (check ∅ s) :=
      (uniformForcesEq_iff_forcesEq Pβ (hTrans Pβ.P_mem hwP) hpM
        (check_mem h0M (hTrans Pα.P_mem hsP))).mp hUw
    have hwrγ : Pβ.Le w (restrict (restrict r γ) β) := by
      rw [restrict_restrict_of_subset hβSubγ]; exact hwr
    obtain ⟨hcatP, hcatR, hcatLe, _⟩ := csIterConcat_props spec hβ hγIn hβSubγ hwP hrγP hwrγ
    obtain ⟨K₀, hK₀, hcatK₀⟩ := exists_generic M Pγ hcatP
    have hK₀β : IsGeneric Pβ { p | p ∈ Pβ.P ∧ p ∈ K₀ } :=
      csIter_generic_restrict spec hβ hγIn hβSubγ hK₀
    have hwK₀β : w ∈ { p | p ∈ Pβ.P ∧ p ∈ K₀ } :=
      ⟨hwP, hcatR ▸ hK₀.upward hcatK₀ (csIterP_mono spec hβM hγM hβSubγ
        (csIterP_restrict_mem spec hβOrd hβM hγM hcatP))
        (csIter_le_restrict_self spec hβ hγIn hβSubγ hcatP)⟩
    have hsVal₀ : val { p | p ∈ Pβ.P ∧ p ∈ K₀ } p_dot = s :=
      ((truth_eq hK₀β hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨w, hwK₀β, hwEq⟩).trans
        (val_check (show (∅ : ZFSet.{u}) ∈ _ from hK₀β.one_mem) s)
    have hγr : γ ∈ dom r :=
      (hCL γ hγα hγβ K₀ hK₀ (hK₀.upward hcatK₀ hrγP hcatLe)
        (hsVal₀.symm ▸ mem_dom.mpr ⟨vs, hγvs⟩)).1
    have hrS := (mem_csIterP spec hα).mp hrP
    have hsS := (mem_csIterP spec hα).mp hsP
    have hPairR := pair_apply_mem hrS.2.1 hγr
    have hAppS : apply s γ = vs := apply_eq_of_mem hsS.2.1 hγvs
    refine ⟨apply r γ, mem_ran.mpr ⟨γ, hPairR⟩, hPairR, fun u huP hur huβw => ?_⟩
    have hvrB := (hrS.2.2.2.2 γ hγα hγr).1
    have hvsB : vs ∈ Qγ.B := hAppS ▸ (hsS.2.2.2.2 γ hγα (mem_dom.mpr ⟨vs, hγvs⟩)).1
    refine (uniformForcesMem_iff_forcesMem Pγ (hTrans Pγ.P_mem huP)
      (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB)) Qγ.Q_le_mem).mpr ?_
    rw [forcesMem_iff_forall_generic M Pγ huP
      (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB)) Qγ.Q_le_mem
      (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hvrB) (Qγ.B_names _ hvsB)) Qγ.Q_le_name]
    intro K hK huK
    have hKβ : IsGeneric Pβ { p | p ∈ Pβ.P ∧ p ∈ K } :=
      csIter_generic_restrict spec hβ hγIn hβSubγ hK
    have huβKβ : restrict u β ∈ { p | p ∈ Pβ.P ∧ p ∈ K } :=
      ⟨csIterP_restrict_mem spec hβOrd hβM hγM huP,
        hK.upward huK (csIterP_mono spec hβM hγM hβSubγ
          (csIterP_restrict_mem spec hβOrd hβM hγM huP))
          (csIter_le_restrict_self spec hβ hγIn hβSubγ huP)⟩
    have hwKβ : w ∈ { p | p ∈ Pβ.P ∧ p ∈ K } := hKβ.upward huβKβ hwP huβw
    have hsVal : val { p | p ∈ Pβ.P ∧ p ∈ K } p_dot = s :=
      ((truth_eq hKβ hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨w, hwKβ, hwEq⟩).trans
        (val_check (show (∅ : ZFSet.{u}) ∈ _ from hKβ.one_mem) s)
    have hLe := (hCL γ hγα hγβ K hK (hK.upward huK hrγP hur)
      (hsVal.symm ▸ mem_dom.mpr ⟨vs, hγvs⟩)).2
    rw [hsVal, hAppS] at hLe
    rw [val_opairName hK.one_mem, ← Qγ.eval_le hK]
    exact hLe
  · intro hU γ hγα hγβ; dsimp only; intro K hK hrγK hγd
    have hγκ := csIter_subset_kappa spec hα hγα
    have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
    have hγOrd := spec.κ_ord.mem hγκ
    have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
    have hβSubγ : β ⊆ γ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with h | rfl | h
      · exact hγOrd.isTransitive β h
      · exact fun _ hx => hx
      · exact (hγβ h).elim
    let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
    let Kβ := { p | p ∈ Pβ.P ∧ p ∈ K }
    have hKβ : IsGeneric Pβ Kβ := csIter_generic_restrict spec hβ hγIn hβSubγ hK
    have hrβKβ : restrict r β ∈ Kβ := by
      have hrγR : restrict (restrict r γ) β = restrict r β := restrict_restrict_of_subset hβSubγ
      exact ⟨csIterP_restrict_mem spec hβOrd hβM hαM hrP,
        hrγR ▸ hK.upward hrγK (csIterP_mono spec hβM hγM hβSubγ
          (csIterP_restrict_mem spec hβOrd hβM hγM (hK.subset hrγK)))
          (csIter_le_restrict_self spec hβ hγIn hβSubγ (hK.subset hrγK))⟩
    have hsP := (hFM Kβ hKβ hrβKβ).1
    let s := val Kβ p_dot
    have hsS := (mem_csIterP spec hα).mp hsP
    have h0Kβ : (∅ : ZFSet.{u}) ∈ Kβ := hKβ.one_mem
    obtain ⟨w₁, hw₁Kβ, hw₁Eq⟩ := (truth_eq hKβ hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
      (isName_check Pβ.one_mem_P s)).mp (val_check h0Kβ s).symm
    obtain ⟨w, hwKβ, hwr, hw1⟩ := hKβ.directed hrβKβ hw₁Kβ
    have hwU := (uniformForcesEq_iff_forcesEq Pβ (hTrans Pβ.P_mem hwKβ.1) hpM
      (check_mem h0M (hTrans Pα.P_mem hsP))).mpr (hw₁Eq.mono hw1)
    have hPairS := pair_apply_mem hsS.2.1 hγd
    obtain ⟨vr, _, hγvr, hForU⟩ := hU s hsP w hwKβ.1 hwr hwU γ hγα hγβ (apply s γ)
      (mem_ran.mpr ⟨γ, hPairS⟩) hPairS
    have hγr : γ ∈ dom r := mem_dom.mpr ⟨vr, hγvr⟩
    have hrS := (mem_csIterP spec hα).mp hrP
    have hAppR : apply r γ = vr := apply_eq_of_mem hrS.2.1 hγvr
    obtain ⟨u, huK, hur, huw⟩ := hK.directed hrγK hwKβ.2
    have huβw : Pβ.Le (restrict u β) w := by
      have hRestrW : restrict w β = w := by
        have hwS := (mem_csIterP spec hβ).mp hwKβ.1
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨δ, valδ, rfl⟩ := hwS.2.1.1 z hz
          exact ⟨hz, δ, hwS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩), valδ, rfl⟩⟩
      rw [← hRestrW]; exact csIter_le_restrict spec hβ hγIn huw
    have hvrB : vr ∈ Qγ.B := hAppR ▸ (hrS.2.2.2.2 γ hγα hγr).1
    have hvsB : apply s γ ∈ Qγ.B := (hsS.2.2.2.2 γ hγα hγd).1
    have huFM : ForcesMem Pγ u (opairName ∅ vr (apply s γ)) Qγ.qLe :=
      (uniformForcesMem_iff_forcesMem Pγ (hTrans Pγ.P_mem (hK.subset huK))
        (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB)) Qγ.Q_le_mem).mp
        (hForU u (hK.subset huK) hur huβw)
    refine ⟨hγr, ?_⟩
    rw [hAppR]; change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
    rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
    exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB))
      Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hvrB) (Qγ.B_names _ hvsB))
      Qγ.Q_le_name).mpr ⟨u, huK, huFM⟩

/-- Uniform internal characterization of `CSIterForcesDenseLe` (quantifying only over `M`). -/
theorem csIterForcesDenseLe_iff_uniform {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {β β' α D r' p_dot p_next : ZFSet.{u}}
    (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hα : α ∈ insert κ κ) (hββ' : β ⊆ β')
    (hDM : D ∈ M.carrier) (hr'P : r' ∈ (csIterPoset M spec hβ').P)
    (hpM : p_dot ∈ M.carrier) (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hpnM : p_next ∈ M.carrier) (hpnName : IsName (csIterPoset M spec hβ').P p_next)
    (hFMβ : CSIterForcesMemP M spec hβ hα (restrict r' β) p_dot) :
    CSIterForcesDenseLe M spec hβ hβ' hα D r' p_dot p_next ↔
    ∀ w ∈ (csIterPoset M spec hβ').P, (csIterPoset M spec hβ').Le w r' →
      ∃ u ∈ (csIterPoset M spec hβ').P, (csIterPoset M spec hβ').Le u w ∧
        ∃ s₁ ∈ D, ∃ s₂ ∈ (csIterPoset M spec hα).P, (csIterPoset M spec hα).Le s₁ s₂ ∧
          UniformForcesEq M.carrier (csIterPoset M spec hβ').P (csIterPoset M spec hβ').le
            u p_next (check ∅ s₁) ∧
          UniformForcesEq M.carrier (csIterPoset M spec hβ).P (csIterPoset M spec hβ).le
            (restrict u β) p_dot (check ∅ s₂) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let Pβ := csIterPoset M spec hβ
  let Pβ' := csIterPoset M spec hβ'
  let Pα := csIterPoset M spec hα
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ; have hβ'M := csIter_mem_M spec hβ'
  have hβOrd := csIter_isOrdinal spec hβ
  constructor
  · intro hFD w hwP hwr'
    obtain ⟨G', hG', hwG'⟩ := exists_generic M Pβ' hwP
    have hr'G' : r' ∈ G' := hG'.upward hwG' hr'P hwr'
    let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G' }
    have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hβ' hββ' hG'
    have hr'βGβ : restrict r' β ∈ Gβ :=
      ⟨csIterP_restrict_mem spec hβOrd hβM hβ'M hr'P,
        hG'.upward hr'G' (csIterP_mono spec hβM hβ'M hββ'
          (csIterP_restrict_mem spec hβOrd hβM hβ'M hr'P))
          (csIter_le_restrict_self spec hβ hβ' hββ' hr'P)⟩
    obtain ⟨hs₁D, hLe12⟩ := hFD G' hG' hr'G'
    have hs₂P := (hFMβ Gβ hGβ hr'βGβ).1
    let s₁ := val G' p_next; let s₂ := val Gβ p_dot
    have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
    have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
    obtain ⟨u₁, hu₁G', hu₁Eq⟩ := (truth_eq hG' hpnM (check_mem h0M (hTrans hDM hs₁D)) hpnName
      (isName_check Pβ'.one_mem_P s₁)).mp (val_check h0G' s₁).symm
    obtain ⟨u₂, hu₂Gβ, hu₂Eq⟩ := (truth_eq hGβ hpM (check_mem h0M (hTrans Pα.P_mem hs₂P)) hpName
      (isName_check Pβ.one_mem_P s₂)).mp (val_check h0Gβ s₂).symm
    obtain ⟨v₁, hv₁G', hv₁w, hv₁1⟩ := hG'.directed hwG' hu₁G'
    obtain ⟨u, huG', huv₁, hu2⟩ := hG'.directed hv₁G' hu₂Gβ.2
    have huβ2 : Pβ.Le (restrict u β) u₂ := by
      have hRestr2 : restrict u₂ β = u₂ := by
        have huS := (mem_csIterP spec hβ).mp hu₂Gβ.1
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨δ, valδ, rfl⟩ := huS.2.1.1 z hz
          exact ⟨hz, δ, huS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩), valδ, rfl⟩⟩
      rw [← hRestr2]; exact csIter_le_restrict spec hβ hβ' hu2
    refine ⟨u, hG'.subset huG', huv₁.trans hv₁w, s₁, hs₁D, s₂, hs₂P, hLe12,
      (uniformForcesEq_iff_forcesEq Pβ' (hTrans Pβ'.P_mem (hG'.subset huG')) hpnM
        (check_mem h0M (hTrans hDM hs₁D))).mpr (hu₁Eq.mono (huv₁.trans hv₁1)),
      (uniformForcesEq_iff_forcesEq Pβ
        (hTrans Pβ.P_mem (csIterP_restrict_mem spec hβOrd hβM hβ'M (hG'.subset huG'))) hpM
        (check_mem h0M (hTrans Pα.P_mem hs₂P))).mpr (hu₂Eq.mono huβ2)⟩
  · intro hU G' hG' hr'G'
    let E := ZFSet.sep (fun u => ∃ s₁ ∈ D, ∃ s₂ ∈ Pα.P, Pα.Le s₁ s₂ ∧
        ForcesEq Pβ' u p_next (check ∅ s₁) ∧ ForcesEq Pβ (restrict u β) p_dot (check ∅ s₂)) Pβ'.P
    have hEM : E ∈ M.carrier := by
      have hCkDef := definable2_check (M := M.carrier) h0M
      have hFEq1 := definable3_forcesEq Pβ'
      have hFEq2 := definable3_forcesEq Pβ
      have hF1 : Definable2 M.carrier (fun u s₁ => ForcesEq Pβ' u p_next (check ∅ s₁)) :=
        (DefinablePred.ex ((hCkDef.reindex (fun | 0 => 2 | _ => 0)).and
          (((hFEq1.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpnM).reindex
            (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
            fun hF => ⟨check ∅ (ρ 1), check_mem h0M (hρ 1), rfl, hF⟩⟩
      have hF2 : Definable2 M.carrier (fun u s₂ => ForcesEq Pβ (restrict u β) p_dot (check ∅ s₂)) :=
        (DefinablePred.ex (DefinablePred.ex
          (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
              (fun | 0 => 1 | 1 => 2 | _ => 0) |>.and
            ((hCkDef.reindex (fun | 0 => 3 | _ => 0)).and
              (((hFEq2.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
                (fun | 0 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨w, _, c, _, hw, hc, hF⟩ => hw ▸ hc ▸ hF,
            fun hF => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, check ∅ (ρ 1),
              check_mem h0M (hρ 1), rfl, rfl, hF⟩⟩
      exact TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans hDM (DefinablePred.bex_const hTrans Pα.P_mem
          ((Pα.delta0_le 1 0).toDefinable.and
            ((hF1.reindex (fun | 0 => 2 | _ => 1)).and
              (hF2.reindex (fun | 0 => 2 | _ => 0)))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]) Pβ'.P_mem
    have hEDense : Pβ'.IsDenseBelow r' E := fun w hwP hwr' => by
      obtain ⟨u, huP, huw, s₁, hs₁D, s₂, hs₂P, hLe12, hU1, hU2⟩ := hU w hwP hwr'
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, s₁, hs₁D, s₂, hs₂P, hLe12,
        (uniformForcesEq_iff_forcesEq Pβ' (hTrans Pβ'.P_mem huP) hpnM
          (check_mem h0M (hTrans hDM hs₁D))).mp hU1,
        (uniformForcesEq_iff_forcesEq Pβ
          (hTrans Pβ.P_mem (csIterP_restrict_mem spec hβOrd hβM hβ'M huP)) hpM
          (check_mem h0M (hTrans Pα.P_mem hs₂P))).mp hU2⟩, huw⟩
    obtain ⟨u, huG', huE, _⟩ := hG'.meets_denseBelow hr'G' hEM hEDense
    obtain ⟨_, s₁, hs₁D, s₂, hs₂P, hLe12, hF1, hF2⟩ := ZFSet.mem_sep.mp huE
    let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G' }
    have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hβ' hββ' hG'
    have huβGβ : restrict u β ∈ Gβ :=
      ⟨csIterP_restrict_mem spec hβOrd hβM hβ'M (hG'.subset huG'),
        hG'.upward huG' (csIterP_mono spec hβM hβ'M hββ'
          (csIterP_restrict_mem spec hβOrd hβM hβ'M (hG'.subset huG')))
          (csIter_le_restrict_self spec hβ hβ' hββ' (hG'.subset huG'))⟩
    have hs₁Eq : val G' p_next = s₁ :=
      ((truth_eq hG' hpnM (check_mem h0M (hTrans hDM hs₁D)) hpnName
        (isName_check Pβ'.one_mem_P s₁)).mpr ⟨u, huG', hF1⟩).trans
        (val_check (show (∅ : ZFSet.{u}) ∈ G' from hG'.one_mem) s₁)
    have hs₂Eq : val Gβ p_dot = s₂ :=
      ((truth_eq hGβ hpM (check_mem h0M (hTrans Pα.P_mem hs₂P)) hpName
        (isName_check Pβ.one_mem_P s₂)).mpr ⟨restrict u β, huβGβ, hF2⟩).trans
        (val_check (show (∅ : ZFSet.{u}) ∈ Gβ from hGβ.one_mem) s₂)
    dsimp only; rw [hs₁Eq, hs₂Eq]; exact ⟨hs₁D, hLe12⟩

/-- For a limit ordinal `α` and `β ∈ N ∩ α` there is a strictly increasing `ω`-sequence `β_seq ∈ M`
in `N ∩ α` which starts at `β` and is cofinal in `N ∩ α`. -/
theorem csIter_limit_cofinal_seq {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N α β : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) (hαLim : ∀ γ ∈ α, insert γ γ ∈ α)
    (hβ : β ∈ α) (hβN : β ∈ N) :
    ∃ β_seq ∈ M, ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq ∧
      apply β_seq (zfNat.{u} 0) = β ∧
      (∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1))) ∧
      (∀ γ ∈ N, γ ∈ α → ∃ m : ℕ, γ ∈ apply β_seq (zfNat.{u} m)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let I := N ∩ α
  have hIM : I ∈ M := TransitiveModel.inter_mem hEl.1 hαM
  have hICnt : IsCountableIn M I :=
    isCountableIn_of_subset hIM hEl.1 (fun _ hx => (ZFSet.mem_inter.mp hx).1) hEl.2.1
  obtain ⟨e, heM, heSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hIM hW (ZFSet.mem_inter.mpr ⟨hβN, hβ⟩) hICnt
  -- Step function `H(n, r) = if n = ∅ then β else insert (r(k) ∪ e(k)) (r(k) ∪ e(k))`.
  let H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sUnion (ZFSet.sep (fun y =>
      (n = ∅ ∧ y = β) ∨
      (∃ k ∈ n, n = insert k k ∧ ∃ a ∈ ran r, ZFSet.pair k a ∈ r ∧
        ∃ b ∈ ran e, ZFSet.pair k b ∈ e ∧ y = insert (a ∪ b) (a ∪ b))) α)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 = ∅ ∧ ρ 0 = ρ 3) ∨
      (∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ a ∈ ran (ρ 2), ZFSet.pair k a ∈ ρ 2 ∧
        ∃ b ∈ ran (ρ 4), ZFSet.pair k b ∈ ρ 4 ∧ ρ 0 = insert (a ∪ b) (a ∪ b))) := by
    have hIsSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 1 = insert (ρ 0) (ρ 0)) :=
      ((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        ((PureDelta0.mem 0 1).and (PureDelta0.ball 0 (PureDelta0.mem 0 2)))).of_iff fun _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
          rw [ZFSet.mem_insert_iff]; exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩,
          fun h => h ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    have hIsSuccUnion : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 = insert (ρ 1 ∪ ρ 2) (ρ 1 ∪ ρ 2)) :=
      ((PureDelta0.ball 0 ((((PureDelta0.ball 0 ((PureDelta0.mem 0 3).or (PureDelta0.mem 0 4))).and
          ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
            (PureDelta0.ball 3 (PureDelta0.mem 0 1)))).or
          ((PureDelta0.mem 0 2).or (PureDelta0.mem 0 3))))).and
        ((PureDelta0.bex 0 ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).or (PureDelta0.mem 0 4))).and
          ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
            (PureDelta0.ball 3 (PureDelta0.mem 0 1))))).and
        ((PureDelta0.ball 1 (PureDelta0.mem 0 1)).and
          (PureDelta0.ball 2 (PureDelta0.mem 0 1))))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        have hUn : ∀ x, ((∀ z ∈ x, z ∈ ρ 1 ∨ z ∈ ρ 2) ∧ (∀ z ∈ ρ 1, z ∈ x) ∧
            (∀ z ∈ ρ 2, z ∈ x)) ↔ x = ρ 1 ∪ ρ 2 := fun x =>
          ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
            rw [ZFSet.mem_union]; exact ⟨h1 z, fun hz => hz.elim (h2 z) (h3 z)⟩,
            fun h => h ▸ ⟨fun z hz => ZFSet.mem_union.mp hz,
              fun z hz => ZFSet.mem_union.mpr (Or.inl hz),
              fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩
        simp only [hUn]
        constructor
        · rintro ⟨h1, ⟨u, hu0, rfl⟩, h2, h3⟩
          ext z; rw [ZFSet.mem_insert_iff, ZFSet.mem_union]
          exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ hu0) (fun h => h.elim (h2 z) (h3 z))⟩
        · intro hEq; rw [hEq]
          exact ⟨fun z hz => by rw [ZFSet.mem_insert_iff, ZFSet.mem_union] at hz; exact hz,
            ⟨ρ 1 ∪ ρ 2, ZFSet.mem_insert _ _, rfl⟩,
            fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hz)),
            fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inr hz))⟩
    exact (((PureDelta0.ball 1 (PureDelta0.mem 0 0)).of_iff fun ρ => by
        simp only [envCons_zero]
        exact ⟨fun h => ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_irrefl z (h z hz)).elim,
          fun hz => (ZFSet.notMem_empty z hz).elim⟩,
          fun h z hz => (ZFSet.notMem_empty z (h ▸ hz)).elim⟩).and
        (PureDelta0.eq 0 3)).or
      (PureDelta0.bex 1 ((hIsSucc.reindex (fun | 0 => 0 | _ => 2)).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 2 0 7).and
            (hIsSuccUnion.reindex (fun | 0 => 3 | 1 => 1 | _ => 0))))))))
  let l := [β, e]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> [exact hTrans hαM hβ; exact heM]
  obtain ⟨hSM, hSDef⟩ := sep_wfRec_mem_and_def hRaw hαM l hl
  have hHM : ∀ n ∈ M, ∀ r ∈ M, H n r ∈ M := fun n hn r hr => by
    have hEq := hSM n hn r hr
    simp only [l, envOfList, List.getD_cons_zero, List.getD_cons_succ, envCons_zero,
      envCons_succ] at hEq
    exact TransitiveModel.sUnion_mem hEq
  have hHDef : Definable3 M (fun n r z => z = H n r) :=
    (DefinablePred.ex ((hSDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
      (PureDelta0.isSUnion 0 3).toDefinablePred)).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, H, l, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨s, _, hs, hz⟩ => by rw [hz, hs], fun hz => ⟨_, hSM _ (hρ 0) _ (hρ 1), rfl, hz⟩⟩
  let β_seq := wfRecGraph H ZFSet.omega.{u}
  have hSeqM : β_seq ∈ M := wfRecGraph_mem hHM hHDef hW
  have hStage : ∀ m : ℕ, wfRec H (zfNat.{u} m) ∈ I ∧
      (m = 0 → wfRec H (zfNat.{u} 0) = β) ∧
      (∀ j : ℕ, m = j + 1 → wfRec H (zfNat.{u} (j + 1)) =
        insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
          (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))) := by
    intro m; induction m with
    | zero =>
      have h0 : wfRec H (zfNat.{u} 0) = β := by
        rw [wfRec_eq]; change ZFSet.sUnion (ZFSet.sep _ α) = β
        have hEq : ZFSet.sep (fun y =>
            (zfNat.{u} 0 = ∅ ∧ y = β) ∨
            (∃ k ∈ zfNat.{u} 0, zfNat.{u} 0 = insert k k ∧
              ∃ a ∈ ran (wfRecGraph H (zfNat.{u} 0)), ZFSet.pair k a ∈ wfRecGraph H (zfNat.{u} 0) ∧
              ∃ b ∈ ran e, ZFSet.pair k b ∈ e ∧ y = insert (a ∪ b) (a ∪ b))) α = {β} := by
          ext y; simp only [ZFSet.mem_sep, ZFSet.mem_singleton, zfNat]
          exact ⟨fun ⟨_, h⟩ => h.elim (fun h1 => h1.2)
              (fun ⟨k, hk, _⟩ => (ZFSet.notMem_empty k hk).elim),
            fun h => ⟨h ▸ hβ, Or.inl ⟨trivial, h⟩⟩⟩
        rw [hEq, ZFSet.sUnion_singleton]
      exact ⟨h0.symm ▸ ZFSet.mem_inter.mpr ⟨hβN, hβ⟩, fun _ => h0, fun _ h => by omega⟩
    | succ j ih =>
      obtain ⟨hjI, _, _⟩ := ih
      obtain ⟨hjN, hjα⟩ := ZFSet.mem_inter.mp hjI
      have hejI : apply e (zfNat.{u} j) ∈ I := apply_mem_codomain heSurj.1 (zfNat_mem_omega j)
      obtain ⟨hejN, hejα⟩ := ZFSet.mem_inter.mp hejI
      have hUnα : wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j) ∈ α :=
        union_mem_of_isOrdinal hαOrd hjα hejα
      have hNextα : insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
          (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j)) ∈ α := hαLim _ hUnα
      have hUnN : wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j) ∈ N :=
        elemSubmodel_union_mem hθM hθReg hWθ hEl.2.2 hjN hejN
      have hNextN : insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
          (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j)) ∈ N :=
        elemSubmodel_insert_mem hθM hθReg hWθ hEl.2.2 hUnN hUnN
      have hEqS : wfRec H (zfNat.{u} (j + 1)) =
          insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
            (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j)) := by
        rw [wfRec_eq]; change ZFSet.sUnion (ZFSet.sep _ α) = _
        have hne0 : zfNat.{u} (j + 1) ≠ ∅ := fun h =>
          ZFSet.notMem_empty (zfNat j) (h ▸ ZFSet.mem_insert _ _)
        have hPairR : ZFSet.pair (zfNat.{u} j) (wfRec H (zfNat.{u} j)) ∈
            wfRecGraph H (zfNat.{u} (j + 1)) :=
          mem_wfRecGraph.mpr ⟨zfNat.{u} j, ZFSet.mem_insert _ _, rfl⟩
        have hPairE : ZFSet.pair (zfNat.{u} j) (apply e (zfNat.{u} j)) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc heSurj.1)
            ((dom_eq_of_isFunc heSurj.1).symm ▸ zfNat_mem_omega j)
        have hSep : ZFSet.sep (fun y =>
            (zfNat.{u} (j + 1) = ∅ ∧ y = β) ∨
            (∃ k ∈ zfNat.{u} (j + 1), zfNat.{u} (j + 1) = insert k k ∧
              ∃ a ∈ ran (wfRecGraph H (zfNat.{u} (j + 1))),
                ZFSet.pair k a ∈ wfRecGraph H (zfNat.{u} (j + 1)) ∧
              ∃ b ∈ ran e, ZFSet.pair k b ∈ e ∧ y = insert (a ∪ b) (a ∪ b))) α =
            {insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
              (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))} := by
          ext y; simp only [ZFSet.mem_sep, ZFSet.mem_singleton]
          constructor
          · rintro ⟨_, ⟨h0, _⟩ | ⟨k, hk, hkeq, a, _, hka, b, _, hkb, rfl⟩⟩
            · exact (hne0 h0).elim
            · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (j + 1)))
              have hij : i = j := Nat.succ.inj (zfNat_injective hkeq.symm)
              subst hij
              have haEq : a = wfRec H (zfNat.{u} i) := by
                obtain ⟨k', _, hPairEq⟩ := mem_wfRecGraph.mp hka
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPairEq; rfl
              have hbEq : b = apply e (zfNat.{u} i) :=
                apply_eq_of_mem (isFunction_of_isFunc heSurj.1) hkb |>.symm
              rw [haEq, hbEq]
          · rintro rfl
            exact ⟨hNextα, Or.inr ⟨zfNat j, ZFSet.mem_insert _ _, rfl, _,
              mem_ran.mpr ⟨_, hPairR⟩, hPairR, _, mem_ran.mpr ⟨_, hPairE⟩, hPairE, rfl⟩⟩
        rw [hSep, ZFSet.sUnion_singleton]
      exact ⟨hEqS.symm ▸ ZFSet.mem_inter.mpr ⟨hNextN, hNextα⟩, fun h => by omega,
        fun j' h => by obtain rfl : j' = j := (Nat.succ.inj h).symm; exact hEqS⟩
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} I β_seq := by
    refine ⟨fun z hz => ?_, fun n hn => ?_⟩
    · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hz
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ZFSet.pair_mem_prod.mpr ⟨hn, (hStage m).1⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨wfRec H (zfNat.{u} m), mem_wfRecGraph.mpr ⟨zfNat m, hn, rfl⟩, fun y hy => ?_⟩
      obtain ⟨n', _, hEq⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  have hSeqApp : ∀ m : ℕ, apply β_seq (zfNat.{u} m) = wfRec H (zfNat.{u} m) := fun m =>
    apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
      (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩)
  refine ⟨β_seq, hSeqM, hSeqFunc, (hSeqApp 0).trans ((hStage 0).2.1 rfl), fun m => ?_,
    fun γ hγN hγα => ?_⟩
  · rw [hSeqApp m, hSeqApp (m + 1), (hStage (m + 1)).2.2 m rfl]
    have hUnSub : wfRec H (zfNat.{u} m) ⊆ wfRec H (zfNat.{u} m) ∪ apply e (zfNat.{u} m) :=
      fun z hz => ZFSet.mem_union.mpr (Or.inl hz)
    have hOrd1 := hαOrd.mem (ZFSet.mem_inter.mp (hStage m).1).2
    have hOrd2 := isOrdinal_union hOrd1 (hαOrd.mem (ZFSet.mem_inter.mp
      (apply_mem_codomain heSurj.1 (zfNat_mem_omega m))).2)
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrd1 hOrd2 with hLt | hEq | hGt
    · exact ZFSet.mem_insert_of_mem _ hLt
    · exact hEq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hUnSub hGt)).elim
  · obtain ⟨n, hnW, hnγ⟩ := heSurj.2 γ (ZFSet.mem_inter.mpr ⟨hγN, hγα⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    have hAppE : apply e (zfNat.{u} m) = γ := apply_eq_of_mem (isFunction_of_isFunc heSurj.1) hnγ
    refine ⟨m + 1, ?_⟩
    rw [hSeqApp (m + 1), (hStage (m + 1)).2.2 m rfl, hAppE]
    have hOrd1 := hαOrd.mem hγα
    have hOrd2 := isOrdinal_union (hαOrd.mem (ZFSet.mem_inter.mp (hStage m).1).2) hOrd1
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrd1 hOrd2 with hLt | hEq | hGt
    · exact ZFSet.mem_insert_of_mem _ hLt
    · exact hEq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hGt))).elim

end ShelahPreservation

end TopologyByExample.Forcing
