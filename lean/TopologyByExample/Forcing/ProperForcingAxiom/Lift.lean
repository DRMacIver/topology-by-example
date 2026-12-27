/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.LargeCardinals.StageClosure
public import TopologyByExample.Forcing.LargeCardinals.UltrapowerSubsets
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.ProperForcingAxiom.Ultrapower
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Lifting the embedding to a generic extension

Let `κ` be supercompact in `M`, and let `G` be generic over `M` for the iteration guided by a
function from `κ` to `V_κ`. Let `G*` be generic over the ultrapower for the image of the iteration,
with `G ⊆ G*`. Then the ultrapower embedding extends to an elementary embedding of the extension by
`G` into the extension by `G*`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Inside the ultrapower `N_U`, the function `jLam : λ → j_U '' λ` sending `α ↦ j_U α` belongs to
`N_U.carrier`. -/
theorem exists_jLamFun_mem_ultrapower (M : CTM.{u}) {κ lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) :
    ∃ jLam ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier,
      IsFunction jLam ∧ dom jLam = lam ∧
      ∀ α ∈ lam, apply jLam α = ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU α := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  let S := ultCollapse hSC.1 hSC.2.1 hlamM hU
    (Quotient.mk (ultSetoid M.carrier hSC.1 hlamM hU) (idUltFun hSC.1 hlamM))
  have hSN : S ∈ N_U.carrier := ⟨Quotient.mk _ (idUltFun hSC.1 hlamM), rfl⟩
  have hSOrd : ∀ w ∈ S, ZFSet.IsOrdinal w := fun w hw => by
    obtain ⟨α, hα, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hw
    exact ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU (TransitiveModel.trans hlamM hα)
      (hlamOrd.mem hα)
  have hColEq : ∀ α ∈ lam, ordCollapse S (j_U α) = α := by
    intro α; induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      ext z; rw [mem_ordCollapse]
      constructor
      · rintro ⟨w, hwLt, hwS, rfl⟩
        obtain ⟨β, hβ, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hwS
        have hβα : β ∈ α := (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
          (TransitiveModel.trans hlamM hβ) (TransitiveModel.trans hlamM hα)).mp hwLt
        rw [ih β hβα hβ]; exact hβα
      · intro hzα
        have hzLam : z ∈ lam := hlamOrd.isTransitive.mem_trans hzα hα
        exact ⟨j_U z, (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
            (TransitiveModel.trans hlamM hzLam) (TransitiveModel.trans hlamM hα)).mpr hzα,
          (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mpr ⟨z, hzLam, rfl⟩, ih z hzα hzLam⟩
  have hOTEq : ordType S = lam := by
    ext α; rw [mem_ordType]
    constructor
    · rintro ⟨w, hwS, rfl⟩
      obtain ⟨β, hβ, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hwS
      rwa [hColEq β hβ]
    · intro hα
      exact ⟨j_U α, (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mpr ⟨α, hα, rfl⟩,
        hColEq α hα⟩
  obtain ⟨_, f, hfN, hfBij, hfApp⟩ := ordCollapse_graph_mem (M := N_U.carrier) hSN hSOrd
  rw [hOTEq] at hfBij
  have hlamN : lam ∈ N_U.carrier := ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hlamM hlamOrd
  let jLam := ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ w ∈ S, pr = ZFSet.pair α w ∧ ZFSet.pair w α ∈ f)
    (ZFSet.prod lam S)
  have hjLamN : jLam ∈ N_U.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ w ∈ ρ 2, ρ 0 = ZFSet.pair α w ∧ ZFSet.pair w α ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.pair_mem 0 1 5)))
    have hD := hRaw.toDefinable1 (M := N_U.carrier) [lam, S, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hlamN hSN)
  have hjLamMem : ∀ α w, ZFSet.pair α w ∈ jLam ↔ α ∈ lam ∧ w = j_U α := fun α w => by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hα, hwS⟩, α', _, w', _, hEq, hw'α'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨β, hβ, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hwS
      have hαEq : α = β := ((apply_eq_of_mem (isFunction_of_isFunc hfBij.1.1) hw'α').symm.trans
        (hfApp _ hwS)).trans (hColEq β hβ)
      exact ⟨hα, hαEq.symm ▸ rfl⟩
    · rintro ⟨hα, rfl⟩
      have hwS : j_U α ∈ S := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mpr ⟨α, hα, rfl⟩
      have hMemF : ZFSet.pair (j_U α) α ∈ f := by
        have h1 := pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
          ((dom_eq_of_isFunc hfBij.1.1).symm ▸ hwS)
        rwa [hfApp _ hwS, hColEq α hα] at h1
      exact ⟨⟨hα, hwS⟩, α, hα, j_U α, hwS, rfl, hMemF⟩
  have hjFn : IsFunction jLam :=
    ⟨fun pr hpr => let ⟨α, _, w, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr); ⟨α, w, hE⟩,
     fun α w₁ w₂ h1 h2 => ((hjLamMem α w₁).mp h1).2.trans ((hjLamMem α w₂).mp h2).2.symm⟩
  have hjDom : dom jLam = lam := by
    ext α; rw [mem_dom]
    exact ⟨fun ⟨w, hw⟩ => ((hjLamMem α w).mp hw).1,
      fun hα => ⟨j_U α, (hjLamMem α (j_U α)).mpr ⟨hα, rfl⟩⟩⟩
  exact ⟨jLam, hjLamN, hjFn, hjDom,
    fun α hα => apply_eq_of_mem hjFn ((hjLamMem α (j_U α)).mpr ⟨hα, rfl⟩)⟩

/-- Check names of elements of `V_κ^M` stay in `V_κ^M` (for supercompact `κ`). -/
theorem check_mem_vStageIn_of_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) :
    ∀ x ∈ vStageIn M κ, check (∅ : ZFSet.{u}) x ∈ vStageIn M κ := by
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκCard := hκReg.1
  have hκOrd := hκCard.1
  have h0V : (∅ : ZFSet.{u}) ∈ vStageIn M κ := empty_mem_vStageIn hκM hWκ hκOrd
  have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ :=
    fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
  intro x; induction x using ZFSet.inductionOn with
  | h x ih =>
    intro hxV
    obtain ⟨hxM, hxRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hxV
    have hCkM : check (∅ : ZFSet.{u}) x ∈ M := check_mem (TransitiveModel.empty_mem M) hxM
    have hSubV : check (∅ : ZFSet.{u}) x ⊆ vStageIn M κ := fun pr hpr => by
      obtain ⟨y, hyx, rfl⟩ := mem_check.mp hpr
      have hyV : y ∈ vStageIn M κ := vStageIn_trans hκM hκOrd hxV hyx
      exact pair_mem_vStageIn hκM hWκ hκCard (ih y hyx hyV) h0V
    have hxRkMem : x.rank.toZFSet ∈ κ := by
      rw [← hκOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hxRk, rfl⟩
    obtain ⟨γ, hγκ, hVInj⟩ := hSmallV x.rank.toZFSet hxRkMem
    have hxSubV : x ⊆ vStageIn M x.rank.toZFSet := fun y hyx =>
      (mem_vStageIn_iff (TransitiveModel.trans hκM hxRkMem) (hκOrd.mem hxRkMem)).mpr
        ⟨TransitiveModel.trans hxM hyx,
          by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hyx⟩
    have hxInjγ : HasInjectionIn M x γ :=
      hasInjectionIn_trans hxM (vStageIn_mem (TransitiveModel.trans hκM hxRkMem))
        (TransitiveModel.trans hκM hγκ) (hasInjectionIn_of_subset hxM hxSubV) hVInj
    have hCkInjX : HasInjectionIn M (check (∅ : ZFSet.{u}) x) x := by
      have hCkDef := definable2_check (M := M) (TransitiveModel.empty_mem M)
      let proj := ZFSet.sep (fun pr => ∃ y ∈ x, ∃ z ∈ check (∅ : ZFSet.{u}) x,
          z = ZFSet.pair (check ∅ y) ∅ ∧ pr = ZFSet.pair z y) (ZFSet.prod (check ∅ x) x)
      have hProjM : proj ∈ M := by
        have hP : Definable1 M (fun pr => ∃ y ∈ x, ∃ z ∈ check (∅ : ZFSet.{u}) x,
            (∃ c ∈ M, c = check ∅ y ∧ z = ZFSet.pair c ∅) ∧ pr = ZFSet.pair z y) :=
          (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hxM
            (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hCkM
              ((DefinablePred.ex
                ((hCkDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                  ((Delta0Pred.isPair (TransitiveModel.trans (M := M))
                    (TransitiveModel.nonempty (M := M)) 1 0 2).spec
                    (TransitiveModel.empty_mem M)).toDefinable)).and
                (Delta0Pred.isPair (TransitiveModel.trans (M := M))
                  (TransitiveModel.nonempty (M := M)) 0 1 2).toDefinable))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun pr _ => ?_)
          (TransitiveModel.prod_mem hCkM hxM)
        exact exists_congr fun y => and_congr_right fun hy =>
          exists_congr fun z => and_congr_right fun _ => and_congr_left fun _ =>
            ⟨fun ⟨_, _, rfl, hE⟩ => hE, fun hE =>
              ⟨check ∅ y, check_mem (TransitiveModel.empty_mem M) (TransitiveModel.trans hxM hy),
               rfl, hE⟩⟩
      refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ y _ h1 h2 => ?_⟩
      · obtain ⟨y, hyx, hEq⟩ := mem_check.mp hz
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hyx⟩, y, hyx, z, hz, hEq, rfl⟩,
          fun y' hy' => ?_⟩
        obtain ⟨_, y'', _, z', _, hEq', hPr⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
        exact check_inj_pfa (ZFSet.pair_inj.mp (hEq'.symm.trans hEq)).1
      · obtain ⟨_, _, _, _, _, hE1, hP1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hE2, hP2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
        exact hE1.trans hE2.symm
    exact mem_vStageIn_of_subset_and_small hκM hWκ hκReg hCkM hSubV
      ⟨γ, hγκ, hasInjectionIn_trans hCkM hxM (TransitiveModel.trans hκM hγκ) hCkInjX hxInjγ⟩

/-- Given `j_U : M ≺ N_U` with `j_U (P_κ) = P_{κ'}^{N_U}`, `∀ p ∈ P_κ, j_U p = p`, and `G*`
generic for `P_{κ'}^{N_U}` over `N_U` extending `G_κ`, the embedding `j_U` lifts to an elementary
embedding `j_U⁺ : M[G_κ] ≺ N_U[G*]` satisfying `j_U⁺ (val G_κ τ) = val G* (j_U τ)` and fixing
`V_κ^M`. -/
theorem ultrapower_generic_lift (M : CTM.{u}) {κ f lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    {G_κ G_full : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) G_κ)
    (hG_full : IsGeneric
      (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) G_full)
    (hExt : ∀ p ∈ G_κ, p ∈ G_full) :
    ∃ liftEmb : ZFSet.{u} → ZFSet.{u},
      (∀ τ ∈ M.carrier, IsName (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P τ →
        liftEmb (val G_κ τ) =
          val G_full (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU τ)) ∧
      (∀ x ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier,
        liftEmb x ∈ ((ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).extend
          (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
            (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
            (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
            (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) hG_full).carrier) ∧
      (∀ φ ρ, (∀ i, ρ i ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier) →
        (Realize (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier φ ρ ↔
          Realize ((ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).extend
            (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
              (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
              (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
              (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) hG_full).carrier
            φ (liftEmb ∘ ρ))) ∧
      (∀ x ∈ vStageIn M.carrier κ, liftEmb x = x) := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hSC.1 hSC.2.1 hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM
  let Pκ' := pfaIterPoset N_U (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
    (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
    (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)
  obtain ⟨_, hjP, hjLe, _, _, hjFixP⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamOrd hκLam hU
  have hjName : ∀ τ ∈ M.carrier, IsName Pκ.P τ → IsName Pκ'.P (j_U τ) := fun τ hτM hτN => by
    have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isNameF 0 1)
      (envCons Pκ.P (envCons τ (fun _ => ∅))) (fun i => by
        rcases i with _ | _ | i
        · exact Pκ.P_mem
        · exact hτM
        · exact TransitiveModel.empty_mem M.carrier)).mp
      ((realize_isNameF Pκ.P_mem hτM).mpr hτN)
    have hP' : (j_U ∘ envCons Pκ.P (envCons τ (fun _ => ∅))) 0 = Pκ'.P := hjP
    have hτ' : (j_U ∘ envCons Pκ.P (envCons τ (fun _ => ∅))) 1 = j_U τ := rfl
    have hR' := (realize_isNameF (hP'.symm ▸ Pκ'.P_mem)
      (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hτM)).mp hR
    rwa [hP', hτ'] at hR'
  have hElemNames : ∀ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) → (∀ i, IsName Pκ.P (ρ i)) →
      (Realize (M.extend Pκ hG_κ).carrier φ (val G_κ ∘ ρ) →
        Realize (N_U.extend Pκ' hG_full).carrier φ (val G_full ∘ (j_U ∘ ρ))) := by
    intro φ ρ hρM hρN hReal
    obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG_κ φ hρM hρN).mp hReal
    have hpP : p ∈ Pκ.P := hG_κ.subset hpG
    have hpM : p ∈ M.carrier := TransitiveModel.trans Pκ.P_mem hpP
    have hRFM : Realize M.carrier (ZFFormula.forcesF φ)
        (envCons Pκ.P (envCons Pκ.le (envCons p ρ))) :=
      (realize_forcesF Pκ φ hρM).mpr hpF
    have hRFN := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.forcesF φ)
      (envCons Pκ.P (envCons Pκ.le (envCons p ρ))) (fun i => by
        rcases i with _ | _ | _ | i
        · exact Pκ.P_mem
        · exact Pκ.le_mem
        · exact hpM
        · exact hρM i)).mp hRFM
    have hEnvEq : (j_U ∘ envCons Pκ.P (envCons Pκ.le (envCons p ρ))) =
        envCons Pκ'.P (envCons Pκ'.le (envCons p (j_U ∘ ρ))) := by
      funext i; rcases i with _ | _ | _ | i
      · exact hjP
      · exact hjLe
      · exact hjFixP p hpP
      · rfl
    rw [hEnvEq] at hRFN
    have hpF' : Forces Pκ' φ p (j_U ∘ ρ) :=
      (realize_forcesF Pκ' φ (fun i => ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU
        (hρM i))).mp hRFN
    exact (truth_lemma hG_full φ (fun i => ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU (hρM i))
      (fun i => hjName (ρ i) (hρM i) (hρN i))).mpr ⟨p, hExt p hpG, hpF'⟩
  have hElemNamesIff : ∀ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) → (∀ i, IsName Pκ.P (ρ i)) →
      (Realize (M.extend Pκ hG_κ).carrier φ (val G_κ ∘ ρ) ↔
        Realize (N_U.extend Pκ' hG_full).carrier φ (val G_full ∘ (j_U ∘ ρ))) := fun φ ρ hρM hρN =>
    ⟨hElemNames φ ρ hρM hρN, fun h => by
      by_contra hNot; exact hElemNames (.not φ) ρ hρM hρN hNot h⟩
  have hWellDef : ∀ τ₁ ∈ M.carrier, IsName Pκ.P τ₁ → ∀ τ₂ ∈ M.carrier, IsName Pκ.P τ₂ →
      val G_κ τ₁ = val G_κ τ₂ → val G_full (j_U τ₁) = val G_full (j_U τ₂) :=
    fun τ₁ h1M h1N τ₂ h2M h2N hEq =>
      hElemNames (.eq 0 1) (envCons τ₁ (envCons τ₂ (fun _ => ∅)))
        (fun | 0 => h1M | 1 => h2M | _ + 2 => TransitiveModel.empty_mem M.carrier)
        (fun | 0 => h1N | 1 => h2N | _ + 2 => isName_empty Pκ.P) hEq
  let liftEmb : ZFSet.{u} → ZFSet.{u} := fun x =>
    open Classical in
    if h : x ∈ (M.extend Pκ hG_κ).carrier then val G_full (j_U (Classical.choose h)) else ∅
  have hLiftVal : ∀ τ ∈ M.carrier, IsName Pκ.P τ → liftEmb (val G_κ τ) = val G_full (j_U τ) := by
    intro τ hτM hτN
    have hMem : val G_κ τ ∈ (M.extend Pκ hG_κ).carrier := ⟨τ, hτM, hτN, rfl⟩
    dsimp only [liftEmb]; simp only [hMem]
    have hSp := Classical.choose_spec hMem
    exact hWellDef _ hSp.1 hSp.2.1 τ hτM hτN hSp.2.2
  have hLiftMem : ∀ x ∈ (M.extend Pκ hG_κ).carrier,
      liftEmb x ∈ (N_U.extend Pκ' hG_full).carrier := by
    rintro _ ⟨τ, hτM, hτN, rfl⟩
    rw [hLiftVal τ hτM hτN]
    exact ⟨j_U τ, ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hτM, hjName τ hτM hτN, rfl⟩
  have hLiftElem : ∀ φ ρ, (∀ i, ρ i ∈ (M.extend Pκ hG_κ).carrier) →
      (Realize (M.extend Pκ hG_κ).carrier φ ρ ↔
        Realize (N_U.extend Pκ' hG_full).carrier φ (liftEmb ∘ ρ)) := fun φ ρ hρ => by
    let σ : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => (Classical.choose_spec (hρ i)).1
    have hσN : ∀ i, IsName Pκ.P (σ i) := fun i => (Classical.choose_spec (hρ i)).2.1
    have hσVal : val G_κ ∘ σ = ρ := funext fun i => (Classical.choose_spec (hρ i)).2.2
    have hLiftEq : liftEmb ∘ ρ = val G_full ∘ (j_U ∘ σ) :=
      funext fun i => by
        rw [Function.comp_apply, ← (Classical.choose_spec (hρ i)).2.2]
        exact hLiftVal _ (hσM i) (hσN i)
    rw [hLiftEq, ← hσVal]
    exact hElemNamesIff φ σ hσM hσN
  have hLiftFix : ∀ x ∈ vStageIn M.carrier κ, liftEmb x = x := fun x hxV => by
    have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M.carrier (vStageIn M.carrier α) γ :=
      fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
    have hCkV : check (∅ : ZFSet.{u}) x ∈ vStageIn M.carrier κ :=
      check_mem_vStageIn_of_mem hSC x hxV
    have hCkM : check (∅ : ZFSet.{u}) x ∈ M.carrier :=
      ((mem_vStageIn_iff hSC.1 hSC.2.2.1.1.1).mp hCkV).1
    have h0Gκ : (∅ : ZFSet.{u}) ∈ G_κ := hG_κ.one_mem
    have h0GF : (∅ : ZFSet.{u}) ∈ G_full := hG_full.one_mem
    have h1 := hLiftVal (check (∅ : ZFSet.{u}) x) hCkM (isName_check Pκ.one_mem_P x)
    rw [val_check h0Gκ] at h1
    change liftEmb x = val G_full (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU (check ∅ x)) at h1
    rw [j_U_eq_self_of_mem_vStageIn hSC.1 hSC.2.1 hSC.2.2.1.1.1 hSmallV hlamM hU hCkV,
      val_check h0GF] at h1
    exact h1
  exact ⟨liftEmb, hLiftVal, hLiftMem, hLiftElem, hLiftFix⟩

end

end TopologyByExample.Forcing
