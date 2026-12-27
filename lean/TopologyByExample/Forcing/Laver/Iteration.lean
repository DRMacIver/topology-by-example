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
public import TopologyByExample.Forcing.Laver.IterandNames
public import TopologyByExample.Forcing.Proper.AlephTwoChain
public import TopologyByExample.Forcing.Proper.Laver

/-!
# The countable support iteration of Laver forcing

The countable support iteration of length `ω₂` whose iterand at each stage is Laver forcing of the
extension by that stage. It is proper in `M`, and it has the `ℵ₂`-chain condition if CH holds in
`M`. If GCH holds in `M`, then `2^ℵ₀` and `2^ℵ₁` are at most `ℵ₂` and `2^ℵ₂` is at most `ℵ₃` in the
extension.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

section

/-- The names for Laver forcing of the extension by `P`, where `P.one = ∅`. -/
noncomputable def laverStageForced (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅) :
    ForcedPosetData M P where
  B := laverNiceB M.carrier P.P P.le
  qP := laverStageQP M.carrier P.P P.le
  qLe := laverStageQle M.carrier P.P P.le
  qOne := check (∅ : ZFSet.{u}) (finSeqs ZFSet.omega.{u})
  B_mem := laverNiceB_mem P.P_mem P.le_mem
  Q_P_mem := laverStageQP_mem P.P_mem P.le_mem
  Q_le_mem := laverStageQle_mem P.P_mem P.le_mem
  Q_one_mem := by
    have : TransitiveModel M.carrier := M.model
    exact check_mem (TransitiveModel.empty_mem M.carrier)
      (finSeqs_mem_of_mem TransitiveModel.omega_mem)
  B_names := fun _ hτ => isName_of_mem_laverNiceB P hOne hτ
  Q_P_name := by
    rw [isName_iff]; intro z hz
    obtain ⟨_, τ, hτ, p, hp, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨τ, p, rfl, hp, isName_of_mem_laverNiceB P hOne hτ⟩
  Q_le_name := by
    rw [isName_iff]; intro z hz
    obtain ⟨_, τ₁, h1, τ₂, h2, p, hp, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, p, rfl, hp, isName_opairName (hOne ▸ P.one_mem_P)
      (isName_of_mem_laverNiceB P hOne h1) (isName_of_mem_laverNiceB P hOne h2)⟩
  Q_one_name := isName_check (hOne ▸ P.one_mem_P) (finSeqs ZFSet.omega.{u})
  Q_one_mem_B := check_finSeqs_mem_laverNiceB P hOne
  evalPoset := fun {G} hG => by
    have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
    exact ⟨laverPoset (M.extend P hG).carrier, (val_laverStageQP M P hOne hG).symm,
      (val_laverStageQle M P hOne hG).symm,
      (val_check (hOne ▸ hG.one_mem) (finSeqs ZFSet.omega.{u})).symm⟩
  B_full := fun r hrP σ hσM hσName hFM => by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨τ, hτB, hτEq⟩ := exists_laverNiceB_equiv M P hOne hσM hσName
    have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
    have hτName := isName_of_mem_laverNiceB P hOne hτB
    refine ⟨τ, hτB, (forcesEq_iff_forall_generic M P hrP hτM hσM hτName hσName).mpr
      fun G hG hrG => ?_⟩
    have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
    have hMemQP : val G σ ∈ val G (laverStageQP M.carrier P.P P.le) :=
      (truth_mem hG hσM (laverStageQP_mem P.P_mem P.le_mem) hσName (by
        rw [isName_iff]; intro z hz
        obtain ⟨_, τ', hτ', p', hp', rfl, _⟩ := ZFSet.mem_sep.mp hz
        exact ⟨τ', p', rfl, hp', isName_of_mem_laverNiceB P hOne hτ'⟩)).mpr ⟨r, hrG, hFM⟩
    rw [val_laverStageQP M P hOne hG, mem_laverP] at hMemQP
    rw [hτEq G hG]; ext x; rw [ZFSet.mem_inter]
    exact ⟨fun h => h.1, fun hx => ⟨hx, hMemQP.2.1 hx⟩⟩

/-- The countable support iteration of Laver forcing of length `ω₂^M`. -/
noncomputable def laverIterSpec (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := by have : TransitiveModel M.carrier := M.model; exact aleph2In_mem
  κ_ord := by have : TransitiveModel M.carrier := M.model; exact isOrdinal_aleph2In
  stageB := fun _ P le =>
    haveI : TransitiveModel M.carrier := M.model; laverNiceB M.carrier P le
  stageQP := fun _ P le =>
    haveI : TransitiveModel M.carrier := M.model; laverStageQP M.carrier P le
  stageQle := fun _ P le =>
    haveI : TransitiveModel M.carrier := M.model; laverStageQle M.carrier P le
  stageQone := fun _ _ _ => check (∅ : ZFSet.{u}) (finSeqs ZFSet.omega.{u})
  stageB_mem := fun _ _ _ _ hP hle =>
    haveI : TransitiveModel M.carrier := M.model; laverNiceB_mem hP hle
  stageQP_mem := fun _ _ _ _ hP hle =>
    haveI : TransitiveModel M.carrier := M.model; laverStageQP_mem hP hle
  stageQle_mem := fun _ _ _ _ hP hle =>
    haveI : TransitiveModel M.carrier := M.model; laverStageQle_mem hP hle
  stageQone_mem := fun _ _ _ _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    exact check_mem (TransitiveModel.empty_mem M.carrier)
      (finSeqs_mem_of_mem TransitiveModel.omega_mem)
  stageB_def := by
    have : TransitiveModel M.carrier := M.model
    exact ((definable_laverNiceB M.carrier).reindex (fun | 0 => 1 | 1 => 2 | _ => 3)).of_iff
      fun _ _ => Iff.rfl
  stageQP_def := by
    have : TransitiveModel M.carrier := M.model
    exact ((definable_laverStageQP M.carrier).reindex (fun | 0 => 1 | 1 => 2 | _ => 3)).of_iff
      fun _ _ => Iff.rfl
  stageQle_def := by
    have : TransitiveModel M.carrier := M.model
    exact ((definable_laverStageQle M.carrier).reindex (fun | 0 => 1 | 1 => 2 | _ => 3)).of_iff
      fun _ _ => Iff.rfl
  stage_forced := fun _ _ P hOne => ⟨laverStageForced M P hOne, rfl, rfl, rfl, rfl⟩

/-- The length-`ω₂^M` countable-support Laver iteration poset `laverIterPoset M`. -/
noncomputable def laverIterPoset (M : CTM.{u}) : ForcingPoset M.carrier :=
  csIterPoset M (laverIterSpec M) (ZFSet.mem_insert _ _)

/-- Every stage of `laverIterSpec M` evaluates to `laverPoset M[K]`. -/
theorem laverIterStageQ_eval (M : CTM.{u}) {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    let Q := (csIterStageQ M (laverIterSpec M) hγ).eval hK
    let MK := (M.extend (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) hK).carrier
    haveI : TransitiveModel MK :=
      (M.extend (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) hK).model
    Q.P = laverP MK ∧ Q.le = laverLe MK ∧ Q.one = finSeqs ZFSet.omega.{u} := by
  let Pγ := csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let Qγ := csIterStageQ M (laverIterSpec M) hγ
  have hQP := csIterStageQ_QP (laverIterSpec M) hγ
  have hQle := csIterStageQ_Qle (laverIterSpec M) hγ
  have hQone := csIterStageQ_Qone (laverIterSpec M) hγ
  have h0K : (∅ : ZFSet.{u}) ∈ K := hK.one_mem
  refine ⟨by rw [Qγ.eval_P hK, hQP]; exact val_laverStageQP M Pγ rfl hK,
    by rw [Qγ.eval_le hK, hQle]; exact val_laverStageQle M Pγ rfl hK,
    by rw [Qγ.eval_one hK, hQone]; exact val_check h0K (finSeqs ZFSet.omega.{u})⟩

/-- Every iterand of `laverIterSpec M` is forced to be proper. -/
theorem laverIterSpec_allProper (M : CTM.{u}) : CSIterAllProper M (laverIterSpec M) := by
  intro γ hγ K hK
  let Pγ := csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let MK := (M.extend Pγ hK).carrier
  have : TransitiveModel MK := (M.extend Pγ hK).model
  obtain ⟨hQP, hQle, hQone⟩ := laverIterStageQ_eval M hγ hK
  have hEq : (csIterStageQ M (laverIterSpec M) hγ).eval hK = laverPoset MK := by
    cases hQ : (csIterStageQ M (laverIterSpec M) hγ).eval hK with
    | mk P le one _ _ _ _ _ _ _ _ =>
      simp only [hQ] at hQP hQle hQone
      subst hQP; subst hQle; subst hQone; rfl
  rw [hEq]
  exact laverPoset_isProper

/-- The iteration of Laver forcing satisfies the isomorphism condition of the theorem on the
`ℵ₂`-chain condition. -/
theorem laverIterSpec_isoFixed (M : CTM.{u}) : CSIterStageIsoFixed M (laverIterSpec M) :=
  csIterStageIsoFixed_of_finSeqs M _ fun γ hγ K hK T hT => by
    rw [(laverIterStageQ_eval M hγ hK).1, mem_laverP] at hT
    exact hT.2.1

/-- `laverIterPoset M` is proper in `M`. -/
theorem laverIterPoset_isProper (M : CTM.{u}) : IsProperIn M.carrier (laverIterPoset M) :=
  csIter_isProper (laverIterSpec M) (laverIterSpec_allProper M)

/-- If CH holds in `M`, then `laverIterPoset M` has the `ℵ₂`-chain condition in `M`. -/
theorem laverIterPoset_hasAleph2CC (M : CTM.{u}) (hCH : CHIn M.carrier) :
    HasAleph2CC M.carrier (laverIterPoset M) :=
  (hasKappaCC_aleph2In_iff (laverIterPoset M)).mp
    (csIter_hasAleph2CC_of_ch (laverIterSpec M) hCH
      (laverIterSpec_allProper M) (laverIterSpec_isoFixed M))

end

/-- Cardinal upper bounds in `M[G]` for `G` generic for `laverIterPoset M` under `GCH`:
`𝒫^{M[G]}(ω₁) ↪ ω₂`, `𝒫^{M[G]}(ω) ↪ ω₂`, and `𝒫^{M[G]}(ω₂) ↪ ω₃`. -/
theorem laverIter_cardinal_upper_bounds (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let MG := (M.extend (laverIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (laverIterPoset M) hG).model
    HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega.{u}) (aleph2In MG) ∧
    HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph2In MG)) (aleph3In MG) :=
  csIter_cardinal_upper_bounds (laverIterSpec M)
    (laverIterPoset_hasAleph2CC M (gchIn_implies_chIn hGCH)) (fun _ _ _ => rfl)
    (laverIterPoset_isProper M) hGCH hG

end TopologyByExample.Forcing
