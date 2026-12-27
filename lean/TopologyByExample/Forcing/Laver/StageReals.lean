/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSubsets
public import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Iteration.SequenceIterands
public import TopologyByExample.Forcing.Iteration.SequenceNames
public import TopologyByExample.Forcing.Iteration.SmallFamilies
public import TopologyByExample.Forcing.Laver.DominatingReal
public import TopologyByExample.Forcing.Laver.IterandNames
public import TopologyByExample.Forcing.Laver.Iteration
public import TopologyByExample.Forcing.Proper.AlephTwoChain
public import TopologyByExample.Forcing.Proper.Laver

/-!
# The Laver reals of the stages

Let `G` be generic over `M` for the iteration of Laver forcing of length `ω₂`. For each `α < ω₂` it
gives a filter which is generic for Laver forcing over the extension `M[G_α]` by the stage `α`, and
so a Laver real. The sequence of these reals has a name in `M`. If CH holds in `M`, then `M[G]` has
at least `ℵ₂` reals.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

/-! ## The reals of the stages -/

section

/-- Restricted generic filter `G_α := G ∩ P_α` for `α ≤ ω₂^M`. -/
def laverStageGeneric (M : CTM.{u}) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (G : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  { p | p ∈ (csIterPoset M (laverIterSpec M) hα).P ∧ p ∈ G }

theorem laverStageGeneric_isGeneric (M : CTM.{u}) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    IsGeneric (csIterPoset M (laverIterSpec M) hα) (laverStageGeneric M hα G) :=
  csIter_generic_restrict (laverIterSpec M) hα (ZFSet.mem_insert _ _)
    (csIter_subset_kappa (laverIterSpec M) hα) hG

/-- The stage-`α` Laver generic filter `H_α` over `M[G_α]` extracted from `G_{α+1}`. -/
def stageLaverFilter (M : CTM.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) : Set ZFSet.{u} :=
  let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ (by
      have : TransitiveModel M.carrier := M.model
      exact isLimitOrdinal_aleph2In.2.2 α hα)
  let Gα := laverStageGeneric M hαIn G
  let Gα1 := laverStageGeneric M hα1In G
  let hGα := laverStageGeneric_isGeneric M hαIn hG
  haveI : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
    (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
  { T | T ∈ laverP (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier ∧
      ∃ p ∈ Gα1, (α ∈ dom p ∧ val Gα (apply p α) ⊆ T) ∨
        (α ∉ dom p ∧ T = finSeqs ZFSet.omega.{u}) }

/-- The decision set `E` for `D_dot` lies in `M`. -/
private theorem stageLaverFilter_decideSet_mem (M : CTM.{u}) {α D_dot : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (hDdotM : D_dot ∈ M.carrier) :
    let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
    let hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ (by
        have : TransitiveModel M.carrier := M.model; exact isLimitOrdinal_aleph2In.2.2 α hα)
    let Pα := csIterPoset M (laverIterSpec M) hαIn
    let Pα1 := csIterPoset M (laverIterSpec M) hα1In
    let Qα := csIterStageQ M (laverIterSpec M) hα
    ZFSet.sep (fun q =>
      (α ∈ dom q ∧ ForcesMem Pα (restrict q α) (apply q α) D_dot) ∨
      ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
        (α ∈ dom q → ForcesMem Pα r (opairName ∅ τ (apply q α)) Qα.qLe) →
        ¬ ForcesMem Pα r τ D_dot) Pα1.P ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := hTrans h2M hα
  have hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα
  have hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα1
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Pα1 := csIterPoset M (laverIterSpec M) hα1In
  let Qα := csIterStageQ M (laverIterSpec M) hα
  have hFM := definable3_forcesMem Pα
  have hFM_D : Definable2 M.carrier (fun r τ => ForcesMem Pα r τ D_dot) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hDdotM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFM_QP : Definable2 M.carrier (fun r τ => ForcesMem Pα r τ Qα.qP) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Qα.Q_P_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFM_Qle : Definable3 M.carrier (fun r τ₁ τ₂ =>
      ForcesMem Pα r (opairName ∅ τ₁ τ₂) Qα.qLe) := by
    have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
    have hOp := ((pureDelta0_isOpairName 3 1 2 0).toDefinablePred.reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
    have hQle2 : Definable2 M.carrier (fun r o => ForcesMem Pα r o Qα.qLe) :=
      ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Qα.Q_le_mem).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact (DefinablePred.ex ((hOp.reindex (fun | 0 => 0 | 1 => 2 | _ => 3)).and
      (hQle2.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨o, _, hEq, hF⟩ => hEq ▸ hF,
          fun hF => ⟨opairName ∅ (ρ 1) (ρ 2), opairName_mem h0M (hρ 1) (hρ 2), rfl, hF⟩⟩
  have hRestrDef : Definable2 M.carrier (fun q w => w = restrict q α) :=
    (((pureDelta0_isRestrict 2 0 1).toDefinablePred.reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hαM |>.reindex (fun | 0 => 0 | _ => 1)).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hPart1 : Definable1 M.carrier (fun q =>
      ∃ w ∈ Pα.P, w = restrict q α ∧ ∃ τ ∈ Qα.B, ZFSet.pair α τ ∈ q ∧ ForcesMem Pα w τ D_dot) :=
    (DefinablePred.bex_const hTrans Pα.P_mem
      ((hRestrDef.reindex (fun | 0 => 1 | _ => 0)).and
        (DefinablePred.bex_const hTrans Qα.B_mem
          (((PureDelta0.pair_mem 0 1 2).toDefinablePred.spec hαM |>.reindex
            (fun | 0 => 0 | _ => 2)).and
            (hFM_D.reindex (fun | 0 => 1 | _ => 0)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hPart2 : Definable1 M.carrier (fun q =>
      ∃ w ∈ Pα.P, w = restrict q α ∧
        ∀ r ∈ Pα.P, Pα.Le r w → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
          (∀ τ₀ ∈ Qα.B, ZFSet.pair α τ₀ ∈ q → ForcesMem Pα r (opairName ∅ τ τ₀) Qα.qLe) →
          ¬ ForcesMem Pα r τ D_dot) :=
    (DefinablePred.bex_const hTrans Pα.P_mem
      ((hRestrDef.reindex (fun | 0 => 1 | _ => 0)).and
        (DefinablePred.ball_const hTrans Pα.P_mem
          ((Pα.delta0_le 0 1).toDefinable.imp
            (DefinablePred.ball_const hTrans Qα.B_mem
              ((hFM_QP.reindex (fun | 0 => 1 | _ => 0)).imp
                ((DefinablePred.ball_const hTrans Qα.B_mem
                  (((PureDelta0.pair_mem 0 1 2).toDefinablePred.spec hαM |>.reindex
                    (fun | 0 => 0 | _ => 4)).imp
                    (hFM_Qle.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)))).imp
                  (hFM_D.reindex (fun | 0 => 1 | _ => 0)).not))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  dsimp only
  have hEq : ZFSet.sep (fun q =>
      (α ∈ dom q ∧ ForcesMem Pα (restrict q α) (apply q α) D_dot) ∨
      ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
        (α ∈ dom q → ForcesMem Pα r (opairName ∅ τ (apply q α)) Qα.qLe) →
        ¬ ForcesMem Pα r τ D_dot) Pα1.P = ZFSet.sep (fun q =>
      (∃ w ∈ Pα.P, w = restrict q α ∧ ∃ τ ∈ Qα.B, ZFSet.pair α τ ∈ q ∧ ForcesMem Pα w τ D_dot) ∨
      (∃ w ∈ Pα.P, w = restrict q α ∧
        ∀ r ∈ Pα.P, Pα.Le r w → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
          (∀ τ₀ ∈ Qα.B, ZFSet.pair α τ₀ ∈ q → ForcesMem Pα r (opairName ∅ τ τ₀) Qα.qLe) →
          ¬ ForcesMem Pα r τ D_dot)) Pα1.P := by
    ext q; simp only [ZFSet.mem_sep]; refine and_congr_right fun hqP => ?_
    have hqS := (mem_csIterP (laverIterSpec M) hα1In).mp hqP
    have hRestrP : restrict q α ∈ Pα.P := csIterP_restrict_mem (laverIterSpec M)
      (isOrdinal_aleph2In.mem hα) hαM (hTrans h2M hα1) hqP
    refine or_congr ?_ ?_
    · constructor
      · rintro ⟨hαd, hF⟩
        exact ⟨restrict q α, hRestrP, rfl, apply q α,
          (hqS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).1, pair_apply_mem hqS.2.1 hαd, hF⟩
      · rintro ⟨w, _, rfl, τ, _, hατ, hF⟩
        have hEqτ : τ = apply q α := (apply_eq_of_mem hqS.2.1 hατ).symm
        exact ⟨mem_dom.mpr ⟨τ, hατ⟩, hEqτ ▸ hF⟩
    · constructor
      · intro hAll
        refine ⟨restrict q α, hRestrP, rfl, fun r hrP hrw τ hτB hQP hLe =>
          hAll r hrP hrw τ hτB hQP fun hαd =>
            hLe (apply q α) (hqS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).1
              (pair_apply_mem hqS.2.1 hαd)⟩
      · rintro ⟨w, _, rfl, hAll⟩ r hrP hrw τ hτB hQP hLe
        refine hAll r hrP hrw τ hτB hQP fun τ₀ _ hατ₀ => ?_
        have hEqτ : τ₀ = apply q α := (apply_eq_of_mem hqS.2.1 hατ₀).symm
        exact hEqτ.symm ▸ hLe (mem_dom.mpr ⟨τ₀, hατ₀⟩)
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable ((hPart1.or hPart2).of_iff fun _ _ => Iff.rfl)
    Pα1.P_mem

/-- `stageLaverFilter` meets every dense `D ∈ M[G_α]`. -/
private theorem stageLaverFilter_meets_dense (M : CTM.{u}) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
    let hGα := laverStageGeneric_isGeneric M hαIn hG
    haveI : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
      (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
    ∀ D ∈ (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier,
      (laverPoset (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier).IsDense D →
      ∃ T ∈ stageLaverFilter M hα hG, T ∈ D := by
  dsimp only; intro D hDM hDDense
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := hTrans h2M hα
  have hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα
  have hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα1
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Pα1 := csIterPoset M (laverIterSpec M) hα1In
  let Qα := csIterStageQ M (laverIterSpec M) hα
  let Gα := laverStageGeneric M hαIn G
  let Gα1 := laverStageGeneric M hα1In G
  have hGα : IsGeneric Pα Gα := laverStageGeneric_isGeneric M hαIn hG
  have hGα1 : IsGeneric Pα1 Gα1 := laverStageGeneric_isGeneric M hα1In hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have hRestrInGα : ∀ {p}, p ∈ Gα1 → restrict p α ∈ Gα := fun {p} hp => by
    have hrP : restrict p α ∈ Pα.P := csIterP_restrict_mem (laverIterSpec M)
      (isOrdinal_aleph2In.mem hα) hαM (hTrans h2M hα1) hp.1
    exact ⟨hrP, (hGα1.upward hp (csIterP_mono (laverIterSpec M) hαM (hTrans h2M hα1)
      (fun _ hx => ZFSet.mem_insert_of_mem α hx) hrP)
      (csIter_le_restrict_self (laverIterSpec M) hαIn hα1In
        (fun _ hx => ZFSet.mem_insert_of_mem α hx) hp.1)).2⟩
  have hCoordMem : ∀ {p}, p ∈ Gα1 → α ∈ dom p → val Gα (apply p α) ∈ laverP Mα :=
    fun {p} hp hαd => by
      have hpS := (mem_csIterP (laverIterSpec M) hα1In).mp hp.1
      have hτB := (hpS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).1
      have hFM := (hpS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).2
      rw [← (laverIterStageQ_eval M hα hGα).1, Qα.eval_P hGα]
      exact (truth_mem hGα (hTrans Qα.B_mem hτB) Qα.Q_P_mem (Qα.B_names _ hτB) Qα.Q_P_name).mpr
        ⟨restrict p α, hRestrInGα hp, hFM⟩
  obtain ⟨D_dot, hDdotM, hDdotName, hDdotVal⟩ := hDM
  let E := ZFSet.sep (fun q =>
    (α ∈ dom q ∧ ForcesMem Pα (restrict q α) (apply q α) D_dot) ∨
    ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
      (α ∈ dom q → ForcesMem Pα r (opairName ∅ τ (apply q α)) Qα.qLe) →
      ¬ ForcesMem Pα r τ D_dot) Pα1.P
  have hEM : E ∈ M.carrier := stageLaverFilter_decideSet_mem M hα hDdotM
  have hEDense : Pα1.IsDense E := fun p hpP => by
    by_cases hHit : ∃ r ∈ Pα.P, Pα.Le r (restrict p α) ∧ ∃ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP ∧
        (α ∈ dom p → ForcesMem Pα r (opairName ∅ τ (apply p α)) Qα.qLe) ∧ ForcesMem Pα r τ D_dot
    · obtain ⟨r, hrP, hrp, τ, hτB, hQP, hLeα, hFD⟩ := hHit
      have hrτ : ZFSet.pair r τ ∈ twoStepP M Pα Qα := mem_twoStepP.mpr ⟨hrP, hτB, hQP⟩
      obtain ⟨hqP, hqRestr, hqApp⟩ := csIter_succ_insert (laverIterSpec M) hα hα1In hrτ
      let q := insert (ZFSet.pair α τ) r
      have hqLeP : Pα1.Le q p := by
        refine (csIterPoset_le_iff (laverIterSpec M) hα1In).mpr ⟨hqP, hpP, fun δ hδ => ?_,
          fun δ hδ1 hδp => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp (((mem_csIterP (laverIterSpec M) hα1In).mp hpP).2.2.1 hδ)
            with rfl | hδα
          · exact mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩
          · have hδr : δ ∈ dom r := ((csIterPoset_le_iff (laverIterSpec M) hαIn).mp hrp).2.2.1
              (let ⟨v, hv⟩ := mem_dom.mp hδ; mem_dom.mpr ⟨v, pair_mem_restrict.mpr ⟨hv, hδα⟩⟩)
            obtain ⟨v, hv⟩ := mem_dom.mp hδr
            exact mem_dom.mpr ⟨v, ZFSet.mem_insert_of_mem _ hv⟩
        · rcases ZFSet.mem_insert_iff.mp hδ1 with rfl | hδα
          · rw [hqRestr, hqApp]; exact hLeα hδp
          · have hδrp : δ ∈ dom (restrict p α) :=
              let ⟨v, hv⟩ := mem_dom.mp hδp; mem_dom.mpr ⟨v, pair_mem_restrict.mpr ⟨hv, hδα⟩⟩
            have hF := ((csIterPoset_le_iff (laverIterSpec M) hαIn).mp hrp).2.2.2 δ hδα hδrp
            have hRq : restrict q δ = restrict r δ := by
              rw [← restrict_restrict_of_subset ((isOrdinal_aleph2In.mem hα).isTransitive δ hδα),
                hqRestr]
            have hAppQ : apply q δ = apply r δ := apply_eq_of_mem
              ((mem_csIterP (laverIterSpec M) hα1In).mp hqP).2.1
              (ZFSet.mem_insert_of_mem _ (pair_apply_mem
                ((mem_csIterP (laverIterSpec M) hαIn).mp hrP).2.1
                (((csIterPoset_le_iff (laverIterSpec M) hαIn).mp hrp).2.2.1 hδrp)))
            have hAppP : apply (restrict p α) δ = apply p δ := (apply_eq_of_mem
              ((mem_csIterP (laverIterSpec M) hα1In).mp hpP).2.1
              (mem_restrict.mp (pair_apply_mem ((mem_csIterP (laverIterSpec M) hαIn).mp
                hrp.mem_right).2.1 hδrp)).1).symm
            rw [hRq, hAppQ, ← hAppP]; exact hF
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩,
        by rw [hqRestr, hqApp]; exact hFD⟩⟩, hqLeP⟩
    · push Not at hHit
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, Or.inr hHit⟩, Pα1.le_refl p hpP⟩
  obtain ⟨q, hqG1, hqE⟩ := hGα1.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp hqE).2 with ⟨hαq, hFD⟩ | hFail
  · have hτB := (((mem_csIterP (laverIterSpec M) hα1In).mp hqG1.1).2.2.2.2 α
      (ZFSet.mem_insert α α) hαq).1
    have hInD : val Gα (apply q α) ∈ D := hDdotVal ▸
      (truth_mem hGα (hTrans Qα.B_mem hτB) hDdotM (Qα.B_names _ hτB) hDdotName).mpr
        ⟨restrict q α, hRestrInGα hqG1, hFD⟩
    exact ⟨val Gα (apply q α), ⟨hCoordMem hqG1 hαq, q, hqG1, Or.inl ⟨hαq, fun _ h => h⟩⟩, hInD⟩
  · exfalso; classical
    let T₀ : ZFSet.{u} := if h : α ∈ dom q then val Gα (apply q α) else finSeqs ZFSet.omega.{u}
    have hT₀P : T₀ ∈ laverP Mα := by
      dsimp only [T₀]; split
      · next h => exact hCoordMem hqG1 h
      · exact mem_laverP.mpr finSeqs_omega_isLaverTree
    obtain ⟨T₁, hT₁D, hT₁Le⟩ := hDDense T₀ hT₀P
    have hT₁Tree := mem_laverP.mp hT₁Le.mem_left
    obtain ⟨τ, hτB, p₁, hp₁Gα, _, hτVal⟩ :=
      exists_niceName_laverForcesTree M Pα rfl hGα hT₁Tree
    have hτB' : τ ∈ Qα.B := (csIterStageQ_B (laverIterSpec M) hα).symm ▸ hτB
    have hτM := hTrans Qα.B_mem hτB'
    have hτName := Qα.B_names τ hτB'
    have hτQP : val Gα τ ∈ val Gα Qα.qP := by
      rw [← Qα.eval_P hGα, (laverIterStageQ_eval M hα hGα).1, hτVal]; exact mem_laverP.mpr hT₁Tree
    obtain ⟨r₁, hr₁Gα, hr₁QP⟩ :=
      (truth_mem hGα hτM Qα.Q_P_mem hτName Qα.Q_P_name).mp hτQP
    obtain ⟨r₂, hr₂Gα, hr₂D⟩ :=
      (truth_mem hGα hτM hDdotM hτName hDdotName).mp (hDdotVal.symm ▸ hτVal.symm ▸ hT₁D)
    obtain ⟨r₁₂, hr₁₂Gα, h12_1, h12_2⟩ := hGα.directed hr₁Gα hr₂Gα
    obtain ⟨r₀, hr₀Gα, hr₀12, hr₀q⟩ := hGα.directed hr₁₂Gα (hRestrInGα hqG1)
    by_cases hαq : α ∈ dom q
    · have hqB := (((mem_csIterP (laverIterSpec M) hα1In).mp hqG1.1).2.2.2.2 α
        (ZFSet.mem_insert α α) hαq).1
      have hLeVal : val Gα (opairName ∅ τ (apply q α)) ∈ val Gα Qα.qLe := by
        rw [val_opairName (show (∅ : ZFSet.{u}) ∈ Gα from hGα.one_mem), ← Qα.eval_le hGα,
          (laverIterStageQ_eval M hα hGα).2.1, hτVal]
        have hT₀Eq : T₀ = val Gα (apply q α) := by simp [T₀, hαq]
        exact hT₀Eq ▸ hT₁Le
      obtain ⟨r₃, hr₃Gα, hr₃Le⟩ := (truth_mem hGα
        (opairName_mem Pα.one_mem hτM (hTrans Qα.B_mem hqB)) Qα.Q_le_mem
        (isName_opairName Pα.one_mem_P hτName (Qα.B_names _ hqB)) Qα.Q_le_name).mp hLeVal
      obtain ⟨r, hrGα, hrr₀, hrr₃⟩ := hGα.directed hr₀Gα hr₃Gα
      exact hFail r (hGα.subset hrGα) (hrr₀.trans hr₀q) τ hτB'
        (ForcesMem.mono hr₁QP ((hrr₀.trans hr₀12).trans h12_1))
        (fun _ => ForcesMem.mono hr₃Le hrr₃)
        (ForcesMem.mono hr₂D ((hrr₀.trans hr₀12).trans h12_2))
    · exact hFail r₀ (hGα.subset hr₀Gα) hr₀q τ hτB'
        (ForcesMem.mono hr₁QP (hr₀12.trans h12_1))
        (fun h => (hαq h).elim)
        (ForcesMem.mono hr₂D (hr₀12.trans h12_2))

/-- `stageLaverFilter M hα hG` is `laverPoset M[G_α]`-generic over `M[G_α]`. -/
theorem stageLaverFilter_isGeneric (M : CTM.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
    let hGα := laverStageGeneric_isGeneric M hαIn hG
    haveI : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
      (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
    IsGeneric (laverPoset (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier)
      (stageLaverFilter M hα hG) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := hTrans h2M hα
  have hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα
  have hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα1
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Pα1 := csIterPoset M (laverIterSpec M) hα1In
  let Qα := csIterStageQ M (laverIterSpec M) hα
  let Gα := laverStageGeneric M hαIn G
  let Gα1 := laverStageGeneric M hα1In G
  have hGα : IsGeneric Pα Gα := laverStageGeneric_isGeneric M hαIn hG
  have hGα1 : IsGeneric Pα1 Gα1 := laverStageGeneric_isGeneric M hα1In hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have hRestrInGα : ∀ {p}, p ∈ Gα1 → restrict p α ∈ Gα := fun {p} hp => by
    have hrP : restrict p α ∈ Pα.P := csIterP_restrict_mem (laverIterSpec M)
      (isOrdinal_aleph2In.mem hα) hαM (hTrans h2M hα1) hp.1
    have hpLeR : Pα1.Le p (restrict p α) := csIter_le_restrict_self (laverIterSpec M) hαIn hα1In
      (fun _ hx => ZFSet.mem_insert_of_mem α hx) hp.1
    exact ⟨hrP, (hGα1.upward hp (csIterP_mono (laverIterSpec M) hαM (hTrans h2M hα1)
      (fun _ hx => ZFSet.mem_insert_of_mem α hx) hrP) hpLeR).2⟩
  have hCoordMem : ∀ {p}, p ∈ Gα1 → α ∈ dom p → val Gα (apply p α) ∈ laverP Mα :=
    fun {p} hp hαd => by
      have hpS := (mem_csIterP (laverIterSpec M) hα1In).mp hp.1
      have hτB := (hpS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).1
      have hFM := (hpS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).2
      rw [← (laverIterStageQ_eval M hα hGα).1, Qα.eval_P hGα]
      exact (truth_mem hGα (hTrans Qα.B_mem hτB) Qα.Q_P_mem (Qα.B_names _ hτB) Qα.Q_P_name).mpr
        ⟨restrict p α, hRestrInGα hp, hFM⟩
  have hCoordLe : ∀ {p q}, p ∈ Gα1 → q ∈ Gα1 → Pα1.Le p q → α ∈ dom q →
      val Gα (apply p α) ⊆ val Gα (apply q α) := fun {p q} hp hq hpq hαq => by
    have hLe := (csIterPoset_le_iff (laverIterSpec M) hα1In).mp hpq
    have hαp : α ∈ dom p := hLe.2.2.1 hαq
    have hFLe := hLe.2.2.2 α (ZFSet.mem_insert α α) hαq
    have hpB := (((mem_csIterP (laverIterSpec M) hα1In).mp hp.1).2.2.2.2 α
      (ZFSet.mem_insert α α) hαp).1
    have hqB := (((mem_csIterP (laverIterSpec M) hα1In).mp hq.1).2.2.2.2 α
      (ZFSet.mem_insert α α) hαq).1
    have hMemLe : ZFSet.pair (val Gα (apply p α)) (val Gα (apply q α)) ∈ laverLe Mα := by
      rw [← (laverIterStageQ_eval M hα hGα).2.1, Qα.eval_le hGα, ← val_opairName hGα.one_mem]
      exact (truth_mem hGα (opairName_mem Pα.one_mem (hTrans Qα.B_mem hpB) (hTrans Qα.B_mem hqB))
        Qα.Q_le_mem (isName_opairName Pα.one_mem_P (Qα.B_names _ hpB) (Qα.B_names _ hqB))
        Qα.Q_le_name).mpr ⟨restrict p α, hRestrInGα hp, hFLe⟩
    exact (laverPoset_le_iff.mp hMemLe).2.2
  refine ⟨⟨fun _ h => h.1, ⟨mem_laverP.mpr finSeqs_omega_isLaverTree, ∅, hGα1.one_mem,
      Or.inr ⟨fun h => let ⟨v, hv⟩ := mem_dom.mp h; ZFSet.notMem_empty _ hv, rfl⟩⟩,
    fun T' T hT' hTP hLe => ?_, fun T₁ T₂ h1 h2 => ?_⟩, stageLaverFilter_meets_dense M hα hG⟩
  · have hSub := (laverPoset_le_iff.mp hLe).2.2
    obtain ⟨_, p, hp, ⟨hαp, hpSub⟩ | ⟨hαnp, rfl⟩⟩ := hT'
    · exact ⟨hTP, p, hp, Or.inl ⟨hαp, fun _ hx => hSub (hpSub hx)⟩⟩
    · refine ⟨hTP, p, hp, Or.inr ⟨hαnp, ZFSet.ext fun x =>
        ⟨fun hx => (mem_laverP.mp hTP).2.1 hx, fun hx => hSub hx⟩⟩⟩
  · obtain ⟨hT₁P, p₁, hp₁, hC₁⟩ := h1; obtain ⟨hT₂P, p₂, hp₂, hC₂⟩ := h2
    obtain ⟨p₃, hp₃, h31, h32⟩ := hGα1.directed hp₁ hp₂
    by_cases hα3 : α ∈ dom p₃
    · have hT₃P : val Gα (apply p₃ α) ∈ laverP Mα := hCoordMem hp₃ hα3
      have hSub1 : val Gα (apply p₃ α) ⊆ T₁ := by
        rcases hC₁ with ⟨hα1d, h1Sub⟩ | ⟨_, rfl⟩
        · exact fun _ hx => h1Sub (hCoordLe hp₃ hp₁ h31 hα1d hx)
        · exact (mem_laverP.mp hT₃P).2.1
      have hSub2 : val Gα (apply p₃ α) ⊆ T₂ := by
        rcases hC₂ with ⟨hα2d, h2Sub⟩ | ⟨_, rfl⟩
        · exact fun _ hx => h2Sub (hCoordLe hp₃ hp₂ h32 hα2d hx)
        · exact (mem_laverP.mp hT₃P).2.1
      exact ⟨val Gα (apply p₃ α), ⟨hT₃P, p₃, hp₃, Or.inl ⟨hα3, fun _ h => h⟩⟩,
        laverPoset_le_iff.mpr ⟨mem_laverP.mp hT₃P, mem_laverP.mp hT₁P, hSub1⟩,
        laverPoset_le_iff.mpr ⟨mem_laverP.mp hT₃P, mem_laverP.mp hT₂P, hSub2⟩⟩
    · have hT1Eq : T₁ = finSeqs ZFSet.omega.{u} := hC₁.elim
        (fun ⟨hα1d, _⟩ =>
          (hα3 (((csIterPoset_le_iff (laverIterSpec M) hα1In).mp h31).2.2.1 hα1d)).elim)
        (fun h => h.2)
      have hT2Eq : T₂ = finSeqs ZFSet.omega.{u} := hC₂.elim
        (fun ⟨hα2d, _⟩ =>
          (hα3 (((csIterPoset_le_iff (laverIterSpec M) hα1In).mp h32).2.2.1 hα2d)).elim)
        (fun h => h.2)
      refine ⟨finSeqs ZFSet.omega.{u}, ⟨mem_laverP.mpr finSeqs_omega_isLaverTree, p₃, hp₃,
          Or.inr ⟨hα3, rfl⟩⟩, ?_, ?_⟩
      · rw [hT1Eq]; exact (laverPoset Mα).le_refl _ (mem_laverP.mpr finSeqs_omega_isLaverTree)
      · rw [hT2Eq]; exact (laverPoset Mα).le_refl _ (mem_laverP.mpr finSeqs_omega_isLaverTree)

/-- The map `(α, (n, k)) ↦ opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k))` on
`ω₂ × (ω × ω)` belongs to `M`. -/
theorem exists_laverTriplesNameMap (M : CTM.{u}) :
    ∃ Ψ ∈ M.carrier,
      ZFSet.IsFunc (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
        (ran Ψ) Ψ ∧
      ∀ α ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair α (ZFSet.pair n k))
          (opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k))) ∈ Ψ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hDomM := TransitiveModel.prod_mem h2M hWW
  obtain ⟨Φ, hΦM, hΦFunc, hΦApp⟩ := exists_omegaOpairNameMap (M := M.carrier) h0M
  have hCk := definable2_check (M := M.carrier) h0M
  have hOp := ((pureDelta0_isOpairName 3 1 2 0).toDefinablePred.reindex
    (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
  let P (t y : ZFSet.{u}) : Prop :=
    ∃ α ∈ aleph2In M.carrier, ∃ nk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      t = ZFSet.pair α nk ∧ ∃ cα ∈ M.carrier, cα = check ∅ α ∧
        ∃ cnk ∈ ran Φ, ZFSet.pair nk cnk ∈ Φ ∧ y = opairName ∅ cα cnk
  have hPDef : Definable2 M.carrier P :=
    (DefinablePred.bex_const hTrans h2M (DefinablePred.bex_const hTrans hWW
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
          (DefinablePred.bex_const hTrans (ran_mem hΦM)
            ((Delta0Pred.pair_mem_const hTrans hNe hΦM 2 0).toDefinable.and
              (hOp.reindex (fun | 0 => 5 | 1 => 1 | _ => 0))))))))).of_iff fun _ _ => by
      simp only [P, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨S, hSM, hSMem⟩ := TransitiveModel.replacement_of_definable hPDef hDomM fun t ht => by
    obtain ⟨α, hα, nk, hnk, rfl⟩ := ZFSet.mem_prod.mp ht
    obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hnk
    let cnk := opairName ∅ (check ∅ n) (check ∅ k)
    have hcnkΦ := hΦApp n hn k hk
    have hyM : opairName ∅ (check ∅ α) cnk ∈ M.carrier :=
      opairName_mem h0M (check_mem h0M (hTrans h2M hα))
        (opairName_mem h0M (check_mem h0M (hTrans hW hn)) (check_mem h0M (hTrans hW hk)))
    refine ⟨opairName ∅ (check ∅ α) cnk, ⟨hyM, α, hα, ZFSet.pair n k, hnk, rfl,
        check ∅ α, check_mem h0M (hTrans h2M hα), rfl, cnk, mem_ran.mpr ⟨_, hcnkΦ⟩, hcnkΦ, rfl⟩,
      fun y' ⟨_, α', _, nk', _, hEq, cα', _, hcα', cnk', _, hnk'Φ, hy'⟩ => ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [hy', hcα', (isFunction_of_isFunc hΦFunc).2 _ cnk' cnk hnk'Φ hcnkΦ]
  let Ψ := ZFSet.sep (fun z => ∃ t ∈ ZFSet.prod (aleph2In M.carrier)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}), ∃ y ∈ S, z = ZFSet.pair t y ∧ P t y)
    (ZFSet.prod (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) S)
  have hΨM : Ψ ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hDomM (DefinablePred.bex_const hTrans hSM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hDomM hSM)
  refine ⟨Ψ, hΨM, ⟨fun z hz => by
      obtain ⟨_, t, ht, _, _, rfl, _⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ht, mem_ran.mpr ⟨t, hz⟩⟩,
    fun t ht => by
      obtain ⟨α, hα, nk, hnk, rfl⟩ := ZFSet.mem_prod.mp ht
      obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hnk
      let cnk := opairName ∅ (check ∅ n) (check ∅ k)
      let y := opairName ∅ (check ∅ α) cnk
      have hyM : y ∈ M.carrier := opairName_mem h0M (check_mem h0M (hTrans h2M hα))
        (opairName_mem h0M (check_mem h0M (hTrans hW hn)) (check_mem h0M (hTrans hW hk)))
      have hyP : P (ZFSet.pair α (ZFSet.pair n k)) y :=
        ⟨α, hα, ZFSet.pair n k, hnk, rfl, check ∅ α, check_mem h0M (hTrans h2M hα), rfl,
          cnk, mem_ran.mpr ⟨_, hΦApp n hn k hk⟩, hΦApp n hn k hk, rfl⟩
      have hyS : y ∈ S := (hSMem y).mpr ⟨hyM, _, ht, hyP⟩
      refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hyS⟩, _, ht, y, hyS, rfl, hyP⟩,
        fun y' hy' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, α', _, nk', _, hEq', cα', _, rfl, cnk', _, hnk'Φ, hy'Eq⟩ :=
        ZFSet.mem_sep.mp hy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
      rw [hy'Eq, (isFunction_of_isFunc hΦFunc).2 _ cnk' cnk hnk'Φ (hΦApp n hn k hk)]⟩,
    fun α hα n hn k hk => by
      let cnk := opairName ∅ (check ∅ n) (check ∅ k)
      let y := opairName ∅ (check ∅ α) cnk
      have ht : ZFSet.pair α (ZFSet.pair n k) ∈
          ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
        ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩⟩
      have hyM : y ∈ M.carrier := opairName_mem h0M (check_mem h0M (hTrans h2M hα))
        (opairName_mem h0M (check_mem h0M (hTrans hW hn)) (check_mem h0M (hTrans hW hk)))
      have hyP : P (ZFSet.pair α (ZFSet.pair n k)) y :=
        ⟨α, hα, ZFSet.pair n k, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, rfl,
          check ∅ α, check_mem h0M (hTrans h2M hα), rfl,
          cnk, mem_ran.mpr ⟨_, hΦApp n hn k hk⟩, hΦApp n hn k hk, rfl⟩
      have hyS : y ∈ S := (hSMem y).mpr ⟨hyM, _, ht, hyP⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hyS⟩, _, ht, y, hyS, rfl, hyP⟩⟩

/-- A `laverIterPoset M`-name for the relation `{ (α, (n, k)) | (n, k) ∈ ℓ_α }`, where `ℓ_α` is the
Laver real of stage `α`. -/
noncomputable def laverAllRealsName (M : CTM.{u}) : ZFSet.{u} :=
  let Ψ := (exists_laverTriplesNameMap M).choose
  ZFSet.sep (fun z => ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    ∃ p ∈ (laverIterPoset M).P,
      z = ZFSet.pair (opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k))) p ∧
      α ∈ dom p ∧ ∃ s ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair n k ∈ s ∧
        haveI : TransitiveModel M.carrier := M.model
        LaverForcesStem M.carrier (csIterP M (laverIterSpec M) α) (csIterLe M (laverIterSpec M) α)
          (restrict p α) (apply p α) s)
    (ZFSet.prod (ran Ψ) (laverIterPoset M).P)

theorem laverAllRealsName_mem (M : CTM.{u}) : laverAllRealsName M ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hWW := TransitiveModel.prod_mem hW hW
  have hDomM := TransitiveModel.prod_mem h2M hWW
  obtain ⟨hΨM, hΨFunc, hΨApp⟩ := (exists_laverTriplesNameMap M).choose_spec
  set Ψ := (exists_laverTriplesNameMap M).choose
  let r2 := wfRecGraph (csIterStep M (laverIterSpec M)) (aleph2In M.carrier)
  have hr2M : r2 ∈ M.carrier := wfRecGraph_mem
    (fun _ hx _ hr => csIterStep_mem (laverIterSpec M) hx hr)
    (definable3_csIterStep (laverIterSpec M)) h2M
  have hr2Fn := isFunction_wfRecGraph (csIterStep M (laverIterSpec M)) (aleph2In M.carrier)
  have hLFS := definable_laverForcesStem M.carrier
  -- `LaverForcesStem M Pα leα w τ s` for `(α, (Pα, leα)) ∈ r2`, `w = restrict p α`, `(α, τ) ∈ p`!
  have hD1 : Definable1 M.carrier (fun z =>
      ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
        ∃ p ∈ (laverIterPoset M).P, ∃ c ∈ ran Ψ,
          (∃ nk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, nk = ZFSet.pair n k ∧
            ∃ t ∈ ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
              t = ZFSet.pair α nk ∧ ZFSet.pair t c ∈ Ψ) ∧
          z = ZFSet.pair c p ∧
          ∃ pl ∈ ran r2, ZFSet.pair α pl ∈ r2 ∧
            ∃ Pα ∈ M.carrier, ∃ leα ∈ M.carrier, pl = ZFSet.pair Pα leα ∧
            ∃ w ∈ Pα, w = restrict p α ∧ ∃ τ ∈ M.carrier, ZFSet.pair α τ ∈ p ∧
              ∃ s ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair n k ∈ s ∧
                LaverForcesStem M.carrier Pα leα w τ s) := by
    refine (DefinablePred.bex_const hTrans h2M (DefinablePred.bex_const hTrans hW
      (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans (laverIterPoset M).P_mem
        (DefinablePred.bex_const hTrans (ran_mem hΨM)
          ((DefinablePred.bex_const hTrans hWW
              ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
                (DefinablePred.bex_const hTrans hDomM
                  ((Delta0Pred.isPair hTrans hNe 6 1 0).toDefinable.and
                    (Delta0Pred.pair_mem_const hTrans hNe hΨM 0 2).toDefinable)))).and
            ((Delta0Pred.isPair hTrans hNe 0 1 5).toDefinable.and
              (DefinablePred.bex_const hTrans (ran_mem hr2M)
                ((Delta0Pred.pair_mem_const hTrans hNe hr2M 5 0).toDefinable.and
                  (DefinablePred.ex (DefinablePred.ex
                    ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
                      (DefinablePred.bex hTrans 1
                        (((pureDelta0_isRestrict 0 5 8).toDefinablePred).and
                          (DefinablePred.ex
                            ((Delta0Pred.pair_mem hTrans hNe 9 0 6).toDefinable.and
                              (DefinablePred.bex_const hTrans hFS
                                ((Delta0Pred.pair_mem hTrans hNe 9 8 0).toDefinable.and
                                  (hLFS.reindex (fun
                                    | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1
                                    | _ => 0)))))))))))))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  unfold laverAllRealsName
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (ran_mem hΨM) (laverIterPoset M).P_mem)
  refine exists_congr fun α => and_congr_right fun hα => exists_congr fun n =>
    and_congr_right fun hn => exists_congr fun k => and_congr_right fun hk =>
    exists_congr fun p => and_congr_right fun hpP => ?_
  have hpS := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hpP
  have hαPair : ZFSet.pair α (ZFSet.pair (csIterP M (laverIterSpec M) α)
      (csIterLe M (laverIterSpec M) α)) ∈ r2 :=
    (pair_mem_wfRecGraph_csIter (laverIterSpec M)).mpr ⟨hα, rfl, rfl⟩
  have hrP : restrict p α ∈ csIterP M (laverIterSpec M) α := csIterP_restrict_mem (laverIterSpec M)
    (isOrdinal_aleph2In.mem hα) (hTrans h2M hα) h2M hpP
  constructor
  · rintro ⟨c, _, ⟨nk, _, rfl, t, _, rfl, htΨ⟩, hEq, pl, _, hαpl, Pα, _, leα, _, rfl, w, _, rfl,
      τ, _, hατ, s, hsFS, hnk, hSt⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hr2Fn.2 α _ _ hαpl hαPair)
    have hcEq : c = opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k)) :=
      (isFunction_of_isFunc hΨFunc).2 _ c _ htΨ (hΨApp α hα n hn k hk)
    have hτEq : τ = apply p α := (apply_eq_of_mem hpS.2.1 hατ).symm
    exact ⟨hcEq ▸ hEq, mem_dom.mpr ⟨τ, hατ⟩, s, hsFS, hnk, hτEq ▸ hSt⟩
  · rintro ⟨hEq, hαd, s, hsFS, hnk, hSt⟩
    have hΨp := hΨApp α hα n hn k hk
    have hατ := pair_apply_mem hpS.2.1 hαd
    refine ⟨_, mem_ran.mpr ⟨_, hΨp⟩, ⟨ZFSet.pair n k, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, rfl,
      _, ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩⟩, rfl, hΨp⟩, hEq,
      _, mem_ran.mpr ⟨α, hαPair⟩, hαPair, _, csIterP_mem (laverIterSpec M) (hTrans h2M hα),
      _, csIterLe_mem (laverIterSpec M) (hTrans h2M hα), rfl, restrict p α, hrP, rfl,
      apply p α, apply_mem hpS.1 (hTrans h2M hα), hατ, s, hsFS, hnk, hSt⟩

theorem isName_laverAllRealsName (M : CTM.{u}) :
    IsName (laverIterPoset M).P (laverAllRealsName M) := by
  rw [isName_iff]; intro z hz
  unfold laverAllRealsName at hz
  obtain ⟨_, α, _, n, _, k, _, p, hpP, rfl, _⟩ := ZFSet.mem_sep.mp hz
  have h0P : (∅ : ZFSet.{u}) ∈ (laverIterPoset M).P := (laverIterPoset M).one_mem_P
  exact ⟨_, p, rfl, hpP, isName_opairName h0P (isName_check h0P α)
    (isName_opairName h0P (isName_check h0P n) (isName_check h0P k))⟩

/-- The stage-`α` Laver real `ℓ_α` added at coordinate `α < ω₂^M`. -/
noncomputable def stageLaverReal (M : CTM.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) : ZFSet.{u} :=
  haveI : TransitiveModel
      (M.extend (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα))
        (laverStageGeneric_isGeneric M (ZFSet.mem_insert_of_mem _ hα) hG)).carrier :=
    (M.extend _ _).model
  val (stageLaverFilter M hα hG)
    (laverRealName (M.extend (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα))
      (laverStageGeneric_isGeneric M (ZFSet.mem_insert_of_mem _ hα) hG)).carrier)

/-- Each slice `{ (n, k) | (α, (n, k)) ∈ val G (laverAllRealsName M) }` equals
`stageLaverReal M hα hG`. -/
theorem mem_val_laverAllRealsName (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {z : ZFSet.{u}} :
    ZFSet.pair α z ∈ val G (laverAllRealsName M) ↔ z ∈ stageLaverReal M hα hG := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := hTrans h2M hα
  have hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα
  have hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα1
  have h2In : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Pα1 := csIterPoset M (laverIterSpec M) hα1In
  let Gα := laverStageGeneric M hαIn G
  let Gα1 := laverStageGeneric M hα1In G
  have hGα : IsGeneric Pα Gα := laverStageGeneric_isGeneric M hαIn hG
  have hGα1 : IsGeneric Pα1 Gα1 := laverStageGeneric_isGeneric M hα1In hG
  have hHα := stageLaverFilter_isGeneric M hα hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
  unfold stageLaverReal
  rw [mem_val, mem_val_laverRealName hHα]
  constructor
  · rintro ⟨σ, p, hMem, hpG, hValEq⟩
    unfold laverAllRealsName at hMem
    obtain ⟨_, α', hα', n, hn, k, hk, p', hp'P, hEq, hα'd, s, hsFS, hnk, hSt⟩ :=
      ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [val_opairName h0G, val_check h0G, val_opairName h0G, val_check h0G, val_check h0G] at hValEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hValEq.symm
    have hp1P : restrict p (insert α α) ∈ Pα1.P := csIterP_restrict_mem (laverIterSpec M)
      (isOrdinal_aleph2In.mem hα1) (hTrans h2M hα1) h2M hp'P
    have hp1G1 : restrict p (insert α α) ∈ Gα1 :=
      ⟨hp1P, hG.upward hpG (csIterP_mono (laverIterSpec M) (hTrans h2M hα1) h2M
        (isOrdinal_aleph2In.isTransitive _ hα1) hp1P)
        (csIter_le_restrict_self (laverIterSpec M) hα1In h2In
          (isOrdinal_aleph2In.isTransitive _ hα1) hp'P)⟩
    have hpαP : restrict p α ∈ Pα.P :=
      csIterP_restrict_mem (laverIterSpec M) (isOrdinal_aleph2In.mem hα) hαM h2M hp'P
    have hpαGα : restrict p α ∈ Gα :=
      ⟨hpαP, hG.upward hpG (csIterP_mono (laverIterSpec M) hαM h2M
        (isOrdinal_aleph2In.isTransitive _ hα) hpαP)
        (csIter_le_restrict_self (laverIterSpec M) hαIn h2In
          (isOrdinal_aleph2In.isTransitive _ hα) hp'P)⟩
    have hτB : apply p α ∈ laverNiceB M.carrier Pα.P Pα.le := by
      change apply p α ∈ (laverIterSpec M).stageB α
        (csIterP M (laverIterSpec M) α) (csIterLe M (laverIterSpec M) α)
      rw [← csIterStageQ_B (laverIterSpec M) hα]
      exact (((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.2.2.2 α hα hα'd).1
    have hStVal : IsLaverStem (val Gα (apply p α)) s :=
      (laverForcesStem_iff_forall_generic Pα rfl hpαP hτB hsFS).mp hSt Gα hGα hpαGα
    have hTP : val Gα (apply p α) ∈ laverP Mα := by
      have hFM := (((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.2.2.2 α hα hα'd).2
      have hτB' := (((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.2.2.2 α hα hα'd).1
      rw [← (laverIterStageQ_eval M hα hGα).1, (csIterStageQ M (laverIterSpec M) hα).eval_P hGα]
      exact (truth_mem hGα (hTrans (csIterStageQ M (laverIterSpec M) hα).B_mem hτB')
        (csIterStageQ M (laverIterSpec M) hα).Q_P_mem
        ((csIterStageQ M (laverIterSpec M) hα).B_names _ hτB')
        (csIterStageQ M (laverIterSpec M) hα).Q_P_name).mpr ⟨restrict p α, hpαGα, hFM⟩
    have hApp1 : apply (restrict p (insert α α)) α = apply p α := apply_eq_of_mem
      ((mem_csIterP (laverIterSpec M) hα1In).mp hp1P).2.1
      (pair_mem_restrict.mpr ⟨pair_apply_mem
        ((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.1 hα'd, ZFSet.mem_insert α α⟩)
    have hαd1 : α ∈ dom (restrict p (insert α α)) := mem_dom.mpr ⟨apply p α,
      pair_mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.1 hα'd,
        ZFSet.mem_insert α α⟩⟩
    exact ⟨n, hn, k, hk, rfl, val Gα (apply p α),
      ⟨hTP, restrict p (insert α α), hp1G1, Or.inl ⟨hαd1, hApp1 ▸ fun _ h => h⟩⟩,
      s, hStVal.1, hStVal, hnk⟩
  · rintro ⟨n, hn, k, hk, rfl, T, ⟨hTP, p, hpG1, hC⟩, s, _, hSt, hnk⟩
    rcases hC with ⟨hαp, hpSub⟩ | ⟨_, rfl⟩
    · -- `val Gα (apply p α) ⊆ T`, so its stem `s'` extends `s` and contains `(n, k)`!
      have hτB' := (((mem_csIterP (laverIterSpec M) hα1In).mp hpG1.1).2.2.2.2 α
        (ZFSet.mem_insert α α) hαp).1
      have hτB : apply p α ∈ laverNiceB M.carrier Pα.P Pα.le := by
        change apply p α ∈ (laverIterSpec M).stageB α
          (csIterP M (laverIterSpec M) α) (csIterLe M (laverIterSpec M) α)
        rw [← csIterStageQ_B (laverIterSpec M) hα]
        exact hτB'
      have hτM := hTrans (csIterStageQ M (laverIterSpec M) hα).B_mem hτB'
      have hτName := (csIterStageQ M (laverIterSpec M) hα).B_names _ hτB'
      have hpαP : restrict p α ∈ Pα.P := csIterP_restrict_mem (laverIterSpec M)
        (isOrdinal_aleph2In.mem hα) hαM (hTrans h2M hα1) hpG1.1
      have hpαGα : restrict p α ∈ Gα :=
        ⟨hpαP, hG.upward hpG1.2 (csIterP_mono (laverIterSpec M) hαM h2M
          (isOrdinal_aleph2In.isTransitive _ hα) hpαP)
          (csIter_le_restrict_self (laverIterSpec M) hαIn h2In
            (isOrdinal_aleph2In.isTransitive _ hα)
            (csIterP_mono (laverIterSpec M) (hTrans h2M hα1) h2M
              (isOrdinal_aleph2In.isTransitive _ hα1) hpG1.1))⟩
      have hT'Tree : IsLaverTree Mα (val Gα (apply p α)) := by
        rw [← mem_laverP, ← (laverIterStageQ_eval M hα hGα).1,
          (csIterStageQ M (laverIterSpec M) hα).eval_P hGα]
        exact (truth_mem hGα hτM (csIterStageQ M (laverIterSpec M) hα).Q_P_mem hτName
          (csIterStageQ M (laverIterSpec M) hα).Q_P_name).mpr ⟨restrict p α, hpαGα,
            (((mem_csIterP (laverIterSpec M) hα1In).mp hpG1.1).2.2.2.2 α
              (ZFSet.mem_insert α α) hαp).2⟩
      obtain ⟨s', hSt'⟩ := hT'Tree.2.2.2
      have hss' : s ⊆ s' := hSt'.subset_of_tree_subset (mem_laverP.mp hTP).2.1 hpSub hSt
      have hs'FS : s' ∈ finSeqs ZFSet.omega.{u} := hT'Tree.2.1 hSt'.1
      have hs'M : s' ∈ M.carrier := hTrans (finSeqs_mem_of_mem TransitiveModel.omega_mem) hs'FS
      -- Force `IsLaverStem (apply p α) s'` by `r ∈ Gα` below `restrict p α`!
      obtain ⟨φSt, _, hφSt⟩ := pureDelta0_isLaverStem.{u} 0 1 2
      let σs : ℕ → ZFSet.{u} := fun
        | 0 => check ∅ ZFSet.omega.{u}
        | 1 => apply p α
        | _ => check ∅ s'
      have hσM : ∀ i, σs i ∈ M.carrier := fun i => by
        rcases i with _ | _ | _
        · exact check_mem (TransitiveModel.empty_mem M.carrier) TransitiveModel.omega_mem
        · exact hτM
        · exact check_mem (TransitiveModel.empty_mem M.carrier) hs'M
      have hσName : ∀ i, IsName Pα.P (σs i) := fun i => by
        rcases i with _ | _ | _
        · exact isName_check Pα.one_mem_P _
        · exact hτName
        · exact isName_check Pα.one_mem_P _
      have hReal : Realize Mα φSt (val Gα ∘ σs) := by
        rw [show val Gα ∘ σs = fun i => val Gα (σs i) from rfl,
          hφSt Mα (TransitiveModel.trans (M := Mα)) _ fun i => ⟨σs i, hσM i, hσName i, rfl⟩]
        simp only [σs, val_check (show (∅ : ZFSet.{u}) ∈ Gα from hGα.one_mem)]
        exact (isLaverStem_iff_pureDelta0 hT'Tree.2.1).mpr hSt'
      obtain ⟨r₀, hr₀Gα, hr₀F⟩ := (truth_lemma hGα φSt hσM hσName).mp hReal
      obtain ⟨r, hrGα, hrr₀, hrpα⟩ := hGα.directed hr₀Gα hpαGα
      have hrLFS : LaverForcesStem M.carrier Pα.P Pα.le r (apply p α) s' :=
        (laverForcesStem_iff_forall_generic Pα rfl (hGα.subset hrGα) hτB hs'FS).mpr
          fun H hH hrH => by
            have hRH : Realize (M.extend Pα hH).carrier φSt (fun i => val H (σs i)) :=
              (truth_lemma hH φSt hσM hσName).mpr ⟨r₀, hH.upward hrH (hGα.subset hr₀Gα) hrr₀, hr₀F⟩
            rw [hφSt (M.extend Pα hH).carrier
              (TransitiveModel.trans (M := (M.extend Pα hH).carrier))
              _ fun i => ⟨σs i, hσM i, hσName i, rfl⟩] at hRH
            simp only [σs, val_check (show (∅ : ZFSet.{u}) ∈ H from hH.one_mem)] at hRH
            exact (isLaverStem_iff_pureDelta0 fun _ hx =>
              ((mem_val_laverNiceB Pα rfl hH hτB).mp hx).1).mp hRH
      -- Build `q := insert (α, apply p α) r ∈ Gα1 ⊆ G`!
      have hrτ : ZFSet.pair r (apply p α) ∈ twoStepP M Pα (csIterStageQ M (laverIterSpec M) hα) :=
        mem_twoStepP.mpr ⟨hGα.subset hrGα, hτB', ForcesMem.mono
          (((mem_csIterP (laverIterSpec M) hα1In).mp hpG1.1).2.2.2.2 α (ZFSet.mem_insert α α) hαp).2
          hrpα⟩
      obtain ⟨hqP1, hqRestr, hqApp⟩ := csIter_succ_insert (laverIterSpec M) hα hα1In hrτ
      let q := insert (ZFSet.pair α (apply p α)) r
      have hqP2 : q ∈ (laverIterPoset M).P := csIterP_mono (laverIterSpec M) (hTrans h2M hα1) h2M
        (isOrdinal_aleph2In.isTransitive _ hα1) hqP1
      -- Since `r ∈ G` and `p ∈ G`, pick `w ∈ G` below both `r` and `p`; then `w ≤ q`, so `q ∈ G`!
      obtain ⟨w, hwG, hwr, hwp⟩ := hG.directed hrGα.2 hpG1.2
      have hwLeQ : (laverIterPoset M).Le w q := by
        refine (csIterPoset_le_iff (laverIterSpec M) h2In).mpr ⟨hG.subset hwG, hqP2,
          fun δ hδ => ?_, fun δ hδ2 hδq => ?_⟩
        · obtain ⟨v, hv⟩ := mem_dom.mp hδ
          rcases ZFSet.mem_insert_iff.mp hv with hEq | hvr
          · have hδα : δ = α := (ZFSet.pair_inj.mp hEq).1
            exact hδα ▸ ((csIterPoset_le_iff (laverIterSpec M) h2In).mp hwp).2.2.1 hαp
          · exact ((csIterPoset_le_iff (laverIterSpec M) h2In).mp hwr).2.2.1 (mem_dom.mpr ⟨v, hvr⟩)
        · obtain ⟨v, hv⟩ := mem_dom.mp hδq
          rcases ZFSet.mem_insert_iff.mp hv with hEq | hvr
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq.symm
            rw [hqApp]; exact ((csIterPoset_le_iff (laverIterSpec M) h2In).mp hwp).2.2.2 α hα hαp
          · have hAppQ : apply q δ = apply r δ :=
              (apply_eq_of_mem ((mem_csIterP (laverIterSpec M) hα1In).mp hqP1).2.1
                (ZFSet.mem_insert_of_mem _ hvr)).trans (apply_eq_of_mem
                  ((mem_csIterP (laverIterSpec M) hαIn).mp (hGα.subset hrGα)).2.1 hvr).symm
            rw [hAppQ]
            exact ((csIterPoset_le_iff (laverIterSpec M) h2In).mp hwr).2.2.2 δ hδ2
              (mem_dom.mpr ⟨v, hvr⟩)
      have hqG : q ∈ G := hG.upward hwG hqP2 hwLeQ
      have hSpec := (exists_laverTriplesNameMap M).choose_spec
      refine ⟨opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k)), q, ?_, hqG, ?_⟩
      · unfold laverAllRealsName
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨mem_ran.mpr ⟨_, hSpec.2.2 α hα n hn k hk⟩, hqP2⟩,
          α, hα, n, hn, k, hk, q, hqP2, rfl, mem_dom.mpr ⟨apply p α, ZFSet.mem_insert _ _⟩,
          s', hs'FS, hss' hnk, by rw [hqRestr, hqApp]; exact hrLFS⟩
      · rw [val_opairName h0G, val_check h0G, val_opairName h0G, val_check h0G, val_check h0G]
    · -- `T = finSeqs ω` has stem `∅`, contradicting `(n, k) ∈ s`!
      have hEmpty : IsLaverStem (finSeqs ZFSet.omega.{u}) ∅ :=
        ⟨empty_mem_finSeqs_omega, fun _ _ => Or.inr (fun _ h => (ZFSet.notMem_empty _ h).elim),
          fun t ht _ N hNW => ⟨insert N N, ZFSet.omega_succ hNW, ZFSet.mem_insert _ _,
            snoc_mem_finSeqs ht (ZFSet.omega_succ hNW)⟩⟩
      have hs0 : s = ∅ := hSt.unique (fun _ h => h) hEmpty
      exact (ZFSet.notMem_empty _ (hs0 ▸ hnk)).elim

/-- For `α ∈ β ∈ ω₂^M`, `stageLaverReal M hα hG` already belongs to the intermediate model
`M[G_β]`. -/
private theorem stageLaverReal_mem_later (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) {α β : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In M.carrier) (hαβ : α ∈ β) :
    let hβIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    let hGβ := laverStageGeneric_isGeneric M hβIn hG
    stageLaverReal M hα hG ∈
      (M.extend (csIterPoset M (laverIterSpec M) hβIn) hGβ).carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P2 := laverIterPoset M
  have hβIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hGβ := laverStageGeneric_isGeneric M hβIn hG
  let Pβ := csIterPoset M (laverIterSpec M) hβIn
  let Gβ := laverStageGeneric M hβIn G
  obtain ⟨Φ, hΦM, hΦFunc, hΦApp⟩ := exists_omegaOpairNameMap (M := M.carrier)
    (TransitiveModel.empty_mem M.carrier)
  let τ := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    ∃ p ∈ Pβ.P, z = ZFSet.pair (opairName ∅ (check ∅ n) (check ∅ k)) p ∧
      ZFSet.pair (opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k))) p ∈
        laverAllRealsName M)
    (ZFSet.prod (ran Φ) Pβ.P)
  have hτM : τ ∈ M.carrier := by
    obtain ⟨hΨM, hΨFunc, hΨApp⟩ := (exists_laverTriplesNameMap M).choose_spec
    set Ψ := (exists_laverTriplesNameMap M).choose
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ k ∈ ρ 1, ∃ p ∈ ρ 2, ∃ cnk ∈ ρ 3,
          (∃ nk ∈ ρ 5, nk = ZFSet.pair n k ∧ ZFSet.pair nk cnk ∈ ρ 4 ∧
            ∃ t ∈ ρ 6, t = ZFSet.pair (ρ 10) nk ∧
              ∃ c ∈ ρ 7, ZFSet.pair t c ∈ ρ 8 ∧ ZFSet.pair c p ∈ ρ 9) ∧
          ρ 0 = ZFSet.pair cnk p) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.bex 9 ((PureDelta0.isPair 4 3 0).and ((PureDelta0.pair_mem 0 1 9).and
          (PureDelta0.bex 11 ((PureDelta0.isPair 16 1 0).and
            (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 15).and
              (PureDelta0.pair_mem 0 4 16)))))))).and (PureDelta0.isPair 0 1 4)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.omega.{u}, Pβ.P, ran Φ, Φ, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
        ran Ψ, Ψ, laverAllRealsName M, α] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.omega_mem
        · exact Pβ.P_mem
        · exact ran_mem hΦM
        · exact hΦM
        · exact TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem
        · exact TransitiveModel.prod_mem aleph2In_mem
            (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)
        · exact ran_mem hΨM
        · exact hΨM
        · exact laverAllRealsName_mem M
        · exact hTrans aleph2In_mem hα
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem (ran_mem hΦM) Pβ.P_mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn => exists_congr fun k =>
      and_congr_right fun hk => exists_congr fun p => and_congr_right fun _ => ?_
    constructor
    · rintro ⟨cnk, _, ⟨nk, _, rfl, hnkΦ, t, _, rfl, c, _, htΨ, hcp⟩, hEq⟩
      have hcEq : c = opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k)) :=
        (isFunction_of_isFunc hΨFunc).2 _ c _ htΨ (hΨApp α hα n hn k hk)
      have hcnkEq : cnk = opairName ∅ (check ∅ n) (check ∅ k) :=
        (isFunction_of_isFunc hΦFunc).2 _ cnk _ hnkΦ (hΦApp n hn k hk)
      exact ⟨hcnkEq ▸ hEq, hcEq ▸ hcp⟩
    · rintro ⟨hEq, hMem⟩
      have hΦp := hΦApp n hn k hk; have hΨp := hΨApp α hα n hn k hk
      exact ⟨_, mem_ran.mpr ⟨_, hΦp⟩, ⟨ZFSet.pair n k, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, rfl,
        hΦp, ZFSet.pair α (ZFSet.pair n k), ZFSet.pair_mem_prod.mpr ⟨hα,
          ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩⟩, rfl, _, mem_ran.mpr ⟨_, hΨp⟩, hΨp, hMem⟩, hEq⟩
  have hτName : IsName Pβ.P τ := by
    rw [isName_iff]; intro z hz
    obtain ⟨_, n, _, k, _, p, hpP, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, p, rfl, hpP, isName_opairName Pβ.one_mem_P (isName_check Pβ.one_mem_P n)
      (isName_check Pβ.one_mem_P k)⟩
  refine ⟨τ, hτM, hτName, ?_⟩
  ext z; rw [mem_val, ← mem_val_laverAllRealsName M hG hα, mem_val]
  have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
  have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
  constructor
  · rintro ⟨σ, p, hMem, hpGβ, rfl⟩
    obtain ⟨_, n, hn, k, hk, p', _, hEq, hAll⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    refine ⟨opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k)), p, hAll, hpGβ.2, ?_⟩
    rw [val_opairName h0G, val_check h0G, val_opairName h0G, val_check h0G, val_check h0G,
      val_opairName h0Gβ, val_check h0Gβ, val_check h0Gβ]
  · rintro ⟨σ, p, hMem, hpG, hValEq⟩
    unfold laverAllRealsName at hMem
    obtain ⟨_, α', hα', n, hn, k, hk, p', hp'P, hEq, hα'd, s, hsFS, hnk, hSt⟩ :=
      ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [val_opairName h0G, val_check h0G, val_opairName h0G, val_check h0G,
      val_check h0G] at hValEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hValEq.symm
    let pβ := restrict p β
    have hpβP : pβ ∈ Pβ.P := csIterP_restrict_mem (laverIterSpec M) (isOrdinal_aleph2In.mem hβ)
      (hTrans aleph2In_mem hβ) aleph2In_mem hp'P
    have hpβGβ : pβ ∈ Gβ :=
      ⟨hpβP, hG.upward hpG (csIterP_mono (laverIterSpec M) (hTrans aleph2In_mem hβ)
        aleph2In_mem (isOrdinal_aleph2In.isTransitive _ hβ) hpβP)
        (csIter_le_restrict_self (laverIterSpec M) hβIn (ZFSet.mem_insert _ _)
          (isOrdinal_aleph2In.isTransitive _ hβ) hp'P)⟩
    have hRestrEq : restrict pβ α = restrict p α :=
      restrict_restrict_of_subset ((isOrdinal_aleph2In.mem hβ).isTransitive α hαβ)
    have hAppEq : apply pβ α = apply p α := apply_eq_of_mem
      ((mem_csIterP (laverIterSpec M) hβIn).mp hpβP).2.1
      (pair_mem_restrict.mpr ⟨pair_apply_mem
        ((mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hp'P).2.1 hα'd, hαβ⟩)
    have hαdβ : α ∈ dom pβ := mem_dom.mpr ⟨apply p α, pair_mem_restrict.mpr ⟨pair_apply_mem
      ((mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hp'P).2.1 hα'd, hαβ⟩⟩
    have hpβP2 : pβ ∈ P2.P := csIterP_mono (laverIterSpec M) (hTrans aleph2In_mem hβ)
      aleph2In_mem (isOrdinal_aleph2In.isTransitive _ hβ) hpβP
    have hSpecΨ := (exists_laverTriplesNameMap M).choose_spec
    have hInAll : ZFSet.pair (opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k))) pβ ∈
        laverAllRealsName M := by
      unfold laverAllRealsName
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_ran.mpr ⟨_, hSpecΨ.2.2 α hα n hn k hk⟩, hpβP2⟩,
        α, hα, n, hn, k, hk, pβ, hpβP2, rfl, hαdβ, s, hsFS, hnk,
        by rw [hRestrEq, hAppEq]; exact hSt⟩
    refine ⟨opairName ∅ (check ∅ n) (check ∅ k), pβ, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨_, hΦApp n hn k hk⟩, hpβP⟩,
        n, hn, k, hk, pβ, hpβP, rfl, hInAll⟩, hpβGβ, ?_⟩
    rw [val_opairName h0Gβ, val_check h0Gβ, val_check h0Gβ]

/-- If CH holds in `M`, then `ω₂` injects into `𝒫^{M[G]}(ω)` inside `M[G]`. -/
theorem laverIter_aleph2_injects_powerset_omega (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let MG := (M.extend (laverIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (laverIterPoset M) hG).model
    HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
  have : TransitiveModel M.carrier := M.model
  let P2 := laverIterPoset M
  let MG := (M.extend P2 hG).carrier
  have : TransitiveModel MG := (M.extend P2 hG).model
  have h2Eq : aleph2In MG = aleph2In M.carrier := proper_and_aleph2CC_preserves_alephNat M P2
    (laverIterPoset_isProper M) (laverIterPoset_hasAleph2CC M hCH) hG 2
  let R := val G (laverAllRealsName M)
  have hRMG : R ∈ MG := ⟨laverAllRealsName M, laverAllRealsName_mem M,
    isName_laverAllRealsName M, rfl⟩
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ MG := TransitiveModel.prod_mem hW hW
  have hPWW : TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∈ MG :=
    TransitiveModel.powersetIn_mem hWW
  have h2MG : aleph2In M.carrier ∈ MG := h2Eq ▸ aleph2In_mem
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M.carrier,
    ∃ L ∈ TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      pr = ZFSet.pair α L ∧
      (∀ z ∈ L, z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∧ ZFSet.pair α z ∈ R) ∧
      ∀ z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ZFSet.pair α z ∈ R → z ∈ L)
    (ZFSet.prod (aleph2In M.carrier)
      (TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))
  have hfMG : f ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ L ∈ ρ 2, ρ 0 = ZFSet.pair α L ∧
          (∀ z ∈ L, z ∈ ρ 3 ∧ ZFSet.pair α z ∈ ρ 4) ∧
          ∀ z ∈ ρ 3, ZFSet.pair α z ∈ ρ 4 → z ∈ L) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 2 0 7))).and
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 7).imp (PureDelta0.mem 0 1))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := MG)
      [aleph2In M.carrier,
        TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, R] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h2MG hPWW)
  have hSliceEq : ∀ {α} (hα : α ∈ aleph2In M.carrier),
      ZFSet.sep (fun z => ZFSet.pair α z ∈ R) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) =
        stageLaverReal M hα hG := by
    intro α hα; ext z
    rw [ZFSet.mem_sep, mem_val_laverAllRealsName M hG hα]
    have hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
    have hGα := laverStageGeneric_isGeneric M hαIn hG
    have : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
      (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
    exact ⟨fun h => h.2, fun h => by
      obtain ⟨n, hn, k, hk, rfl, _⟩ :=
        (mem_val_laverRealName (stageLaverFilter_isGeneric M hα hG)).mp h
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, h⟩⟩
  have hfInj : HasInjectionIn MG (aleph2In M.carrier)
      (TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) := by
    refine ⟨f, hfMG, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun α₁ hα₁ α₂ hα₂ L _ h1 h2 => ?_⟩
    · let L := ZFSet.sep (fun z => ZFSet.pair α z ∈ R) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      have hLMG : L ∈ MG := TransitiveModel.sep_mem_of_definable
        (((PureDelta0.pair_mem 1 0 2).toDefinable1 [α, R] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact TransitiveModel.trans h2MG hα
            · exact hRMG).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hWW
      have hLP : L ∈ TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
        (TransitiveModel.mem_powersetIn hWW).mpr ⟨hLMG, ZFSet.sep_subset⟩
      refine ⟨L, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hLP⟩, α, hα, L, hLP, rfl,
        fun z hz => ZFSet.mem_sep.mp hz, fun z hz hR => ZFSet.mem_sep.mpr ⟨hz, hR⟩⟩,
        fun L' hL' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hL'1, hL'2⟩ := ZFSet.mem_sep.mp hL'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext z; rw [ZFSet.mem_sep]; exact ⟨hL'1 z, fun ⟨h1, h2⟩ => hL'2 z h1 h2⟩
    · obtain ⟨_, _, _, _, _, hEq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hL1 : L = ZFSet.sep (fun z => ZFSet.pair α₁ z ∈ R)
          (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := ZFSet.ext fun z =>
        by rw [ZFSet.mem_sep]; exact ⟨h1a z, fun ⟨hz, hR⟩ => h1b z hz hR⟩
      have hL2 : L = ZFSet.sep (fun z => ZFSet.pair α₂ z ∈ R)
          (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := ZFSet.ext fun z =>
        by rw [ZFSet.mem_sep]; exact ⟨h2a z, fun ⟨hz, hR⟩ => h2b z hz hR⟩
      have hEqReal : ZFSet.sep (fun z => ZFSet.pair α₁ z ∈ R)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) =
          ZFSet.sep (fun z => ZFSet.pair α₂ z ∈ R)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := hL1.symm.trans hL2
      rw [hSliceEq hα₁, hSliceEq hα₂] at hEqReal
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hα₁)
          (isOrdinal_aleph2In.mem hα₂) with hlt | heq | hgt
      · have hIn2 : stageLaverReal M hα₂ hG ∈ _ :=
          hEqReal ▸ stageLaverReal_mem_later M hG hα₁ hα₂ hlt
        exact (laverReal_not_mem_ground _ (stageLaverFilter_isGeneric M hα₂ hG) hIn2).elim
      · exact heq
      · have hIn1 : stageLaverReal M hα₁ hG ∈ _ :=
          hEqReal.symm ▸ stageLaverReal_mem_later M hG hα₂ hα₁ hgt
        exact (laverReal_not_mem_ground _ (stageLaverFilter_isGeneric M hα₁ hG) hIn1).elim
  dsimp only; rw [h2Eq]
  exact hasInjectionIn_trans h2MG hPWW (TransitiveModel.powersetIn_mem hW) hfInj
    (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega)

end

end TopologyByExample.Forcing
