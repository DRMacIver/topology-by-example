/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.LargeCardinals.StageClosure
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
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
# Extending generic filters along a countable support iteration

Let `G` be generic over `N` for the stage `P_κ` of a countable support iteration. If `H` is generic
over `N[G]` for the iterand at `κ`, then `G` and `H` together give a filter generic over `N` for
`P_{κ+1}`. Every filter which is generic for a stage extends to a filter which is generic for the
whole iteration.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- If `w ∈ P_κ` forces the name `τ` to belong to the iterand at `κ`, then `w ∪ {(κ, τ)}` is a
condition in `P_{κ+1}` below `w`, and its restriction to `κ` is `w`. -/
theorem csIterInsertCoord_props {N : CTM.{u}} {κ' κ w τ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ')
    (hw : w ∈ (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)).P)
    (hτB : τ ∈ (csIterStageQ N spec hκ).B)
    (hFM : ForcesMem (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)) w τ
      (csIterStageQ N spec hκ).qP) :
    let hκSucc : insert κ κ ∈ insert κ' κ' := by
      have hκ'Ord := spec.κ_ord
      rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hκ'Ord.mem hκ)) hκ'Ord with
        hlt | hEq | hgt
      · exact ZFSet.mem_insert_of_mem κ' hlt
      · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
      · exact (ZFSet.mem_irrefl κ' (by
          rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκ'κ
          · exact hκ
          · exact hκ'Ord.isTransitive.mem_trans hκ'κ hκ)).elim
    let w' := insert (ZFSet.pair κ τ) w
    w' ∈ (csIterPoset N spec hκSucc).P ∧
    restrict w' κ = w ∧
    κ ∈ dom w' ∧
    apply w' κ = τ ∧
    (csIterPoset N spec hκSucc).Le w' w := by
  have : TransitiveModel N.carrier := N.model
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκSucc : insert κ κ ∈ insert κ' κ' := by
    have hκ'Ord := spec.κ_ord
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hκ'Ord.mem hκ)) hκ'Ord with
      hlt | hEq | hgt
    · exact ZFSet.mem_insert_of_mem κ' hlt
    · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
    · exact (ZFSet.mem_irrefl κ' (by
        rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκ'κ
        · exact hκ
        · exact hκ'Ord.isTransitive.mem_trans hκ'κ hκ)).elim
  obtain ⟨hwN, hwFn, hwSub, hwCnt, hwCoords⟩ := (mem_csIterP spec hκIn).mp hw
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hτN : τ ∈ N.carrier := TransitiveModel.trans (csIterStageQ N spec hκ).B_mem hτB
  let w' := insert (ZFSet.pair κ τ) w
  have hw'N : w' ∈ N.carrier := TransitiveModel.insert_mem (TransitiveModel.pair_mem hκN hτN) hwN
  have hκNotDom : κ ∉ dom w := fun h => ZFSet.mem_irrefl κ (hwSub h)
  have hw'Fn : IsFunction w' := by
    refine ⟨fun pr hpr => ?_, fun a y₁ y₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hpr with rfl | hprW
      · exact ⟨κ, τ, rfl⟩
      · exact hwFn.1 pr hprW
    · rcases ZFSet.mem_insert_iff.mp h1 with h1E | h1W <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2E | h2W
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h1E
        obtain ⟨_, hEq⟩ := ZFSet.pair_inj.mp h2E; exact hEq.symm
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1E
        exact (hκNotDom (mem_dom.mpr ⟨y₂, h2W⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2E
        exact (hκNotDom (mem_dom.mpr ⟨y₁, h1W⟩)).elim
      · exact hwFn.2 a y₁ y₂ h1W h2W
  have hDomW' : dom w' = insert κ (dom w) := by
    ext a; rw [mem_dom, ZFSet.mem_insert_iff, mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with hE | hyW
      · exact Or.inl (ZFSet.pair_inj.mp hE).1
      · exact Or.inr ⟨y, hyW⟩
    · rintro (rfl | ⟨y, hyW⟩)
      · exact ⟨τ, ZFSet.mem_insert _ _⟩
      · exact ⟨y, ZFSet.mem_insert_of_mem _ hyW⟩
  have hRestr : restrict w' κ = w := by
    ext pr; rw [mem_restrict]
    constructor
    · rintro ⟨hpr, a, haκ, y, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hpr with hE | hW
      · obtain ⟨haEq, _⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.mem_irrefl κ (haEq ▸ haκ)).elim
      · exact hW
    · intro hpr
      obtain ⟨a, y, rfl⟩ := hwFn.1 pr hpr
      exact ⟨ZFSet.mem_insert_of_mem _ hpr, a, hwSub (mem_dom.mpr ⟨y, hpr⟩), y, rfl⟩
  have hAppκ : apply w' κ = τ := apply_eq_of_mem hw'Fn (ZFSet.mem_insert _ _)
  have hDomCnt : IsCountableIn N.carrier (dom w') := by
    rw [hDomW']; exact isCountableIn_insert hκN (dom_mem hwN) hwCnt
  have hw'P : w' ∈ (csIterPoset N spec hκSucc).P := by
    refine (mem_csIterP spec hκSucc).mpr ⟨hw'N, hw'Fn, fun β hβ => ?_, hDomCnt, fun β hβS hβd => ?_⟩
    · rw [hDomW', ZFSet.mem_insert_iff] at hβ
      rcases hβ with hEq | hβw
      · exact hEq.symm ▸ ZFSet.mem_insert κ κ
      · exact ZFSet.mem_insert_of_mem κ (hwSub hβw)
    · rw [hDomW', ZFSet.mem_insert_iff] at hβd
      rcases hβd with hEq | hβw
      · subst hEq; rw [hAppκ, hRestr]; exact ⟨hτB, hFM⟩
      · have hβκ : β ∈ κ := hwSub hβw
        have hAppβ : apply w' β = apply w β :=
          apply_eq_of_mem hw'Fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hwFn hβw))
        have hRestrβ : restrict w' β = restrict w β := by
          rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hκ).isTransitive β hβκ), hRestr]
        rw [hAppβ, hRestrβ]; exact hwCoords β hβκ hβw
  have hWInSucc : w ∈ (csIterPoset N spec hκSucc).P :=
    csIterP_mono spec hκN (TransitiveModel.insert_mem hκN hκN)
      (fun z hz => ZFSet.mem_insert_of_mem κ hz) hw
  have hLe : (csIterPoset N spec hκSucc).Le w' w := by
    have hRefl := (csIterPoset N spec hκIn).le_refl w hw
    have hRefl' := (csIterPoset_le_iff spec hκIn).mp hRefl
    refine (csIterPoset_le_iff spec hκSucc).mpr ⟨hw'P, hWInSucc,
      fun β hβw => hDomW'.symm ▸ ZFSet.mem_insert_of_mem κ hβw, fun β _ hβw => ?_⟩
    have hβκ : β ∈ κ := hwSub hβw
    have hAppβ : apply w' β = apply w β :=
      apply_eq_of_mem hw'Fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hwFn hβw))
    have hRestrβ : restrict w' β = restrict w β := by
      rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hκ).isTransitive β hβκ), hRestr]
    rw [hAppβ, hRestrβ]; exact hRefl'.2.2.2 β hβκ hβw
  exact ⟨hw'P, hRestr, hDomW'.symm ▸ ZFSet.mem_insert κ (dom w), hAppκ, hLe⟩

theorem csIter_succ_mem_insert {N : CTM.{u}} {κ' κ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ') : insert κ κ ∈ insert κ' κ' := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (spec.κ_ord.mem hκ))
    spec.κ_ord with hlt | hEq | hgt
  · exact ZFSet.mem_insert_of_mem κ' hlt
  · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
  · exact (ZFSet.mem_irrefl κ' (by
      rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκ'κ
      · exact hκ
      · exact spec.κ_ord.isTransitive.mem_trans hκ'κ hκ)).elim

/-- Combined filter `G_{κ+1}` on `P_{κ+1}` induced by `G_κ` on `P_κ` and `H` on `Q_κ`. -/
def csIterSuccFilter {N : CTM.{u}} {κ' κ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ') (G_κ H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ (csIterPoset N spec (csIter_succ_mem_insert spec hκ)).P ∧
    restrict p κ ∈ G_κ ∧ (κ ∈ dom p → val G_κ (apply p κ) ∈ H) }

private theorem csIter_extend_succ_tauDH_mem {N : CTM.{u}} {κ' κ D : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ') (hDN : D ∈ N.carrier) :
    let Pκ := csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)
    let P₁ := csIterPoset N spec (csIter_succ_mem_insert spec hκ)
    let Qdata := csIterStageQ N spec hκ
    ZFSet.sep (fun pr => ∃ τ ∈ Qdata.B, ∃ r ∈ Pκ.P, pr = ZFSet.pair τ r ∧
        ForcesMem Pκ r τ Qdata.qP ∧
        ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
          (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ τ (apply p κ)) Qdata.qLe))
      (ZFSet.prod Qdata.B Pκ.P) ∈ N.carrier := by
  have : TransitiveModel N.carrier := N.model
  have hT := TransitiveModel.trans (M := N.carrier)
  have hNe := TransitiveModel.nonempty (M := N.carrier)
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hκSucc := csIter_succ_mem_insert spec hκ
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem N.carrier
  let Pκ := csIterPoset N spec hκIn
  let P₁ := csIterPoset N spec hκSucc
  let Qdata := csIterStageQ N spec hκ
  have hFMP := definable3_forcesMem Pκ
  have hFMQ : Definable2 N.carrier (fun r τ => ForcesMem Pκ r τ Qdata.qP) :=
    ((hFMP.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec Qdata.Q_P_mem).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFMLe : Definable2 N.carrier (fun r op => ForcesMem Pκ r op Qdata.qLe) :=
    ((hFMP.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec Qdata.Q_le_mem).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hOp0 := definable3_opairName (M := N.carrier) h0N
  have hRestrDef : Definable2 N.carrier (fun p s => s = restrict p κ) :=
    ⟨ZFFormula.isRestrictF 0 1 2, fun _ => κ, fun _ => hκN, fun ρ hρ => by
      have h0 : interleave ρ (fun _ => κ) 0 = ρ 0 := interleave_even ρ _ 0
      have h1 : interleave ρ (fun _ => κ) 1 = κ := interleave_odd ρ _ 0
      have h2 : interleave ρ (fun _ => κ) 2 = ρ 1 := interleave_even ρ _ 1
      rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hκN) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
  have hCond : DefinablePred N.carrier (fun ρ =>
      ∃ p ∈ D, p ∈ P₁.P ∧
        (∃ s ∈ N.carrier, s = restrict p κ ∧ Pκ.Le (ρ 0) s) ∧
        ∀ v ∈ N.carrier, ZFSet.pair κ v ∈ p →
          ∃ op ∈ N.carrier, op = opairName ∅ (ρ 1) v ∧ ForcesMem Pκ (ρ 0) op Qdata.qLe) :=
    (DefinablePred.bex_const hT hDN
      ((Delta0Pred.mem_const P₁.P_mem 0).toDefinable.and
        ((DefinablePred.ex
          ((hRestrDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Pκ.delta0_le 2 0).toDefinable)).and
          (DefinablePred.all
            ((((Delta0Pred.pair_mem hT hNe 1 0 2).reindex
                (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hκN).toDefinable.imp
              (DefinablePred.ex
                ((hOp0.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).and
                  (hFMLe.reindex (fun | 0 => 3 | 1 => 0 | n => n))))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP : Definable1 N.carrier (fun pr => ∃ τ ∈ Qdata.B, ∃ r ∈ Pκ.P, pr = ZFSet.pair τ r ∧
      ForcesMem Pκ r τ Qdata.qP ∧
      ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
        (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ τ (apply p κ)) Qdata.qLe)) := by
    have hFull := DefinablePred.bex_const hT Qdata.B_mem
      (DefinablePred.bex_const hT Pκ.P_mem
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hFMQ.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and hCond)))
    refine hFull.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine exists_congr fun τ => and_congr_right fun hτB =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => exists_congr fun p => and_congr_right fun hpD =>
      and_congr_right fun hpP => ?_
    have hpN := hT hDN hpD
    have hpFn := ((mem_csIterP spec hκSucc).mp hpP).2.1
    refine and_congr
      ⟨fun ⟨_, _, hEq, hLe⟩ => hEq ▸ hLe,
       fun hLe => ⟨restrict p κ, restrict_mem hpN hκN, rfl, hLe⟩⟩ ?_
    constructor
    · intro hAll hκd
      obtain ⟨op, _, rfl, hFM⟩ := hAll (apply p κ) (apply_mem hpN hκN) (pair_apply_mem hpFn hκd)
      exact hFM
    · intro hImp v hvN hκv
      have hvEq : v = apply p κ := (apply_eq_of_mem hpFn hκv).symm
      exact ⟨opairName ∅ τ v, opairName_mem h0N (hT Qdata.B_mem hτB) hvN, rfl,
        hvEq.symm ▸ hImp (mem_dom.mpr ⟨v, hκv⟩)⟩
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem Qdata.B_mem Pκ.P_mem)

private theorem csIter_extend_succ_meets_dense {N : CTM.{u}} {κ' κ D : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ')
    {G_κ H : Set ZFSet.{u}}
    (hG_κ : IsGeneric (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)) G_κ)
    (hH : IsGeneric ((csIterStageQ N spec hκ).eval hG_κ) H)
    (hDN : D ∈ N.carrier)
    (hDDense : (csIterPoset N spec (csIter_succ_mem_insert spec hκ)).IsDense D) :
    ∃ p ∈ csIterSuccFilter spec hκ G_κ H, p ∈ D := by
  have : TransitiveModel N.carrier := N.model
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hκSucc := csIter_succ_mem_insert spec hκ
  let Pκ := csIterPoset N spec hκIn
  let P₁ := csIterPoset N spec hκSucc
  let Qdata := csIterStageQ N spec hκ
  let Q := Qdata.eval hG_κ
  let NGκ := (N.extend Pκ hG_κ).carrier
  have : TransitiveModel NGκ := (N.extend Pκ hG_κ).model
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem N.carrier
  have h0Gκ : (∅ : ZFSet.{u}) ∈ G_κ := hG_κ.one_mem
  have h0Pκ : (∅ : ZFSet.{u}) ∈ Pκ.P := Pκ.one_mem_P
  let τ_DH := ZFSet.sep (fun pr => ∃ τ ∈ Qdata.B, ∃ r ∈ Pκ.P, pr = ZFSet.pair τ r ∧
      ForcesMem Pκ r τ Qdata.qP ∧
      ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
        (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ τ (apply p κ)) Qdata.qLe))
    (ZFSet.prod Qdata.B Pκ.P)
  have hτ_DH_N : τ_DH ∈ N.carrier := csIter_extend_succ_tauDH_mem spec hκ hDN
  have hτ_DH_Name : IsName Pκ.P τ_DH := by
    rw [isName_iff]; intro pr hpr
    obtain ⟨_, τ, hτB, r, hrP, rfl, _⟩ := ZFSet.mem_sep.mp hpr
    exact ⟨τ, r, rfl, hrP, Qdata.B_names τ hτB⟩
  have hDH_NGκ : val G_κ τ_DH ∈ NGκ := ⟨τ_DH, hτ_DH_N, hτ_DH_Name, rfl⟩
  have hDH_Dense : Q.IsDense (val G_κ τ_DH) := by
    intro q hqQ
    obtain ⟨σ, hσN, hσName, rfl⟩ := TransitiveModel.trans Q.P_mem hqQ
    obtain ⟨r₀, hr₀G, hr₀FM⟩ := (truth_mem hG_κ hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mp
      (Qdata.eval_P hG_κ ▸ hqQ)
    obtain ⟨τ, hτB, hτEq⟩ := Qdata.B_full r₀ (hG_κ.subset hr₀G) σ hσN hσName hr₀FM
    have hτN := TransitiveModel.trans Qdata.B_mem hτB
    have hValτ : val G_κ τ = val G_κ σ :=
      (truth_eq hG_κ hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₀, hr₀G, hτEq⟩
    have hFMτ : ForcesMem Pκ r₀ τ Qdata.qP :=
      (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hr₀G) hτN Qdata.Q_P_mem
        (Qdata.B_names τ hτB) Qdata.Q_P_name).mpr fun G' hG' hr₀G' => by
        rw [(truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₀, hr₀G', hτEq⟩]
        exact (truth_mem hG' hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mpr ⟨r₀, hr₀G', hr₀FM⟩
    let E := ZFSet.sep (fun r =>
        (Pκ.Le r r₀ ∧ ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
          (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ (apply p κ) τ) Qdata.qLe)) ∨
        ¬ Pκ.Compat r r₀) Pκ.P
    have hEN : E ∈ N.carrier := by
      have hT := TransitiveModel.trans (M := N.carrier)
      have hNe := TransitiveModel.nonempty (M := N.carrier)
      have hr₀N := hT Pκ.P_mem (hG_κ.subset hr₀G)
      have hFMLe : Definable2 N.carrier (fun r op => ForcesMem Pκ r op Qdata.qLe) :=
        (((definable3_forcesMem Pκ).reindex
          (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec Qdata.Q_le_mem).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hOp0 := definable3_opairName (M := N.carrier) h0N
      have hRestrDef : Definable2 N.carrier (fun p s => s = restrict p κ) :=
        ⟨ZFFormula.isRestrictF 0 1 2, fun _ => κ, fun _ => hκN, fun ρ hρ => by
          have h0 : interleave ρ (fun _ => κ) 0 = ρ 0 := interleave_even ρ _ 0
          have h1 : interleave ρ (fun _ => κ) 1 = κ := interleave_odd ρ _ 0
          have h2 : interleave ρ (fun _ => κ) 2 = ρ 1 := interleave_even ρ _ 1
          rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hκN) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
      have hIncomp : Definable1 N.carrier (fun r => ¬ Pκ.Compat r r₀) :=
        ((DefinablePred.bex_const hT Pκ.P_mem
          ((Pκ.delta0_le 0 1).toDefinable.and
            ((Pκ.delta0_le 1 0).spec hr₀N).toDefinable)).not).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]
      have hBranch : Definable1 N.carrier (fun r =>
          Pκ.Le r r₀ ∧ ∃ p ∈ D, p ∈ P₁.P ∧
            (∃ s ∈ N.carrier, s = restrict p κ ∧ Pκ.Le r s) ∧
            ∀ v ∈ N.carrier, ZFSet.pair κ v ∈ p →
              ∃ op ∈ N.carrier, op = opairName ∅ v τ ∧ ForcesMem Pκ r op Qdata.qLe) :=
        (((Pκ.delta0_le 1 0).spec hr₀N).toDefinable.and
          (DefinablePred.bex_const hT hDN
            ((Delta0Pred.mem_const P₁.P_mem 0).toDefinable.and
              ((DefinablePred.ex
                ((hRestrDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                  (Pκ.delta0_le 2 0).toDefinable)).and
                (DefinablePred.all
                  ((((Delta0Pred.pair_mem hT hNe 1 0 2).reindex
                      (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hκN).toDefinable.imp
                    (DefinablePred.ex
                      ((((hOp0.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec
                          hτN).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                        (hFMLe.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))))).of_iff
          fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine TransitiveModel.sep_mem_of_definable
        ((hBranch.or hIncomp).of_iff fun ρ _ => ?_) Pκ.P_mem
      refine or_congr (and_congr_right fun _ =>
        exists_congr fun p => and_congr_right fun hpD => and_congr_right fun hpP => ?_) Iff.rfl
      have hpN := hT hDN hpD
      have hpFn := ((mem_csIterP spec hκSucc).mp hpP).2.1
      refine and_congr
        ⟨fun ⟨_, _, hEq, hLe⟩ => hEq ▸ hLe,
         fun hLe => ⟨restrict p κ, restrict_mem hpN hκN, rfl, hLe⟩⟩ ?_
      constructor
      · intro hAll hκd
        obtain ⟨op, _, rfl, hFM⟩ := hAll (apply p κ) (apply_mem hpN hκN) (pair_apply_mem hpFn hκd)
        exact hFM
      · intro hImp v hvN hκv
        have hvEq : v = apply p κ := (apply_eq_of_mem hpFn hκv).symm
        exact ⟨opairName ∅ v τ, opairName_mem h0N hvN hτN, rfl,
          hvEq.symm ▸ hImp (mem_dom.mpr ⟨v, hκv⟩)⟩
    have hEDense : Pκ.IsDense E := fun r hrP => by
      by_cases hC : Pκ.Compat r r₀
      · obtain ⟨w, hwP, hwr, hwr₀⟩ := hC
        obtain ⟨hw'P, hRestr, hκDom, hAppκ, _⟩ :=
          csIterInsertCoord_props spec hκ hwP hτB (ForcesMem.mono hFMτ hwr₀)
        obtain ⟨p, hpD, hpw'⟩ := hDDense _ hw'P
        have hpP : p ∈ P₁.P := hpw'.mem_left
        have hrpLe : Pκ.Le (restrict p κ) w := hRestr ▸ csIter_le_restrict spec hκIn hκSucc hpw'
        have hκp : κ ∈ dom p := ((csIterPoset_le_iff spec hκSucc).mp hpw').2.2.1 hκDom
        have hRestr : restrict p κ ∈ Pκ.P := hrpLe.mem_left
        have hFMp : ForcesMem Pκ (restrict p κ) (opairName ∅ (apply p κ) τ) Qdata.qLe := by
          have h := ((csIterPoset_le_iff spec hκSucc).mp hpw').2.2.2 κ (ZFSet.mem_insert κ κ) hκDom
          rwa [hAppκ] at h
        exact ⟨restrict p κ, ZFSet.mem_sep.mpr ⟨hRestr,
          Or.inl ⟨hrpLe.trans hwr₀, p, hpD, hpP, Pκ.le_refl _ hRestr, fun _ => hFMp⟩⟩,
          hrpLe.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr hC⟩, Pκ.le_refl r hrP⟩
    obtain ⟨r, hrG, hrE⟩ := hG_κ.meets_dense E hEN hEDense
    rcases (ZFSet.mem_sep.mp hrE).2 with ⟨hrr₀, p, hpD, hpP, hrpLe, hFMS⟩ | hInc
    · by_cases hκp : κ ∈ dom p
      · have hτpB := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.1
        have hτpFM := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.2
        have hτpN := TransitiveModel.trans Qdata.B_mem hτpB
        have hReflFM : ForcesMem Pκ r (opairName ∅ (apply p κ) (apply p κ)) Qdata.qLe :=
          (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hrG) (opairName_mem h0N hτpN hτpN)
            Qdata.Q_le_mem (isName_opairName h0Pκ (Qdata.B_names _ hτpB) (Qdata.B_names _ hτpB))
            Qdata.Q_le_name).mpr fun G' hG' hrG' => by
            have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
            rw [val_opairName h0G', ← Qdata.eval_le hG']
            refine (Qdata.eval hG').le_refl _ ?_
            rw [Qdata.eval_P hG']
            exact (truth_mem hG' hτpN Qdata.Q_P_mem (Qdata.B_names _ hτpB) Qdata.Q_P_name).mpr
              ⟨r, hrG', ForcesMem.mono hτpFM hrpLe⟩
        have hInDH : val G_κ (apply p κ) ∈ val G_κ τ_DH := mem_val.mpr
          ⟨apply p κ, r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτpB, hG_κ.subset hrG⟩,
            apply p κ, hτpB, r, hG_κ.subset hrG, rfl, ForcesMem.mono hτpFM hrpLe,
            p, hpD, hpP, hrpLe, fun _ => hReflFM⟩, hrG, rfl⟩
        have hLeQ : Q.Le (val G_κ (apply p κ)) (val G_κ σ) := by
          rw [← hValτ, ForcingPoset.Le, Qdata.eval_le hG_κ, ← val_opairName h0Gκ]
          exact (truth_mem hG_κ (opairName_mem h0N hτpN hτN) Qdata.Q_le_mem
            (isName_opairName h0Pκ (Qdata.B_names _ hτpB) (Qdata.B_names τ hτB))
            Qdata.Q_le_name).mpr ⟨r, hrG, hFMS hκp⟩
        exact ⟨val G_κ (apply p κ), hInDH, hLeQ⟩
      · have hInDH : val G_κ τ ∈ val G_κ τ_DH := mem_val.mpr
          ⟨τ, r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτB, hG_κ.subset hrG⟩,
            τ, hτB, r, hG_κ.subset hrG, rfl, ForcesMem.mono hFMτ hrr₀,
            p, hpD, hpP, hrpLe, fun h => (hκp h).elim⟩, hrG, rfl⟩
        exact ⟨val G_κ σ, hValτ ▸ hInDH, Q.le_refl _ hqQ⟩
    · obtain ⟨w, hwG, hwr, hwr₀⟩ := hG_κ.directed hrG hr₀G
      exact (hInc ⟨w, hG_κ.subset hwG, hwr, hwr₀⟩).elim
  obtain ⟨q', hq'H, hq'DH⟩ := hH.meets_dense (val G_κ τ_DH) hDH_NGκ hDH_Dense
  obtain ⟨τ', r, hτ'r, hrG, rfl⟩ := mem_val.mp hq'DH
  obtain ⟨_, τ'', hτ'B, r', _, hEq, _, p, hpD, hpP, hrpLe, hFMS⟩ := ZFSet.mem_sep.mp hτ'r
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  refine ⟨p, ⟨hpP, hG_κ.upward hrG (csIterP_restrict_mem spec (spec.κ_ord.mem hκ) hκN
      (TransitiveModel.insert_mem hκN hκN) hpP) hrpLe, fun hκp => ?_⟩, hpD⟩
  have hτpB := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.1
  have hτpFM := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.2
  have hValP : val G_κ (apply p κ) ∈ Q.P := by
    rw [Qdata.eval_P hG_κ]
    exact (truth_mem hG_κ (TransitiveModel.trans Qdata.B_mem hτpB) Qdata.Q_P_mem
      (Qdata.B_names _ hτpB) Qdata.Q_P_name).mpr ⟨r, hrG, ForcesMem.mono hτpFM hrpLe⟩
  have hLeQ : Q.Le (val G_κ τ') (val G_κ (apply p κ)) := by
    rw [ForcingPoset.Le, Qdata.eval_le hG_κ, ← val_opairName h0Gκ]
    exact (truth_mem hG_κ (opairName_mem h0N (TransitiveModel.trans Qdata.B_mem hτ'B)
        (TransitiveModel.trans Qdata.B_mem hτpB)) Qdata.Q_le_mem
      (isName_opairName h0Pκ (Qdata.B_names τ' hτ'B) (Qdata.B_names _ hτpB))
      Qdata.Q_le_name).mpr ⟨r, hrG, hFMS hκp⟩
  exact hH.upward hq'H hValP hLeQ

/-- Given `G_κ` generic for `P_κ` over `N` and `H` generic for `(csIterStageQ N spec hκ).eval
hG_κ` over `N[G_κ]`, the combined filter `G_{κ+1}` is `N`-generic for `P_{κ+1}`, extends `G_κ`,
and realizes every `q ∈ H`. -/
theorem csIter_extend_succ_generic {N : CTM.{u}} {κ' κ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ')
    {G_κ H : Set ZFSet.{u}}
    (hG_κ : IsGeneric (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)) G_κ)
    (hH : IsGeneric ((csIterStageQ N spec hκ).eval hG_κ) H) :
    IsGeneric (csIterPoset N spec (csIter_succ_mem_insert spec hκ))
      (csIterSuccFilter spec hκ G_κ H) ∧
    (∀ p ∈ G_κ, p ∈ csIterSuccFilter spec hκ G_κ H) ∧
    (∀ q ∈ H, ∃ p ∈ csIterSuccFilter spec hκ G_κ H,
      κ ∈ dom p ∧ val G_κ (apply p κ) = q) := by
  have : TransitiveModel N.carrier := N.model
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hκSucc := csIter_succ_mem_insert spec hκ
  let Pκ := csIterPoset N spec hκIn
  let P₁ := csIterPoset N spec hκSucc
  let Qdata := csIterStageQ N spec hκ
  let Q := Qdata.eval hG_κ
  let NGκ := (N.extend Pκ hG_κ).carrier
  have : TransitiveModel NGκ := (N.extend Pκ hG_κ).model
  let G₁ : Set ZFSet.{u} := csIterSuccFilter spec hκ G_κ H
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem N.carrier
  have h0Gκ : (∅ : ZFSet.{u}) ∈ G_κ := hG_κ.one_mem
  have h0Pκ : (∅ : ZFSet.{u}) ∈ Pκ.P := Pκ.one_mem_P
  have hGκSubG₁ : ∀ p ∈ G_κ, p ∈ G₁ := fun p hpG => by
    have hpP := hG_κ.subset hpG
    have hpS := (mem_csIterP spec hκIn).mp hpP
    have hRestrEq : restrict p κ = p := by
      ext pr; rw [mem_restrict]
      exact ⟨fun ⟨h, _⟩ => h, fun h => let ⟨a, y, hE⟩ := hpS.2.1.1 pr h
        ⟨h, a, hpS.2.2.1 (mem_dom.mpr ⟨y, hE ▸ h⟩), y, hE⟩⟩
    have hκNot : κ ∉ dom p := fun h => ZFSet.mem_irrefl κ (hpS.2.2.1 h)
    exact ⟨csIterP_mono spec hκN (TransitiveModel.insert_mem hκN hκN)
        (fun z hz => ZFSet.mem_insert_of_mem κ hz) hpP, hRestrEq.symm ▸ hpG,
      fun h => (hκNot h).elim⟩
  have hRealizeH : ∀ q ∈ H, ∃ p ∈ G₁, κ ∈ dom p ∧ val G_κ (apply p κ) = q := fun q hqH => by
    have hqQ : q ∈ val G_κ Qdata.qP := Qdata.eval_P hG_κ ▸ hH.subset hqH
    obtain ⟨σ, hσN, hσName, rfl⟩ := TransitiveModel.trans Q.P_mem (hH.subset hqH)
    obtain ⟨r, hrG, hrFM⟩ := (truth_mem hG_κ hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mp hqQ
    obtain ⟨τ, hτB, hrEq⟩ := Qdata.B_full r (hG_κ.subset hrG) σ hσN hσName hrFM
    have hτN : τ ∈ N.carrier := TransitiveModel.trans Qdata.B_mem hτB
    have hValEq : val G_κ τ = val G_κ σ :=
      (truth_eq hG_κ hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r, hrG, hrEq⟩
    have hFMτ : ForcesMem Pκ r τ Qdata.qP :=
      (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hrG) hτN Qdata.Q_P_mem
        (Qdata.B_names τ hτB) Qdata.Q_P_name).mpr fun G' hG' hrG' => by
        rw [(truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r, hrG', hrEq⟩]
        exact (truth_mem hG' hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mpr ⟨r, hrG', hrFM⟩
    obtain ⟨hw'P, hRestr, hκDom, hAppκ, _⟩ :=
      csIterInsertCoord_props spec hκ (hG_κ.subset hrG) hτB hFMτ
    exact ⟨insert (ZFSet.pair κ τ) r,
      ⟨hw'P, hRestr.symm ▸ hrG, fun _ => hAppκ.symm ▸ hValEq.symm ▸ hqH⟩, hκDom,
      (congrArg (val G_κ) hAppκ).trans hValEq⟩
  refine ⟨⟨⟨fun _ hp => hp.1, hGκSubG₁ ∅ hG_κ.one_mem, ?_, ?_⟩,
    fun D hDN hDDense => csIter_extend_succ_meets_dense spec hκ hG_κ hH hDN hDDense⟩,
    hGκSubG₁, hRealizeH⟩
  · intro p' p hp'G hpP hLe
    refine ⟨hpP, hG_κ.upward hp'G.2.1 (csIterP_restrict_mem spec (spec.κ_ord.mem hκ) hκN
        (TransitiveModel.insert_mem hκN hκN) hpP) (csIter_le_restrict spec hκIn hκSucc hLe),
      fun hκDom => ?_⟩
    obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff spec hκSucc).mp hLe
    have hκDom' : κ ∈ dom p' := hDomSub hκDom
    have hFM := hAllβ κ (ZFSet.mem_insert κ κ) hκDom
    have hp'S := (mem_csIterP spec hκSucc).mp hp'G.1
    have hpS := (mem_csIterP spec hκSucc).mp hpP
    have hτ'B := (hp'S.2.2.2.2 κ (ZFSet.mem_insert κ κ) hκDom').1
    have hτB := (hpS.2.2.2.2 κ (ZFSet.mem_insert κ κ) hκDom).1
    have hOpMem : val G_κ (opairName ∅ (apply p' κ) (apply p κ)) ∈ val G_κ Qdata.qLe :=
      (truth_mem hG_κ (opairName_mem h0N (TransitiveModel.trans Qdata.B_mem hτ'B)
          (TransitiveModel.trans Qdata.B_mem hτB)) Qdata.Q_le_mem
        (isName_opairName h0Pκ (Qdata.B_names _ hτ'B) (Qdata.B_names _ hτB))
        Qdata.Q_le_name).mpr ⟨restrict p' κ, hp'G.2.1, hFM⟩
    rw [val_opairName h0Gκ, ← Qdata.eval_le hG_κ] at hOpMem
    have hValP : val G_κ (apply p κ) ∈ Q.P := by
      rw [Qdata.eval_P hG_κ]
      exact (truth_mem hG_κ (TransitiveModel.trans Qdata.B_mem hτB) Qdata.Q_P_mem
        (Qdata.B_names _ hτB) Qdata.Q_P_name).mpr ⟨restrict p κ,
          hG_κ.upward hp'G.2.1 (csIterP_restrict_mem spec (spec.κ_ord.mem hκ) hκN
            (TransitiveModel.insert_mem hκN hκN) hpP) (csIter_le_restrict spec hκIn hκSucc hLe),
          (hpS.2.2.2.2 κ (ZFSet.mem_insert κ κ) hκDom).2⟩
    exact hH.upward (hp'G.2.2 hκDom') hValP hOpMem
  · intro p₁ p₂ hp₁ hp₂
    obtain ⟨r₀, hr₀G, hr₀1, hr₀2⟩ := hG_κ.directed hp₁.2.1 hp₂.2.1
    have hq₁ : ∃ q₁ ∈ H, κ ∈ dom p₁ → Q.Le q₁ (val G_κ (apply p₁ κ)) := by
      by_cases h1 : κ ∈ dom p₁
      · exact ⟨val G_κ (apply p₁ κ), hp₁.2.2 h1, fun _ => Q.le_refl _ (hH.subset (hp₁.2.2 h1))⟩
      · exact ⟨Q.one, hH.one_mem, fun h => (h1 h).elim⟩
    have hq₂ : ∃ q₂ ∈ H, κ ∈ dom p₂ → Q.Le q₂ (val G_κ (apply p₂ κ)) := by
      by_cases h2 : κ ∈ dom p₂
      · exact ⟨val G_κ (apply p₂ κ), hp₂.2.2 h2, fun _ => Q.le_refl _ (hH.subset (hp₂.2.2 h2))⟩
      · exact ⟨Q.one, hH.one_mem, fun h => (h2 h).elim⟩
    obtain ⟨q₁, hq₁H, hq₁Le⟩ := hq₁
    obtain ⟨q₂, hq₂H, hq₂Le⟩ := hq₂
    obtain ⟨q, hqH, hqq₁, hqq₂⟩ := hH.directed hq₁H hq₂H
    obtain ⟨σ, hσN, hσName, rfl⟩ := TransitiveModel.trans Q.P_mem (hH.subset hqH)
    obtain ⟨r₁, hr₁G, hr₁FM⟩ := (truth_mem hG_κ hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mp
      (Qdata.eval_P hG_κ ▸ hH.subset hqH)
    obtain ⟨r₂, hr₂G, hr₂0, hr₂1⟩ := hG_κ.directed hr₀G hr₁G
    have hr₃ : ∃ r₃ ∈ G_κ, Pκ.Le r₃ r₂ ∧
        (κ ∈ dom p₁ → ForcesMem Pκ r₃ (opairName ∅ σ (apply p₁ κ)) Qdata.qLe) := by
      by_cases h1 : κ ∈ dom p₁
      · have hτ₁B :=
          (((mem_csIterP spec hκSucc).mp hp₁.1).2.2.2.2 κ (ZFSet.mem_insert κ κ) h1).1
        have hLe1 : val G_κ (opairName ∅ σ (apply p₁ κ)) ∈ val G_κ Qdata.qLe := by
          rw [val_opairName h0Gκ, ← Qdata.eval_le hG_κ]
          exact Q.le_trans hqq₁ (hq₁Le h1)
        obtain ⟨ra, hraG, hraFM⟩ := (truth_mem hG_κ
          (opairName_mem h0N hσN (TransitiveModel.trans Qdata.B_mem hτ₁B)) Qdata.Q_le_mem
          (isName_opairName h0Pκ hσName (Qdata.B_names _ hτ₁B)) Qdata.Q_le_name).mp hLe1
        obtain ⟨r₃, hr₃G, hr₃2, hr₃a⟩ := hG_κ.directed hr₂G hraG
        exact ⟨r₃, hr₃G, hr₃2, fun _ => ForcesMem.mono hraFM hr₃a⟩
      · exact ⟨r₂, hr₂G, Pκ.le_refl r₂ (hG_κ.subset hr₂G), fun h => (h1 h).elim⟩
    obtain ⟨r₃, hr₃G, hr₃2, hr₃Le1⟩ := hr₃
    have hr₄ : ∃ r₄ ∈ G_κ, Pκ.Le r₄ r₃ ∧
        (κ ∈ dom p₂ → ForcesMem Pκ r₄ (opairName ∅ σ (apply p₂ κ)) Qdata.qLe) := by
      by_cases h2 : κ ∈ dom p₂
      · have hτ₂B := ((mem_csIterP spec hκSucc).mp hp₂.1).2.2.2.2 κ (ZFSet.mem_insert κ κ) h2 |>.1
        have hLe2 : val G_κ (opairName ∅ σ (apply p₂ κ)) ∈ val G_κ Qdata.qLe := by
          rw [val_opairName h0Gκ, ← Qdata.eval_le hG_κ]
          exact Q.le_trans hqq₂ (hq₂Le h2)
        obtain ⟨rb, hrbG, hrbFM⟩ := (truth_mem hG_κ
          (opairName_mem h0N hσN (TransitiveModel.trans Qdata.B_mem hτ₂B)) Qdata.Q_le_mem
          (isName_opairName h0Pκ hσName (Qdata.B_names _ hτ₂B)) Qdata.Q_le_name).mp hLe2
        obtain ⟨r₄, hr₄G, hr₄3, hr₄b⟩ := hG_κ.directed hr₃G hrbG
        exact ⟨r₄, hr₄G, hr₄3, fun _ => ForcesMem.mono hrbFM hr₄b⟩
      · exact ⟨r₃, hr₃G, Pκ.le_refl r₃ (hG_κ.subset hr₃G), fun h => (h2 h).elim⟩
    obtain ⟨r₄, hr₄G, hr₄3, hr₄Le2⟩ := hr₄
    have hr₄1 : Pκ.Le r₄ r₁ := (hr₄3.trans hr₃2).trans hr₂1
    have hr₄0 : Pκ.Le r₄ r₀ := (hr₄3.trans hr₃2).trans hr₂0
    obtain ⟨τ, hτB, hτEq⟩ := Qdata.B_full r₄ (hG_κ.subset hr₄G) σ hσN hσName
      (ForcesMem.mono hr₁FM hr₄1)
    have hτN := TransitiveModel.trans Qdata.B_mem hτB
    have hValτ : val G_κ τ = val G_κ σ :=
      (truth_eq hG_κ hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₄, hr₄G, hτEq⟩
    have hFMτ : ForcesMem Pκ r₄ τ Qdata.qP :=
      (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hr₄G) hτN Qdata.Q_P_mem
        (Qdata.B_names τ hτB) Qdata.Q_P_name).mpr fun G' hG' hr₄G' => by
        rw [(truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₄, hr₄G', hτEq⟩]
        exact (truth_mem hG' hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mpr
          ⟨r₄, hr₄G', ForcesMem.mono hr₁FM hr₄1⟩
    obtain ⟨hw'P, hRestr, hκDom, hAppκ, _⟩ :=
      csIterInsertCoord_props spec hκ (hG_κ.subset hr₄G) hτB hFMτ
    let w' := insert (ZFSet.pair κ τ) r₄
    have hw'G₁ : w' ∈ G₁ := ⟨hw'P, hRestr.symm ▸ hr₄G, fun _ => hAppκ.symm ▸ hValτ.symm ▸ hqH⟩
    have hW'LeP : ∀ p, p ∈ P₁.P → Pκ.Le r₄ (restrict p κ) →
        (κ ∈ dom p → ForcesMem Pκ r₄ (opairName ∅ σ (apply p κ)) Qdata.qLe) → P₁.Le w' p := by
      intro p hpP hr₄p hFMS
      have hRestrLe := (csIterPoset_le_iff spec hκIn).mp hr₄p
      have hpS := (mem_csIterP spec hκSucc).mp hpP
      have hDomSub : dom p ⊆ dom w' := fun β hβ => by
        rcases ZFSet.mem_insert_iff.mp (hpS.2.2.1 hβ) with hEq | hβκ
        · exact hEq.symm ▸ hκDom
        · have hβr : β ∈ dom r₄ := hRestrLe.2.2.1 (mem_dom.mpr ⟨apply p β,
            mem_restrict.mpr ⟨pair_apply_mem hpS.2.1 hβ, β, hβκ, apply p β, rfl⟩⟩)
          obtain ⟨v, hβv⟩ := mem_dom.mp hβr
          exact mem_dom.mpr ⟨v, ZFSet.mem_insert_of_mem _ hβv⟩
      refine (csIterPoset_le_iff spec hκSucc).mpr ⟨hw'P, hpP, hDomSub, fun β hβS hβp => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hβS with hEq | hβκ
      · subst β; rw [hAppκ, hRestr]
        have hτpB := (hpS.2.2.2.2 κ (ZFSet.mem_insert κ κ) hβp).1
        have hτpN := TransitiveModel.trans Qdata.B_mem hτpB
        refine (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hr₄G)
          (opairName_mem h0N hτN hτpN) Qdata.Q_le_mem
          (isName_opairName h0Pκ (Qdata.B_names τ hτB) (Qdata.B_names _ hτpB))
          Qdata.Q_le_name).mpr fun G' hG' hr₄G' => ?_
        have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
        rw [val_opairName h0G',
          (truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₄, hr₄G', hτEq⟩,
          ← val_opairName h0G']
        exact (truth_mem hG' (opairName_mem h0N hσN hτpN) Qdata.Q_le_mem
          (isName_opairName h0Pκ hσName (Qdata.B_names _ hτpB))
          Qdata.Q_le_name).mpr ⟨r₄, hr₄G', hFMS hβp⟩
      · have hβr : β ∈ dom (restrict p κ) := mem_dom.mpr ⟨apply p β,
          mem_restrict.mpr ⟨pair_apply_mem hpS.2.1 hβp, β, hβκ, apply p β, rfl⟩⟩
        have hAppR : apply (restrict p κ) β = apply p β := apply_eq_of_mem
          ((mem_csIterP spec hκIn).mp hRestrLe.2.1).2.1
          (mem_restrict.mpr ⟨pair_apply_mem hpS.2.1 hβp, β, hβκ, apply p β, rfl⟩)
        have hAppW' : apply w' β = apply r₄ β :=
          apply_eq_of_mem ((mem_csIterP spec hκSucc).mp hw'P).2.1
            (ZFSet.mem_insert_of_mem _ (pair_apply_mem ((mem_csIterP spec hκIn).mp
              (hG_κ.subset hr₄G)).2.1 (hRestrLe.2.2.1 hβr)))
        have hRestrW' : restrict w' β = restrict r₄ β := by
          rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hκ).isTransitive β hβκ), hRestr]
        rw [hAppW', hRestrW', ← hAppR]
        exact hRestrLe.2.2.2 β hβκ hβr
    exact ⟨w', hw'G₁,
      hW'LeP p₁ hp₁.1 (hr₄0.trans hr₀1) (fun h1 => ForcesMem.mono (hr₃Le1 h1) hr₄3),
      hW'LeP p₂ hp₂.1 (hr₄0.trans hr₀2) hr₄Le2⟩

/-- Any `N`-generic filter `G_β` for `P_β` (`β ∈ insert κ' κ'`) extends to an `N`-generic filter
`G*` for the full iteration `P_{κ'}` with `G_β ⊆ G*`. -/
theorem csIter_extend_tail_generic {N : CTM.{u}} {κ' β : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hβ : β ∈ insert κ' κ')
    {G_β : Set ZFSet.{u}} (hG_β : IsGeneric (csIterPoset N spec hβ) G_β) :
    ∃ G_full : Set ZFSet.{u},
      IsGeneric (csIterPoset N spec (ZFSet.mem_insert κ' κ')) G_full ∧
      (∀ p ∈ G_β, p ∈ G_full) ∧
      (∀ p ∈ (csIterPoset N spec hβ).P, p ∈ G_full → p ∈ G_β) := by
  have : TransitiveModel N.carrier := N.model
  have hT := TransitiveModel.trans (M := N.carrier)
  have hNe := TransitiveModel.nonempty (M := N.carrier)
  let Pβ := csIterPoset N spec hβ
  let Pfull := csIterPoset N spec (ZFSet.mem_insert κ' κ')
  have hβM : β ∈ N.carrier := csIter_mem_M spec hβ
  have hβSub : β ⊆ κ' := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβκ'
    · exact fun _ h => h
    · exact spec.κ_ord.isTransitive β hβκ'
  -- Key step: given `r ∈ Pfull.P` with `restrict r β ∈ G_β` and dense `D ∈ N.carrier`,
  -- find `s ∈ D` with `s ≤ r` and `restrict s β ∈ G_β`.
  have hStep : ∀ r, r ∈ Pfull.P → restrict r β ∈ G_β → ∀ D ∈ N.carrier, Pfull.IsDense D →
      ∃ s ∈ D, s ∈ Pfull.P ∧ Pfull.Le s r ∧ restrict s β ∈ G_β := by
    intro r hrP hrG D hDN hDDense
    have hrN := hT Pfull.P_mem hrP
    have hrβN := restrict_mem hrN hβM
    let E := ZFSet.sep (fun q =>
        (∃ s ∈ D, s ∈ Pfull.P ∧ Pfull.Le s r ∧ q = restrict s β) ∨
        ¬ Pβ.Compat q (restrict r β)) Pβ.P
    have hEN : E ∈ N.carrier := by
      have hRestrDef : Definable2 N.carrier (fun s q => q = restrict s β) :=
        ⟨ZFFormula.isRestrictF 0 1 2, fun _ => β, fun _ => hβM, fun ρ hρ => by
          have h0 : interleave ρ (fun _ => β) 0 = ρ 0 := interleave_even ρ _ 0
          have h1 : interleave ρ (fun _ => β) 1 = β := interleave_odd ρ _ 0
          have h2 : interleave ρ (fun _ => β) 2 = ρ 1 := interleave_even ρ _ 1
          rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hβM) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
      have hB1 : Definable1 N.carrier (fun q =>
          ∃ s ∈ D, s ∈ Pfull.P ∧ Pfull.Le s r ∧ q = restrict s β) :=
        (DefinablePred.bex_const hT hDN
          ((Delta0Pred.mem_const Pfull.P_mem 0).toDefinable.and
            (((Pfull.delta0_le 1 0).spec hrN).toDefinable.and
              (hRestrDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hB2 : Definable1 N.carrier (fun q => ¬ Pβ.Compat q (restrict r β)) :=
        ((DefinablePred.bex_const hT Pβ.P_mem
          ((Pβ.delta0_le 0 1).toDefinable.and
            ((Pβ.delta0_le 1 0).spec hrβN).toDefinable)).not).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]
      exact TransitiveModel.sep_mem_of_definable ((hB1.or hB2).of_iff fun _ _ => Iff.rfl) Pβ.P_mem
    have hEDense : Pβ.IsDense E := fun q hqP => by
      by_cases hC : Pβ.Compat q (restrict r β)
      · obtain ⟨w, hwP, hwq, hwr⟩ := hC
        obtain ⟨hcP, hcRestr, hcr, _⟩ :=
          csIterConcat_props spec hβ (ZFSet.mem_insert κ' κ') hβSub hwP hrP hwr
        obtain ⟨s, hsD, hsc⟩ := hDDense _ hcP
        have hsP : s ∈ Pfull.P := hsc.mem_left
        have hsβLe : Pβ.Le (restrict s β) w :=
          hcRestr ▸ csIter_le_restrict spec hβ (ZFSet.mem_insert κ' κ') hsc
        exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsβLe.mem_left,
          Or.inl ⟨s, hsD, hsP, hsc.trans hcr, rfl⟩⟩, hsβLe.trans hwq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr hC⟩, Pβ.le_refl q hqP⟩
    obtain ⟨q, hqG, hqE⟩ := hG_β.meets_dense E hEN hEDense
    rcases (ZFSet.mem_sep.mp hqE).2 with ⟨s, hsD, hsP, hsr, rfl⟩ | hInc
    · exact ⟨s, hsD, hsP, hsr, hqG⟩
    · obtain ⟨w, hwG, hwq, hwr⟩ := hG_β.directed hqG hrG
      exact (hInc ⟨w, hG_β.subset hwG, hwq, hwr⟩).elim
  -- Enumerate all sets in `N.carrier` using `N.countable` and build a descending chain.
  have : Nonempty N.carrier := ⟨⟨∅, TransitiveModel.empty_mem N.carrier⟩⟩
  have : Countable N.carrier := N.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat N.carrier
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if h : r ∈ Pfull.P ∧ restrict r β ∈ G_β ∧ Pfull.IsDense (enum n).val then
      Classical.choose (hStep r h.1 h.2.1 (enum n).val (enum n).property h.2.2)
    else r
  let seq : ℕ → ZFSet.{u} := Nat.rec ∅ step
  have hRestr0 : restrict (∅ : ZFSet.{u}) β = ∅ := by
    ext pr; rw [mem_restrict]; simp only [ZFSet.notMem_empty, false_and]
  have hSeqInv : ∀ n, seq n ∈ Pfull.P ∧ restrict (seq n) β ∈ G_β := by
    intro n; induction n with
    | zero => exact ⟨Pfull.one_mem_P, hRestr0.symm ▸ hG_β.one_mem⟩
    | succ n ih =>
      change step n (seq n) ∈ Pfull.P ∧ restrict (step n (seq n)) β ∈ G_β
      dsimp only [step]
      split_ifs with h
      · have hs := Classical.choose_spec
          (hStep (seq n) h.1 h.2.1 (enum n).val (enum n).property h.2.2)
        exact ⟨hs.2.1, hs.2.2.2⟩
      · exact ih
  have hSeqLe : ∀ n, Pfull.Le (seq (n + 1)) (seq n) := fun n => by
    change Pfull.Le (step n (seq n)) (seq n)
    dsimp only [step]
    split_ifs with h
    · exact (Classical.choose_spec
        (hStep (seq n) h.1 h.2.1 (enum n).val (enum n).property h.2.2)).2.2.1
    · exact Pfull.le_refl _ (hSeqInv n).1
  have hSeqMono : ∀ m n, m ≤ n → Pfull.Le (seq n) (seq m) := by
    intro m n hmn; induction hmn with
    | refl => exact Pfull.le_refl _ (hSeqInv m).1
    | @step k _ ih => exact (hSeqLe k).trans ih
  let G_full : Set ZFSet.{u} := { p | p ∈ Pfull.P ∧ ∃ n, Pfull.Le (seq n) p }
  have hGFull : IsGeneric Pfull G_full := by
    refine ⟨⟨fun _ h => h.1, ⟨Pfull.one_mem_P, 0, Pfull.le_refl _ Pfull.one_mem_P⟩,
      fun p' p ⟨_, n, hn⟩ hpP hle => ⟨hpP, n, hn.trans hle⟩,
      fun p₁ p₂ ⟨_, n₁, h1⟩ ⟨_, n₂, h2⟩ => ⟨seq (max n₁ n₂),
        ⟨(hSeqInv _).1, max n₁ n₂, Pfull.le_refl _ (hSeqInv _).1⟩,
        (hSeqMono n₁ _ (le_max_left _ _)).trans h1,
        (hSeqMono n₂ _ (le_max_right _ _)).trans h2⟩⟩, fun D hDN hDDense => ?_⟩
    obtain ⟨n, hn⟩ := henum ⟨D, hDN⟩
    have hD_eq : (enum n).val = D := congrArg Subtype.val hn
    have hHit : seq (n + 1) ∈ D := by
      change step n (seq n) ∈ D
      dsimp only [step]
      have hC : seq n ∈ Pfull.P ∧ restrict (seq n) β ∈ G_β ∧ Pfull.IsDense (enum n).val :=
        ⟨(hSeqInv n).1, (hSeqInv n).2, hD_eq.symm ▸ hDDense⟩
      simp only [hC]
      exact hD_eq ▸ (Classical.choose_spec
        (hStep (seq n) hC.1 hC.2.1 (enum n).val (enum n).property hC.2.2)).1
    exact ⟨seq (n + 1), ⟨(hSeqInv (n + 1)).1, n + 1, Pfull.le_refl _ (hSeqInv (n + 1)).1⟩, hHit⟩
  refine ⟨G_full, hGFull, fun p hpG => ?_, fun p hpPβ ⟨_, n, hnp⟩ => ?_⟩
  · have hpPβ : p ∈ Pβ.P := hG_β.subset hpG
    have hpFull : p ∈ Pfull.P := csIterP_mono spec hβM spec.κ_mem hβSub hpPβ
    have hpN := hT Pβ.P_mem hpPβ
    let Dp := ZFSet.sep (fun s => Pfull.Le s p ∨ ¬ Pfull.Compat s p) Pfull.P
    have hDpN : Dp ∈ N.carrier := by
      have h1 : Definable1 N.carrier (fun s => Pfull.Le s p) :=
        ((Pfull.delta0_le 1 0).spec hpN).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      have h2 : Definable1 N.carrier (fun s => ¬ Pfull.Compat s p) :=
        ((DefinablePred.bex_const hT Pfull.P_mem
          ((Pfull.delta0_le 0 1).toDefinable.and
            ((Pfull.delta0_le 1 0).spec hpN).toDefinable)).not).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]
      exact TransitiveModel.sep_mem_of_definable ((h1.or h2).of_iff fun _ _ => Iff.rfl) Pfull.P_mem
    have hDpDense : Pfull.IsDense Dp := fun s hsP => by
      by_cases hC : Pfull.Compat s p
      · obtain ⟨w, hwP, hws, hwp⟩ := hC
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl hwp⟩, hws⟩
      · exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inr hC⟩, Pfull.le_refl s hsP⟩
    obtain ⟨s, ⟨_, n, hns⟩, hsDp⟩ := hGFull.meets_dense Dp hDpN hDpDense
    rcases (ZFSet.mem_sep.mp hsDp).2 with hsp | hInc
    · exact ⟨hpFull, n, hns.trans hsp⟩
    · exfalso; apply hInc
      obtain ⟨w, hwG, hwr, hwp⟩ := hG_β.directed (hSeqInv n).2 hpG
      obtain ⟨hcP, _, hcn, hcw⟩ := csIterConcat_props spec hβ (ZFSet.mem_insert κ' κ') hβSub
        (hG_β.subset hwG) (hSeqInv n).1 hwr
      have hwpFull : Pfull.Le w p := by
        obtain ⟨hwPβ, _, hDomSub, hAllγ⟩ := (csIterPoset_le_iff spec hβ).mp hwp
        exact (csIterPoset_le_iff spec (ZFSet.mem_insert κ' κ')).mpr
          ⟨csIterP_mono spec hβM spec.κ_mem hβSub hwPβ, hpFull, hDomSub,
           fun γ _ hγd => hAllγ γ (((mem_csIterP spec hβ).mp hpPβ).2.2.1 hγd) hγd⟩
      exact ⟨csIterConcat w β (seq n), hcP, hcn.trans hns, hcw.trans hwpFull⟩
  · have hRestrLe : Pβ.Le (restrict (seq n) β) (restrict p β) :=
      csIter_le_restrict spec hβ (ZFSet.mem_insert κ' κ') hnp
    have hpS := (mem_csIterP spec hβ).mp hpPβ
    have hRestrP : restrict p β = p := by
      ext pr; rw [mem_restrict]
      exact ⟨fun ⟨h, _⟩ => h, fun h => let ⟨a, y, hE⟩ := hpS.2.1.1 pr h
        ⟨h, a, hpS.2.2.1 (mem_dom.mpr ⟨y, hE ▸ h⟩), y, hE⟩⟩
    exact hG_β.upward (hSeqInv n).2 hpPβ (hRestrP ▸ hRestrLe)

end

end TopologyByExample.Forcing
