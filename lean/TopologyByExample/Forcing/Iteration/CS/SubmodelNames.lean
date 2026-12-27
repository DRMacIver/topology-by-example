/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# Names for conditions in a submodel

Let a name in a countable submodel denote a condition of a later stage. Its restrictions have names
in the submodel, and for every dense set of the submodel there is a name in the submodel for an
extension in this set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ShelahPreservation

/-- For any `U ∈ H(θ)^M`, the set `C = { check ∅ x | x ∈ U }` lies in `H(θ)^M`. -/
theorem exists_checkImage_mem_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ U : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hUH : U ∈ heredCardLtIn M θ) :
    ∃ C ∈ heredCardLtIn M θ, ∀ c, c ∈ C ↔ ∃ x ∈ U, c = check ∅ x := by
  have hTrans := TransitiveModel.trans (M := M)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hUM : U ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp hUH).1
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h0H : (∅ : ZFSet.{u}) ∈ heredCardLtIn M θ := empty_mem_heredCardLtIn hθM hθReg.1 hWθ
  have hCkDef := definable2_check (M := M) h0M
  obtain ⟨C₀, hC₀M, hC₀⟩ := TransitiveModel.collection_of_definable hCkDef hUM
    (fun x hx => ⟨check ∅ x, check_mem h0M (hTrans hUM hx), rfl⟩)
  let C := ZFSet.sep (fun c => ∃ x ∈ U, c = check ∅ x) C₀
  have hCM : C ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hUM
      (hCkDef.reindex (fun | 0 => 0 | _ => 1))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]) hC₀M
  have hCIff : ∀ c, c ∈ C ↔ ∃ x ∈ U, c = check ∅ x := fun c => by
    rw [ZFSet.mem_sep]
    exact ⟨fun h => h.2, fun ⟨x, hxU, hc⟩ => by
      obtain ⟨c', hc'C₀, hc'Eq⟩ := hC₀ x hxU
      exact ⟨hc ▸ hc'Eq.symm ▸ hc'C₀, x, hxU, hc⟩⟩
  have hCSubH : C ⊆ heredCardLtIn M θ := fun c hc => by
    obtain ⟨x, hxU, rfl⟩ := (hCIff c).mp hc
    exact check_mem_heredCardLtIn hθM hθReg hWθ h0H (hHTrans _ hUH hxU)
  let fC := ZFSet.sep (fun pr => ∃ x ∈ U, ∃ c ∈ C, pr = ZFSet.pair x c ∧ c = check ∅ x)
    (ZFSet.prod U C)
  have hfCM : fC ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hUM (DefinablePred.bex_const hTrans hCM
      ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
        (hCkDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hUM hCM)
  have hfSurj : IsSurjection U C fC := by
    refine ⟨⟨ZFSet.sep_subset, fun x hxU => ?_⟩, fun c hcC => ?_⟩
    · refine ⟨check ∅ x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hxU, (hCIff _).mpr ⟨x, hxU, rfl⟩⟩, x, hxU, _, (hCIff _).mpr ⟨x, hxU, rfl⟩, rfl, rfl⟩,
        fun c' hc' => ?_⟩
      obtain ⟨_, x', _, c'', _, hEq, hEqC⟩ := ZFSet.mem_sep.mp hc'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact hEqC
    · obtain ⟨x, hxU, rfl⟩ := (hCIff c).mp hcC
      exact ⟨x, hxU, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxU, hcC⟩,
        x, hxU, _, hcC, rfl, rfl⟩⟩
  obtain ⟨κ₀, hκ₀θ, hUInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hUH
  have hCH : C ∈ heredCardLtIn M θ := mem_heredCardLtIn_of_subset hθM hθReg hWθ hCM hCSubH
    ⟨κ₀, hκ₀θ, hasInjectionIn_trans hCM hUM (hTrans hθM hκ₀θ)
      (hasInjectionIn_of_hasSurjectionIn hCM hUM ⟨fC, hfCM, hfSurj⟩) hUInj⟩
  exact ⟨C, hCH, hCIff⟩

/-- Pure formula for `ForcesEq P w p_dot (check ∅ s)` inside `H(θ)^M` with variable order
`0 = w, 1 = s, 2 = P.P, 3 = P.le, 4 = p_dot, 5 = ∅`. -/
private theorem pureFormula_forcesEq_check {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula,
      ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ → ZFSet.omega.{u} ∈ θ →
        ∀ (P : ForcingPoset M),
          TransitiveModel.powersetIn M P.P ∈ heredCardLtIn M θ → P.le ∈ heredCardLtIn M θ →
          ∀ {w s p_dot : ZFSet.{u}},
            w ∈ heredCardLtIn M θ → s ∈ heredCardLtIn M θ → p_dot ∈ heredCardLtIn M θ →
            ∀ (ρ : ℕ → ZFSet.{u}),
              ρ 0 = w → ρ 1 = s → ρ 2 = P.P → ρ 3 = P.le → ρ 4 = p_dot → ρ 5 = ∅ →
              (∀ i, ρ i ∈ heredCardLtIn M θ) →
              (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesEq P w p_dot (check ∅ s)) := by
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M)
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  let shCkF : ℕ → ℕ := fun | 0 => 6 | 1 => 2 | _ => 0
  let shEqF : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 5 | _ => 0
  obtain ⟨φF, hφF⟩ := PureFormula.ex ((pureFormula_isCheck.reindex shCkF).and
    (hPF_eq.reindex shEqF))
  refine ⟨φF, fun {θ} hθM hθReg hWθ P hPowPH hLeH {w s p_dot}
      hwH hsH hpH ρ h0 h1 h2 h3 h4 h5 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h0H : (∅ : ZFSet.{u}) ∈ heredCardLtIn M θ := empty_mem_heredCardLtIn hθM hθReg.1 hWθ
  rw [hφF { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) ρ hρH]
  simp only [Function.comp_apply, envCons_zero, envCons_succ, shCkF, h1, h5]
  constructor
  · rintro ⟨c, hcH, ⟨f, _, hfA, hsd, hsc⟩, hR⟩
    have hcEq : c = check ∅ s := (apply_eq_of_mem hfA.1 hsc).symm.trans (hfA.apply_eq hsd)
    rw [hcEq] at hR hcH
    exact (hφEq hθM hθReg hWθ P hPowPH hLeH hwH hpH hcH _
      (by simp [shEqF, h2]) (by simp [shEqF, h3]) (by simp [shEqF, h0])
      (by simp [shEqF, h4]) (by simp [shEqF]) fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, shEqF] <;>
          first | exact hρH _ | exact hcH).mp hR
  · intro hF
    obtain ⟨f, hfH, hfA, hsd, hsc⟩ := exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H hsH
    have hcH := check_mem_heredCardLtIn hθM hθReg hWθ h0H hsH
    refine ⟨check ∅ s, hcH, ⟨f, hfH, hfA, hsd, hsc⟩, ?_⟩
    exact (hφEq hθM hθReg hWθ P hPowPH hLeH hwH hpH hcH _
      (by simp [shEqF, h2]) (by simp [shEqF, h3]) (by simp [shEqF, h0])
      (by simp [shEqF, h4]) (by simp [shEqF]) fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, shEqF] <;>
          first | exact hρH _ | exact hcH).mpr hF

/-- Pure formula for `ForcesEq P (restrict u β) p_dot (check ∅ s)` inside `H(θ)^M` with variable
order `0 = u, 1 = s, 2 = P.P, 3 = P.le, 4 = β, 5 = p_dot, 6 = ∅`. -/
private theorem pureFormula_forcesEq_restrict_check {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula,
      ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ → ZFSet.omega.{u} ∈ θ →
        ∀ (P : ForcingPoset M),
          TransitiveModel.powersetIn M P.P ∈ heredCardLtIn M θ → P.le ∈ heredCardLtIn M θ →
          ∀ {u s β p_dot : ZFSet.{u}},
            u ∈ heredCardLtIn M θ → s ∈ heredCardLtIn M θ → β ∈ heredCardLtIn M θ →
            p_dot ∈ heredCardLtIn M θ →
            ∀ (ρ : ℕ → ZFSet.{u}),
              ρ 0 = u → ρ 1 = s → ρ 2 = P.P → ρ 3 = P.le → ρ 4 = β → ρ 5 = p_dot → ρ 6 = ∅ →
              (∀ i, ρ i ∈ heredCardLtIn M θ) →
              (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔
                ForcesEq P (restrict u β) p_dot (check ∅ s)) := by
  obtain ⟨φFC, hφFC⟩ := pureFormula_forcesEq_check (M := M)
  have hPF_FC : PureFormula (fun T ρ => Realize T φFC ρ) := ⟨φFC, fun _ _ _ _ => Iff.rfl⟩
  let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 6 | _ => 7
  obtain ⟨φ, hφ⟩ := PureFormula.ex ((pureDelta0_isRestrict 0 1 5).toPureFormula.and
    (hPF_FC.reindex sh))
  refine ⟨φ, fun {θ} hθM hθReg hWθ P hPowPH hLeH {u s β p_dot} huH hsH hβH hpH
      ρ h0 h1 h2 h3 h4 h5 h6 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have huM := ((mem_heredCardLtIn hθM hθReg.1).mp huH).1
  have hβM := ((mem_heredCardLtIn hθM hθReg.1).mp hβH).1
  have hrH : restrict u β ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (restrict_mem huM hβM) huH
      fun z hz => (mem_restrict.mp hz).1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) ρ hρH]
  simp only [envCons_zero, envCons_succ, h0, h4]
  constructor
  · rintro ⟨w, hwH, rfl, hR⟩
    exact (hφFC hθM hθReg hWθ P hPowPH hLeH hrH hsH hpH _
      (by simp [sh]) (by simp [sh, h1]) (by simp [sh, h2]) (by simp [sh, h3])
      (by simp [sh, h5]) (by simp [sh, h6]) fun k => by
        rcases k with _ | _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, sh] <;>
          first | exact hrH | exact hρH _).mp hR
  · intro hF
    refine ⟨restrict u β, hrH, rfl, ?_⟩
    exact (hφFC hθM hθReg hWθ P hPowPH hLeH hrH hsH hpH _
      (by simp [sh]) (by simp [sh, h1]) (by simp [sh, h2]) (by simp [sh, h3])
      (by simp [sh, h5]) (by simp [sh, h6]) fun k => by
        rcases k with _ | _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, sh] <;>
          first | exact hrH | exact hρH _).mpr hF

/-- Given a `P_β`-name `p_dot ∈ N` for a condition in `P_α` and `β' ∈ N` (`β ⊆ β' ⊆ α`),
build a `P_β`-name `p_dot' ∈ N` such that whenever `val G p_dot ∈ P_α`,
`val G p_dot' = restrict (val G p_dot) β'`. -/
theorem csIter_restrict_name_in_submodel {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β β' p_dot : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβ : β ∈ insert κ κ) (hβα : β ⊆ α) (hβN : β ∈ N) (hβ'N : β' ∈ N)
    (hpN : p_dot ∈ N) (hpName : IsName (csIterPoset M spec hβ).P p_dot) :
    ∃ p_dot' ∈ N, IsName (csIterPoset M spec hβ).P p_dot' ∧
      ∀ (G : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ) G →
        val G p_dot ∈ (csIterPoset M spec hα).P →
        val G p_dot' = restrict (val G p_dot) β' := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pα := csIterPoset M spec hα
  let Pβ := csIterPoset M spec hβ
  obtain ⟨hPβN, hLeβN, hPowβH⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ hβα hβN
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0H := hEl.2.2.1 h0N
  have hPαH := hEl.2.2.1 hPαN
  have hPβH := hEl.2.2.1 hPβN
  have hLeβH := hEl.2.2.1 hLeβN
  have hβ'H := hEl.2.2.1 hβ'N
  have hpH := hEl.2.2.1 hpN
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp hpH).1
  have hβ'M := ((mem_heredCardLtIn hθM hθReg.1).mp hβ'H).1
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  let U := ZFSet.sUnion Pα.P
  have hUH : U ∈ heredCardLtIn M.carrier θ := sUnion_mem_heredCardLtIn hθM hθReg hWθ hPαH
  obtain ⟨C, hCH, hCIff⟩ := exists_checkImage_mem_heredCardLtIn hθM hθReg hWθ hUH
  have hCM : C ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hCH).1
  have hCkDef := definable2_check (M := M.carrier) h0M
  let p_dot' := ZFSet.sep (fun z => ∃ c ∈ C, ∃ w ∈ Pβ.P, z = ZFSet.pair c w ∧
      ∃ s ∈ Pα.P, ForcesEq Pβ w p_dot (check ∅ s) ∧
        ∃ x ∈ s, (∃ γ v, x = ZFSet.pair γ v ∧ γ ∈ β') ∧ c = check ∅ x)
    (ZFSet.prod C Pβ.P)
  have hp'M : p_dot' ∈ M.carrier := by
    have hFEq := definable3_forcesEq Pβ
    have hFEqP : Definable2 M.carrier (fun w s => ForcesEq Pβ w p_dot (check ∅ s)) :=
      (DefinablePred.ex ((hCkDef.reindex (fun | 0 => 2 | _ => 0)).and
        (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
          (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
          fun hF => ⟨check ∅ (ρ 1), check_mem h0M (hρ 1), rfl, hF⟩⟩
    have hDomMem : DefinablePred M.carrier (fun ρ => ∃ γ v, ρ 0 = ZFSet.pair γ v ∧ γ ∈ β') :=
      (DefinablePred.bex_pair_ 0
        ((DefinablePred.mem TransitiveModel.nonempty 2 0).spec hβ'M)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hPred : Definable1 M.carrier (fun z => ∃ c ∈ C, ∃ w ∈ Pβ.P, z = ZFSet.pair c w ∧
        ∃ s ∈ Pα.P, ForcesEq Pβ w p_dot (check ∅ s) ∧
          ∃ x ∈ s, (∃ γ v, x = ZFSet.pair γ v ∧ γ ∈ β') ∧ c = check ∅ x) :=
      (DefinablePred.bex_const hTrans hCM (DefinablePred.bex_const hTrans Pβ.P_mem
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans Pα.P_mem
            ((hFEqP.reindex (fun | 0 => 1 | _ => 0)).and
              (DefinablePred.bex hTrans 0
                (hDomMem.and (hCkDef.reindex (fun | 0 => 0 | _ => 3))))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hPred (TransitiveModel.prod_mem hCM Pβ.P_mem)
  have hp'H : p_dot' ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hp'M
      (prod_mem_heredCardLtIn hθM hθReg hWθ hCH hPβH) ZFSet.sep_subset
  have hp'Iff : ∀ z, z ∈ p_dot' ↔ ∃ c w, z = ZFSet.pair c w ∧ w ∈ Pβ.P ∧
      ∃ s ∈ Pα.P, ForcesEq Pβ w p_dot (check ∅ s) ∧
        ∃ x ∈ s, (∃ γ v, x = ZFSet.pair γ v ∧ γ ∈ β') ∧ c = check ∅ x := fun z => by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, c, _, w, hwP, rfl, hRest⟩; exact ⟨c, w, rfl, hwP, hRest⟩
    · rintro ⟨c, w, rfl, hwP, s, hsP, hF, x, hxs, hxβ', rfl⟩
      have hcC : check ∅ x ∈ C := (hCIff _).mpr ⟨x, ZFSet.mem_sUnion.mpr ⟨s, hsP, hxs⟩, rfl⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hcC, hwP⟩, _, hcC, w, hwP, rfl,
        s, hsP, hF, x, hxs, hxβ', rfl⟩
  have hp'N : p_dot' ∈ N := by
    obtain ⟨φF, hφF⟩ := pureFormula_forcesEq_check (M := M.carrier)
    have hPF_F' : PureFormula (fun T ρ => Realize T φF ρ) := ⟨φF, fun _ _ _ _ => Iff.rfl⟩
    let params : ℕ → ZFSet.{u} := fun
      | 0 => Pβ.P | 1 => Pβ.le | 2 => Pα.P | 3 => β' | 4 => p_dot | _ => ∅
    have hParamsN : ∀ i, params i ∈ N := fun i => by
      rcases i with _ | _ | _ | _ | _ | _ <;> assumption
    let shF1 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | 2 => 5 | 3 => 6 | 4 => 9 | _ => 10
    let shCk1 : ℕ → ℕ := fun | 0 => 11 | 1 => 0 | _ => 3
    have hPF1 := PureFormula.ball 0 (PureFormula.bex_pair 0
      ((PureDelta0.mem 0 4).toPureFormula.and
        (PureFormula.bex 6 ((hPF_F'.reindex shF1).and
          (PureFormula.bex 0 (((PureDelta0.bex_pair 0 (PureDelta0.mem 1 11)).toPureFormula).and
            (pureFormula_isCheck.reindex shCk1)))))))
    let shF2 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | 4 => 7 | _ => 8
    let shCk2 : ℕ → ℕ := fun | 0 => 10 | 1 => 1 | _ => 0
    have hPF2 := PureFormula.ball 1 (PureFormula.ball 4 ((hPF_F'.reindex shF2).imp
      (PureFormula.ball 0 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 9)).toPureFormula.imp
        (PureFormula.ex ((pureFormula_isCheck.reindex shCk2).and
          (PureDelta0.pair_mem 0 3 4).toPureFormula))))))
    obtain ⟨φU, hφU⟩ := hPF1.and hPF2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φU) hParamsN hp'H fun X hXH => ?_
    rw [hφU { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by cases i <;> [exact hXH; exact hEl.2.2.1 (hParamsN _)])]
    simp only [Function.comp_apply, envCons_zero, envCons_succ, shCk1, shCk2, params]
    have hF1Iff : ∀ z c w s, w ∈ Pβ.P → s ∈ Pα.P →
        (Realize { z | z ∈ heredCardLtIn M.carrier θ } φF
          (envCons s (envCons w (envCons c (envCons z (envCons X params)))) ∘ shF1) ↔
          ForcesEq Pβ w p_dot (check ∅ s)) := fun z c w s hwP hsP =>
      hφF hθM hθReg hWθ Pβ hPowβH hLeβH (hHTrans _ hPβH hwP) (hHTrans _ hPαH hsP) hpH _
        rfl rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, envCons_zero, envCons_succ, shF1, params] <;>
            first | exact hHTrans _ hPβH hwP | exact hHTrans _ hPαH hsP |
              exact hPβH | exact hLeβH | exact hpH | exact h0H
    have hF2Iff : ∀ w s, w ∈ Pβ.P → s ∈ Pα.P →
        (Realize { z | z ∈ heredCardLtIn M.carrier θ } φF
          (envCons s (envCons w (envCons X params)) ∘ shF2) ↔
          ForcesEq Pβ w p_dot (check ∅ s)) := fun w s hwP hsP =>
      hφF hθM hθReg hWθ Pβ hPowβH hLeβH (hHTrans _ hPβH hwP) (hHTrans _ hPαH hsP) hpH _
        rfl rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, envCons_zero, envCons_succ, shF2, params] <;>
            first | exact hHTrans _ hPβH hwP | exact hHTrans _ hPαH hsP |
              exact hPβH | exact hLeβH | exact hpH | exact h0H
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [hp'Iff]
      constructor
      · intro hzX
        obtain ⟨c, w, rfl, hwP, s, hsP, hRF, x, hxs, hxβ', f, _, hfA, hxd, hxc⟩ := h1 z hzX
        exact ⟨c, w, rfl, hwP, s, hsP, (hF1Iff _ _ w s hwP hsP).mp hRF, x, hxs, hxβ',
          (apply_eq_of_mem hfA.1 hxc).symm.trans (hfA.apply_eq hxd)⟩
      · rintro ⟨c, w, rfl, hwP, s, hsP, hF, x, hxs, hxβ', rfl⟩
        obtain ⟨c', _, ⟨f, _, hfA, hxd, hxc'⟩, hc'w⟩ :=
          h2 w hwP s hsP ((hF2Iff w s hwP hsP).mpr hF) x hxs hxβ'
        have hc'Eq : c' = check ∅ x := (apply_eq_of_mem hfA.1 hxc').symm.trans (hfA.apply_eq hxd)
        rwa [hc'Eq] at hc'w
    · rintro rfl
      refine ⟨fun z hz => ?_, fun w hwP s hsP hRF x hxs hxβ' => ?_⟩
      · obtain ⟨c, w, rfl, hwP, s, hsP, hF, x, hxs, hxβ', rfl⟩ := (hp'Iff z).mp hz
        exact ⟨_, w, rfl, hwP, s, hsP, (hF1Iff _ _ w s hwP hsP).mpr hF, x, hxs, hxβ',
          exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H
            (hHTrans _ (hHTrans _ hPαH hsP) hxs)⟩
      · have hxH := hHTrans _ (hHTrans _ hPαH hsP) hxs
        exact ⟨check ∅ x, check_mem_heredCardLtIn hθM hθReg hWθ h0H hxH,
          exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H hxH,
          (hp'Iff _).mpr ⟨_, w, rfl, hwP, s, hsP, (hF2Iff w s hwP hsP).mp hRF, x, hxs, hxβ', rfl⟩⟩
  have hp'Name : IsName Pβ.P p_dot' := by
    rw [isName_iff]; intro z hz
    obtain ⟨c, w, rfl, hwP, _, _, _, x, _, _, rfl⟩ := (hp'Iff z).mp hz
    exact ⟨check ∅ x, w, rfl, hwP, isName_check Pβ.one_mem_P x⟩
  refine ⟨p_dot', hp'N, hp'Name, fun G hG hValP => ?_⟩
  ext y; rw [mem_val, mem_restrict]
  constructor
  · rintro ⟨c, w, hcw, hwG, rfl⟩
    obtain ⟨c', w', hEq, _, s, hsP, hF, x, hxs, ⟨γ, v, rfl, hγβ'⟩, rfl⟩ := (hp'Iff _).mp hcw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hsEq : val G p_dot = s :=
      ((truth_eq hG hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨w, hwG, hF⟩).trans (val_check hG.one_mem s)
    rw [val_check (show (∅ : ZFSet.{u}) ∈ G from hG.one_mem), hsEq]
    exact ⟨hxs, γ, hγβ', v, rfl⟩
  · rintro ⟨hy, γ, hγβ', v, rfl⟩
    let s := val G p_dot
    have hsM : s ∈ M.carrier := hTrans Pα.P_mem hValP
    have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
    obtain ⟨w, hwG, hF⟩ := (truth_eq hG hpM (check_mem h0M hsM) hpName
      (isName_check Pβ.one_mem_P s)).mp (val_check h0G s).symm
    exact ⟨check ∅ (ZFSet.pair γ v), w,
      (hp'Iff _).mpr ⟨_, w, rfl, hG.subset hwG, s, hValP, hF, _, hy, ⟨γ, v, rfl, hγβ'⟩, rfl⟩,
      hwG, val_check h0G _⟩

/-- Builds the dense subset `E ∈ N` of `P_{β'}` deciding whether `p_dot` can be extended into `D ∈
N` compatibly with `u ∈ P_{β'}`. -/
private theorem csIter_dense_ext_set_in_submodel {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {θ N α β β' D p_dot : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hββ' : β ⊆ β') (hβ'α : β' ⊆ α)
    (hβN : β ∈ N) (hβ'N : β' ∈ N)
    (hDN : D ∈ N) (hDSub : D ⊆ (csIterPoset M spec hα).P)
    (hDDense : (csIterPoset M spec hα).IsDense D) (hpN : p_dot ∈ N) :
    let Pα := csIterPoset M spec hα
    let Pβ := csIterPoset M spec hβ
    let Pβ' := csIterPoset M spec hβ'
    let E := ZFSet.sep (fun u =>
      (∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧
        ∃ d ∈ D, Pα.Le d s ∧ Pβ'.Le u (restrict d β')) ∨
      (∀ v ∈ Pβ'.P, Pβ'.Le v u →
        ∀ s ∈ Pα.P, ForcesEq Pβ (restrict v β) p_dot (check ∅ s) →
          ¬ Pβ'.Le v (restrict s β'))) Pβ'.P
    E ∈ N ∧ Pβ'.IsDense E := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pα := csIterPoset M spec hα
  let Pβ := csIterPoset M spec hβ
  let Pβ' := csIterPoset M spec hβ'
  have hβα : β ⊆ α := fun x hx => hβ'α (hββ' hx)
  obtain ⟨hPβN, hLeβN, hPowβH⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ hβα hβN
  obtain ⟨hPβ'N, hLeβ'N, _⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ' hβ'α hβ'N
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ
  have hβ'M := csIter_mem_M spec hβ'
  have hαM := csIter_mem_M spec hα
  have hβ'Ord := csIter_isOrdinal spec hβ'
  have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDN)).1
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hpN)).1
  let E := ZFSet.sep (fun u =>
    (∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧
      ∃ d ∈ D, Pα.Le d s ∧ Pβ'.Le u (restrict d β')) ∨
    (∀ v ∈ Pβ'.P, Pβ'.Le v u →
      ∀ s ∈ Pα.P, ForcesEq Pβ (restrict v β) p_dot (check ∅ s) →
        ¬ Pβ'.Le v (restrict s β'))) Pβ'.P
  have hEM : E ∈ M.carrier := by
    have hCkDef := definable2_check (M := M.carrier) h0M
    have hFEq := definable3_forcesEq Pβ
    have hFRC : Definable2 M.carrier (fun u s => ForcesEq Pβ (restrict u β) p_dot (check ∅ s)) :=
      (DefinablePred.ex (DefinablePred.ex
        (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
            (fun | 0 => 1 | 1 => 2 | _ => 0) |>.and
          ((hCkDef.reindex (fun | 0 => 3 | _ => 0)).and
            (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
              (fun | 0 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨w, _, c, _, hw, hc, hF⟩ => hw ▸ hc ▸ hF,
          fun hF => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, check ∅ (ρ 1),
            check_mem h0M (hρ 1), rfl, rfl, hF⟩⟩
    have hLeRestr : Definable2 M.carrier (fun u x => Pβ'.Le u (restrict x β')) :=
      (DefinablePred.ex
        ((((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβ'M).reindex
            (fun | 0 => 0 | _ => 2)).and (Pβ'.delta0_le 1 0).toDefinable)).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
          fun hLe => ⟨restrict (ρ 1) β', restrict_mem (hρ 1) hβ'M, rfl, hLe⟩⟩
    have hD1 : Definable1 M.carrier (fun u =>
        ∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧
          ∃ d ∈ D, Pα.Le d s ∧ Pβ'.Le u (restrict d β')) :=
      (DefinablePred.bex_const hTrans Pα.P_mem
        ((hFRC.reindex (fun | 0 => 1 | _ => 0)).and
          (DefinablePred.bex_const hTrans hDM
            ((Pα.delta0_le 0 1).toDefinable.and
              (hLeRestr.reindex (fun | 0 => 2 | _ => 0)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD2 : Definable1 M.carrier (fun u =>
        ∀ v ∈ Pβ'.P, Pβ'.Le v u →
          ∀ s ∈ Pα.P, ForcesEq Pβ (restrict v β) p_dot (check ∅ s) →
            ¬ Pβ'.Le v (restrict s β')) :=
      (DefinablePred.ball_const hTrans Pβ'.P_mem ((Pβ'.delta0_le 0 1).toDefinable.imp
        (DefinablePred.ball_const hTrans Pα.P_mem
          ((hFRC.reindex (fun | 0 => 1 | _ => 0)).imp
            (hLeRestr.reindex (fun | 0 => 1 | _ => 0)).not)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable ((hD1.or hD2).of_iff fun _ _ => Iff.rfl) Pβ'.P_mem
  have hEH : E ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEM (hEl.2.2.1 hPβ'N) ZFSet.sep_subset
  have hEN : E ∈ N := by
    obtain ⟨φFRC, hφFRC⟩ := pureFormula_forcesEq_restrict_check (M := M.carrier)
    have hPF_FRC : PureFormula (fun T ρ => Realize T φFRC ρ) := ⟨φFRC, fun _ _ _ _ => Iff.rfl⟩
    let params : ℕ → ZFSet.{u} := fun
      | 0 => Pβ'.P | 1 => Pβ'.le | 2 => Pβ.P | 3 => Pβ.le | 4 => Pα.P
      | 5 => Pα.le | 6 => β | 7 => β' | 8 => D | 9 => p_dot | _ => ∅
    have hParamsN : ∀ i, params i ∈ N := fun i => by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
    let shFRC1 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | 2 => 4 | 3 => 5 | 4 => 8 | 5 => 11 | _ => 12
    have hPF1 := PureFormula.bex 5 ((hPF_FRC.reindex shFRC1).and
      (PureFormula.bex 10 ((PureDelta0.pair_mem 0 1 8).toPureFormula.and
        (PureFormula.ex ((pureDelta0_isRestrict 0 1 11).toPureFormula.and
          (PureDelta0.pair_mem 3 0 5).toPureFormula)))))
    let shFRC2 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | 2 => 5 | 3 => 6 | 4 => 9 | 5 => 12 | _ => 13
    have hPF2 := PureFormula.ball 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.imp
      (PureFormula.ball 6 ((hPF_FRC.reindex shFRC2).imp
        (PureFormula.ex ((pureDelta0_isRestrict 0 1 11).toPureFormula.and
          (PureDelta0.pair_mem 2 0 5).toPureFormula)).not)))
    obtain ⟨ψE, hψE⟩ := hPF1.or hPF2
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := ψE) hParamsN hPβ'N hEH ZFSet.sep_subset
      fun u huP => ?_
    have huH := hHTrans _ (hEl.2.2.1 hPβ'N) huP
    rw [ZFSet.mem_sep, and_iff_right (show u ∈ Pβ'.P from huP),
      hψE { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        (fun i => by cases i <;> [exact huH; exact hEl.2.2.1 (hParamsN _)])]
    simp only [envCons_zero, envCons_succ, params]
    have hRestrH : ∀ {x}, x ∈ heredCardLtIn M.carrier θ →
        restrict x β' ∈ heredCardLtIn M.carrier θ := fun {x} hxH =>
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1
        (restrict_mem ((mem_heredCardLtIn hθM hθReg.1).mp hxH).1 hβ'M) hxH
        fun z hz => (mem_restrict.mp hz).1
    refine or_congr (exists_congr fun s => and_congr_right fun hsP => ?_)
      (forall_congr' fun v => imp_congr_right fun hvP => imp_congr_right fun _ =>
        forall_congr' fun s => imp_congr_right fun hsP => ?_)
    · have hsH := hHTrans _ (hEl.2.2.1 hPαN) hsP
      have hF1 := hφFRC hθM hθReg hWθ Pβ hPowβH (hEl.2.2.1 hLeβN) huH hsH
        (hEl.2.2.1 hβN) (hEl.2.2.1 hpN) (envCons s (envCons u params) ∘ shFRC1)
        rfl rfl rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, envCons_zero, envCons_succ, shFRC1, params] <;>
            first | exact huH | exact hsH | exact hEl.2.2.1 hPβN | exact hEl.2.2.1 hLeβN |
              exact hEl.2.2.1 hβN | exact hEl.2.2.1 hpN | exact hEl.2.2.1 h0N
      refine and_congr hF1.symm (exists_congr fun d => and_congr_right fun hdD =>
        and_congr_right fun _ => ?_)
      have hdH := hHTrans _ (hEl.2.2.1 hDN) hdD
      exact ⟨fun hLe => ⟨restrict d β', hRestrH hdH, rfl, hLe⟩,
        fun ⟨_, _, rfl, hLe⟩ => hLe⟩
    · have hvH := hHTrans _ (hEl.2.2.1 hPβ'N) hvP
      have hsH := hHTrans _ (hEl.2.2.1 hPαN) hsP
      have hF2 := hφFRC hθM hθReg hWθ Pβ hPowβH (hEl.2.2.1 hLeβN) hvH hsH
        (hEl.2.2.1 hβN) (hEl.2.2.1 hpN) (envCons s (envCons v (envCons u params)) ∘ shFRC2)
        rfl rfl rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, envCons_zero, envCons_succ, shFRC2, params] <;>
            first | exact hvH | exact hsH | exact hEl.2.2.1 hPβN | exact hEl.2.2.1 hLeβN |
              exact hEl.2.2.1 hβN | exact hEl.2.2.1 hpN | exact hEl.2.2.1 h0N
      exact imp_congr hF2.symm (not_congr
        ⟨fun hLe => ⟨restrict s β', hRestrH hsH, rfl, hLe⟩, fun ⟨_, _, rfl, hLe⟩ => hLe⟩)
  have hEDense : Pβ'.IsDense E := fun w hwP => by
    by_cases h : ∃ v ∈ Pβ'.P, Pβ'.Le v w ∧ ∃ s ∈ Pα.P,
        ForcesEq Pβ (restrict v β) p_dot (check ∅ s) ∧ Pβ'.Le v (restrict s β')
    · obtain ⟨v, hvP, hvw, s, hsP, hvEq, hvs⟩ := h
      obtain ⟨hcatP, hcatR, hcatLe, _⟩ := csIterConcat_props spec hβ' hα hβ'α hvP hsP hvs
      obtain ⟨d, hdD, hdCat⟩ := hDDense _ hcatP
      have hdP := hDSub hdD
      have huP : restrict d β' ∈ Pβ'.P := csIterP_restrict_mem spec hβ'Ord hβ'M hαM hdP
      have huv : Pβ'.Le (restrict d β') v := hcatR ▸ csIter_le_restrict spec hβ' hα hdCat
      have huEq : ForcesEq Pβ (restrict (restrict d β') β) p_dot (check ∅ s) :=
        hvEq.mono (csIter_le_restrict spec hβ hβ' huv)
      exact ⟨restrict d β', ZFSet.mem_sep.mpr ⟨huP, Or.inl ⟨s, hsP, huEq, d, hdD,
        hdCat.trans hcatLe, Pβ'.le_refl _ huP⟩⟩, huv.trans hvw⟩
    · push Not at h
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inr h⟩, Pβ'.le_refl w hwP⟩
  exact ⟨hEN, hEDense⟩

/-- Reflects a choice function `f ∈ N` (`ZFSet.IsFunc A P_α f`) selecting witness extensions in
`D` for conditions `u ∈ A`. -/
private theorem csIter_dense_ext_choice_in_submodel {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {θ N α β β' D p_dot A : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hββ' : β ⊆ β') (hβ'α : β' ⊆ α)
    (hβN : β ∈ N) (hβ'N : β' ∈ N) (hDN : D ∈ N) (hpN : p_dot ∈ N) (hAN : A ∈ N) :
    let Pα := csIterPoset M spec hα
    let Pβ := csIterPoset M spec hβ
    let Pβ' := csIterPoset M spec hβ'
    let Good (u d : ZFSet.{u}) : Prop :=
      d ∈ D ∧ Pβ'.Le u (restrict d β') ∧
      ∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧ Pα.Le d s
    ∃ f ∈ N, ZFSet.IsFunc A Pα.P f ∧
      ∀ u ∈ A, (∃ d ∈ Pα.P, Good u d) → Good u (apply f u) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pα := csIterPoset M spec hα
  let Pβ := csIterPoset M spec hβ
  let Pβ' := csIterPoset M spec hβ'
  have hβα : β ⊆ α := fun x hx => hβ'α (hββ' hx)
  obtain ⟨hPβN, hLeβN, hPowβH⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ hβα hβN
  obtain ⟨_, hLeβ'N, _⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ' hβ'α hβ'N
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ; have hβ'M := csIter_mem_M spec hβ'
  have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDN)).1
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hpN)).1
  have hAH := hEl.2.2.1 hAN; have hAM := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  let Good (u d : ZFSet.{u}) : Prop :=
    d ∈ D ∧ Pβ'.Le u (restrict d β') ∧
    ∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧ Pα.Le d s
  have hCkDef := definable2_check (M := M.carrier) h0M; have hFEq := definable3_forcesEq Pβ
  have hFRC : Definable2 M.carrier (fun u s => ForcesEq Pβ (restrict u β) p_dot (check ∅ s)) :=
    (DefinablePred.ex (DefinablePred.ex
      (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
          (fun | 0 => 1 | 1 => 2 | _ => 0) |>.and
        ((hCkDef.reindex (fun | 0 => 3 | _ => 0)).and
          (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
            (fun | 0 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨w, _, c, _, hw, hc, hF⟩ => hw ▸ hc ▸ hF,
        fun hF => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, check ∅ (ρ 1),
          check_mem h0M (hρ 1), rfl, rfl, hF⟩⟩
  have hLeRestr : Definable2 M.carrier (fun u x => Pβ'.Le u (restrict x β')) :=
    (DefinablePred.ex
      ((((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβ'M).reindex
          (fun | 0 => 0 | _ => 2)).and (Pβ'.delta0_le 1 0).toDefinable)).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
        fun hLe => ⟨restrict (ρ 1) β', restrict_mem (hρ 1) hβ'M, rfl, hLe⟩⟩
  have hGoodDef : Definable2 M.carrier Good :=
    (((DefinablePred.mem TransitiveModel.nonempty 2 0).spec hDM).and
      (hLeRestr.and (DefinablePred.bex_const hTrans Pα.P_mem
        ((hFRC.reindex (fun | 0 => 1 | _ => 0)).and
          (Pα.delta0_le 2 0).toDefinable)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice Pα.P_mem
  let f₀ := ZFSet.sep (fun pr => ∃ u ∈ A, ∃ d ∈ Pα.P, pr = ZFSet.pair u d ∧
      ((Good u d ∧ ∃ ξ ∈ γ, ZFSet.pair ξ d ∈ e ∧
          ∀ η ∈ ξ, ∀ d' ∈ Pα.P, ZFSet.pair η d' ∈ e → ¬ Good u d') ∨
       ((∀ d' ∈ Pα.P, ¬ Good u d') ∧ d = ∅))) (ZFSet.prod A Pα.P)
  have hf₀M : f₀ ∈ M.carrier := by
    have hMin : Definable2 M.carrier (fun u d =>
        Good u d ∧ ∃ ξ ∈ γ, ZFSet.pair ξ d ∈ e ∧
          ∀ η ∈ ξ, ∀ d' ∈ Pα.P, ZFSet.pair η d' ∈ e → ¬ Good u d') :=
      (hGoodDef.and (DefinablePred.bex_const hTrans hγM
        (((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 0 2).toDefinable).and
          (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans Pα.P_mem
            ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 1 0).toDefinable.imp
              (hGoodDef.reindex (fun | 0 => 3 | _ => 0)).not)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hNone : Definable2 M.carrier (fun u d => (∀ d' ∈ Pα.P, ¬ Good u d') ∧ d = ∅) :=
      ((DefinablePred.ball_const hTrans Pα.P_mem
        (hGoodDef.reindex (fun | 0 => 1 | _ => 0)).not).and
        ((DefinablePred.eq TransitiveModel.nonempty 2 0).spec h0M)).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hPred : Definable1 M.carrier (fun pr => ∃ u ∈ A, ∃ d ∈ Pα.P, pr = ZFSet.pair u d ∧
        ((Good u d ∧ ∃ ξ ∈ γ, ZFSet.pair ξ d ∈ e ∧
            ∀ η ∈ ξ, ∀ d' ∈ Pα.P, ZFSet.pair η d' ∈ e → ¬ Good u d') ∨
         ((∀ d' ∈ Pα.P, ¬ Good u d') ∧ d = ∅))) :=
      (DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans Pα.P_mem
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          ((hMin.or hNone).reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hPred (TransitiveModel.prod_mem hAM Pα.P_mem)
  have hf₀H : f₀ ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hf₀M
      (prod_mem_heredCardLtIn hθM hθReg hWθ hAH (hEl.2.2.1 hPαN)) ZFSet.sep_subset
  have hf₀Func : ZFSet.IsFunc A Pα.P f₀ := by
    refine ⟨ZFSet.sep_subset, fun u huA => ?_⟩
    by_cases hEx : ∃ d ∈ Pα.P, Good u d
    · obtain ⟨d₀, hd₀P, hd₀G⟩ := hEx
      obtain ⟨ξ₀, hξ₀γ, hξ₀d₀⟩ := heSurj d₀ hd₀P
      let S : Set Ordinal.{u} :=
        { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ d ∈ Pα.P, ZFSet.pair ξ d ∈ e ∧ Good u d }
      obtain ⟨ξ, hξγ, hξrk, d, hdP, hξd, hdG⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, d₀, hd₀P, hξ₀d₀, hd₀G⟩
      have hMin : ∀ η ∈ ξ, ∀ d' ∈ Pα.P, ZFSet.pair η d' ∈ e → ¬ Good u d' :=
        fun η hη d' hd' hηd' hG' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, d', hd', hηd', hG'⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hη)
      refine ⟨d, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huA, hdP⟩, u, huA, d, hdP, rfl,
        Or.inl ⟨hdG, ξ, hξγ, hξd, hMin⟩⟩, fun d' hd' => ?_⟩
      obtain ⟨_, u', _, d'', hd''P, hEq, hCase⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hCase with ⟨hd'G, ξ', hξ'γ, hξ'd', hMin'⟩ | ⟨hNo, _⟩
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξγ) (hγOrd.mem hξ'γ) with
          hLt | rfl | hGt
        · exact (hMin' ξ hLt d hdP hξd hdG).elim
        · exact (isFunction_of_isFunc heFunc).2 ξ d' d hξ'd' hξd
        · exact (hMin ξ' hGt d' hd''P hξ'd' hd'G).elim
      · exact (hNo d hdP hdG).elim
    · push Not at hEx
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨huA, empty_mem_csIterP spec (csIter_mem_M spec hα)⟩, u, huA, ∅,
        empty_mem_csIterP spec (csIter_mem_M spec hα), rfl, Or.inr ⟨hEx, rfl⟩⟩, fun d' hd' => ?_⟩
      obtain ⟨_, u', _, d'', hd''P, hEq, hCase⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hCase with ⟨hd'G, _⟩ | ⟨_, rfl⟩
      · exact (hEx d' hd''P hd'G).elim
      · rfl
  have hf₀Spec : ∀ u ∈ A, (∃ d ∈ Pα.P, Good u d) → Good u (apply f₀ u) := fun u huA hEx => by
    have hPair := pair_apply_mem (isFunction_of_isFunc hf₀Func)
      ((dom_eq_of_isFunc hf₀Func).symm ▸ huA)
    obtain ⟨_, _, _, _, _, hEq, hCase⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases hCase with ⟨hG, _⟩ | ⟨hNo, _⟩
    · exact hG
    · obtain ⟨d, hdP, hdG⟩ := hEx; exact (hNo d hdP hdG).elim
  obtain ⟨φFRC, hφFRC⟩ := pureFormula_forcesEq_restrict_check (M := M.carrier)
  have hPF_FRC : PureFormula (fun T ρ => Realize T φFRC ρ) := ⟨φFRC, fun _ _ _ _ => Iff.rfl⟩
  let params : ℕ → ZFSet.{u} := fun
    | 0 => A | 1 => Pα.P | 2 => Pα.le | 3 => Pβ.P | 4 => Pβ.le
    | 5 => Pβ'.le | 6 => β | 7 => β' | 8 => D | 9 => p_dot | _ => ∅
  have hParamsN : ∀ i, params i ∈ N := fun i => by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
  let shFRC : ℕ → ℕ := fun | 0 => 2 | 1 => 0 | 2 => 7 | 3 => 8 | 4 => 10 | 5 => 13 | _ => 14
  have hPFGood := (PureDelta0.mem 0 11).toPureFormula.and
    ((PureFormula.ex ((pureDelta0_isRestrict 0 1 11).toPureFormula.and
      (PureDelta0.pair_mem 2 0 9).toPureFormula)).and
    (PureFormula.bex 4 ((hPF_FRC.reindex shFRC).and
      (PureDelta0.pair_mem 1 0 6).toPureFormula)))
  obtain ⟨φG, hφG⟩ := hPFGood
  have hPF_G : PureFormula (fun T ρ => Realize T φG ρ) := ⟨φG, fun _ _ _ _ => Iff.rfl⟩
  have hPFFunc := (PureDelta0.isFunc 1 2 0).toPureFormula.and
    (PureFormula.ball 1 ((PureFormula.bex 3 hPF_G).imp
      (PureFormula.bex 3 ((PureDelta0.pair_mem 1 0 2).toPureFormula.and hPF_G))))
  obtain ⟨φW, hφW⟩ := hPFFunc
  have hGIff : ∀ {f' u d}, f' ∈ heredCardLtIn M.carrier θ → u ∈ A → d ∈ Pα.P →
      (Realize { z | z ∈ heredCardLtIn M.carrier θ } φG
        (envCons d (envCons u (envCons f' params))) ↔ Good u d) := fun {f' u d} hf'H huA hdP => by
    have huH := hHTrans _ hAH huA
    have hdH := hHTrans _ (hEl.2.2.1 hPαN) hdP
    rw [hφG { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | _ | i <;>
        [exact hdH; exact huH; exact hf'H; exact hEl.2.2.1 (hParamsN i)])]
    simp only [envCons_zero, envCons_succ, params, Good]
    have hdRestrH : restrict d β' ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1
        (restrict_mem (hTrans Pα.P_mem hdP) hβ'M) hdH fun z hz => (mem_restrict.mp hz).1
    refine and_congr_right fun _ => and_congr
      ⟨fun ⟨_, _, rfl, hLe⟩ => hLe, fun hLe => ⟨restrict d β', hdRestrH, rfl, hLe⟩⟩
      (exists_congr fun s => and_congr_right fun hsP => and_congr_left fun _ => ?_)
    have hsH := hHTrans _ (hEl.2.2.1 hPαN) hsP
    exact hφFRC hθM hθReg hWθ Pβ hPowβH (hEl.2.2.1 hLeβN) huH hsH
      (hEl.2.2.1 hβN) (hEl.2.2.1 hpN) _ rfl rfl rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, shFRC] <;>
          first | exact huH | exact hsH | exact hEl.2.2.1 hPβN | exact hEl.2.2.1 hLeβN |
            exact hEl.2.2.1 hβN | exact hEl.2.2.1 hpN | exact hEl.2.2.1 h0N
  have hExH : ∃ f' ∈ heredCardLtIn M.carrier θ,
      Realize { z | z ∈ heredCardLtIn M.carrier θ } φW (envCons f' params) := by
    refine ⟨f₀, hf₀H, ?_⟩
    rw [hφW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by cases i <;> [exact hf₀H; exact hEl.2.2.1 (hParamsN _)])]
    simp only [envCons_zero, envCons_succ, params]
    refine ⟨hf₀Func, fun u huA ⟨d, hdP, hdR⟩ => ?_⟩
    have hdG := (hGIff hf₀H huA hdP).mp hdR
    have haP := apply_mem_codomain hf₀Func huA
    exact ⟨apply f₀ u, haP, pair_apply_mem (isFunction_of_isFunc hf₀Func)
      ((dom_eq_of_isFunc hf₀Func).symm ▸ huA),
      (hGIff hf₀H huA haP).mpr (hf₀Spec u huA ⟨d, hdP, hdG⟩)⟩
  obtain ⟨f, hfN, hfR⟩ := elemSubmodel_witness hEl.2.2 hParamsN hExH
  have hfH := hEl.2.2.1 hfN
  rw [hφW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
    (fun i => by cases i <;> [exact hfH; exact hEl.2.2.1 (hParamsN _)])] at hfR
  simp only [envCons_zero, envCons_succ, params] at hfR
  refine ⟨f, hfN, hfR.1, fun u huA ⟨d, hdP, hdG⟩ => ?_⟩
  obtain ⟨d', hd'P, hud', hd'R⟩ := hfR.2 u huA ⟨d, hdP, (hGIff hfH huA hdP).mpr hdG⟩
  have hd'Eq : apply f u = d' := apply_eq_of_mem (isFunction_of_isFunc hfR.1) hud'
  rw [hd'Eq]; exact (hGIff hfH huA hd'P).mp hd'R

/-- Given a dense `D ∈ N` in `P_α`, `β ⊆ β' ⊆ α` (`β, β' ∈ N`), a `P_β`-name `p_dot ∈ N`,
and `r' ∈ P_{β'}` forcing `p_dot ∈ P_α` and `p_dot|_{β'} ∈ G_{β'}`, build a `P_{β'}`-name
`p_next ∈ N` such that for every `P_{β'}`-generic `G' ∋ r'`, `val G' p_next ∈ D`,
`val G' p_next ≤_α val (G' ∩ P_β) p_dot`, and `restrict (val G' p_next) β' ∈ G'`. -/
theorem csIter_dense_extension_name_in_submodel {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {θ N α β β' D r' p_dot : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hββ' : β ⊆ β') (hβ'α : β' ⊆ α)
    (hβN : β ∈ N) (hβ'N : β' ∈ N)
    (hDN : D ∈ N) (hDSub : D ⊆ (csIterPoset M spec hα).P)
    (hDDense : (csIterPoset M spec hα).IsDense D)
    (hpN : p_dot ∈ N) (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hr'Force : ∀ (G' : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ') G' → r' ∈ G' →
      let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G' }
      val Gβ p_dot ∈ (csIterPoset M spec hα).P ∧ restrict (val Gβ p_dot) β' ∈ G') :
    ∃ p_next ∈ N, IsName (csIterPoset M spec hβ').P p_next ∧
      ∀ (G' : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ') G' → r' ∈ G' →
        let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G' }
        val G' p_next ∈ D ∧
        (csIterPoset M spec hα).Le (val G' p_next) (val Gβ p_dot) ∧
        restrict (val G' p_next) β' ∈ G' := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pα := csIterPoset M spec hα
  let Pβ := csIterPoset M spec hβ
  let Pβ' := csIterPoset M spec hβ'
  obtain ⟨hPβ'N, hLeβ'N, _⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ' hβ'α hβ'N
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h0H := hEl.2.2.1 h0N
  have hβM := csIter_mem_M spec hβ
  have hβ'M := csIter_mem_M spec hβ'
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hpN)).1
  obtain ⟨hEN, hEDense⟩ := csIter_dense_ext_set_in_submodel spec hθM hθReg hWθ hα hPowαH hEl
    hPαN hLeαN hβ hβ' hββ' hβ'α hβN hβ'N hDN hDSub hDDense hpN
  obtain ⟨A, hAN, hAMax, hASubE⟩ := elemSubmodel_exists_maxAntichain_in hθM hθReg hEl.2.2 Pβ'
    hPβ'N hLeβ'N hEN ZFSet.sep_subset hEDense
  have hAH := hEl.2.2.1 hAN
  have hAM := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  obtain ⟨f, hfN, hfFunc, hfSpec⟩ := csIter_dense_ext_choice_in_submodel spec hθM hθReg hWθ hα
    hPowαH hEl hPαN hLeαN hβ hβ' hββ' hβ'α hβN hβ'N hDN hpN hAN
  have hfM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hfN)).1
  have hUH : ZFSet.sUnion Pα.P ∈ heredCardLtIn M.carrier θ :=
    sUnion_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 hPαN)
  obtain ⟨C, hCH, hCIff⟩ := exists_checkImage_mem_heredCardLtIn hθM hθReg hWθ hUH
  have hCM := ((mem_heredCardLtIn hθM hθReg.1).mp hCH).1
  have hCkDef := definable2_check (M := M.carrier) h0M
  let p_next := ZFSet.sep (fun z => ∃ c ∈ C, ∃ u ∈ A, z = ZFSet.pair c u ∧
      ∃ d ∈ Pα.P, ZFSet.pair u d ∈ f ∧ ∃ x ∈ d, c = check ∅ x) (ZFSet.prod C A)
  have hpnM : p_next ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hCM (DefinablePred.bex_const hTrans hAM
      ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
        (DefinablePred.bex_const hTrans Pα.P_mem
          ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hfM 1 0).toDefinable.and
            (DefinablePred.bex hTrans 0 (hCkDef.reindex (fun | 0 => 0 | _ => 3)))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hCM hAM)
  have hpnH : p_next ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hpnM
      (prod_mem_heredCardLtIn hθM hθReg hWθ hCH hAH) ZFSet.sep_subset
  have hpnIff : ∀ z, z ∈ p_next ↔ ∃ c u, z = ZFSet.pair c u ∧ u ∈ A ∧
      ∃ d ∈ Pα.P, ZFSet.pair u d ∈ f ∧ ∃ x ∈ d, c = check ∅ x := fun z => by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, c, _, u, huA, rfl, hRest⟩; exact ⟨c, u, rfl, huA, hRest⟩
    · rintro ⟨c, u, rfl, huA, d, hdP, hud, x, hxd, rfl⟩
      have hcC : check ∅ x ∈ C := (hCIff _).mpr ⟨x, ZFSet.mem_sUnion.mpr ⟨d, hdP, hxd⟩, rfl⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hcC, huA⟩, _, hcC, u, huA, rfl, d, hdP, hud, x, hxd, rfl⟩
  have hpnN : p_next ∈ N := by
    let paramsP : ℕ → ZFSet.{u} := fun | 0 => A | 1 => Pα.P | 2 => f | _ => ∅
    have hPPN : ∀ i, paramsP i ∈ N := fun i => by rcases i with _ | _ | _ | _ <;> assumption
    let shCk1 : ℕ → ℕ := fun | 0 => 9 | 1 => 0 | _ => 3
    have hPF1 := PureFormula.ball 0 (PureFormula.bex_pair 0
      ((PureDelta0.mem 0 4).toPureFormula.and
        (PureFormula.bex 5 ((PureDelta0.pair_mem 1 0 7).toPureFormula.and
          (PureFormula.bex 0 (pureFormula_isCheck.reindex shCk1))))))
    let shCk2 : ℕ → ℕ := fun | 0 => 8 | 1 => 1 | _ => 0
    have hPF2 := PureFormula.ball 1 (PureFormula.ball 3
      ((PureDelta0.pair_mem 1 0 5).toPureFormula.imp
        (PureFormula.ball 0 (PureFormula.ex ((pureFormula_isCheck.reindex shCk2).and
          (PureDelta0.pair_mem 0 3 4).toPureFormula)))))
    obtain ⟨φU, hφU⟩ := hPF1.and hPF2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φU) hPPN hpnH fun X hXH => ?_
    rw [hφU { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by cases i <;> [exact hXH; exact hEl.2.2.1 (hPPN _)])]
    simp only [Function.comp_apply, envCons_zero, envCons_succ, shCk1, shCk2, paramsP]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [hpnIff]
      constructor
      · intro hzX
        obtain ⟨c, u, rfl, huA, d, hdP, hud, x, hxd, f', _, hfA, hxd', hxc⟩ := h1 z hzX
        exact ⟨c, u, rfl, huA, d, hdP, hud, x, hxd,
          (apply_eq_of_mem hfA.1 hxc).symm.trans (hfA.apply_eq hxd')⟩
      · rintro ⟨c, u, rfl, huA, d, hdP, hud, x, hxd, rfl⟩
        obtain ⟨c', _, ⟨f', _, hfA, hxd', hxc'⟩, hc'u⟩ := h2 u huA d hdP hud x hxd
        have hc'Eq : c' = check ∅ x := (apply_eq_of_mem hfA.1 hxc').symm.trans (hfA.apply_eq hxd')
        rwa [hc'Eq] at hc'u
    · rintro rfl
      refine ⟨fun z hz => ?_, fun u huA d hdP hud x hxd => ?_⟩
      · obtain ⟨c, u, rfl, huA, d, hdP, hud, x, hxd, rfl⟩ := (hpnIff z).mp hz
        exact ⟨_, u, rfl, huA, d, hdP, hud, x, hxd,
          exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H
            (hHTrans _ (hHTrans _ (hEl.2.2.1 hPαN) hdP) hxd)⟩
      · have hxH := hHTrans _ (hHTrans _ (hEl.2.2.1 hPαN) hdP) hxd
        exact ⟨check ∅ x, check_mem_heredCardLtIn hθM hθReg hWθ h0H hxH,
          exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H hxH,
          (hpnIff _).mpr ⟨_, u, rfl, huA, d, hdP, hud, x, hxd, rfl⟩⟩
  have hpnName : IsName Pβ'.P p_next := by
    rw [isName_iff]; intro z hz
    obtain ⟨c, u, rfl, huA, _, _, _, x, _, rfl⟩ := (hpnIff z).mp hz
    exact ⟨check ∅ x, u, rfl, hAMax.1.1 huA, isName_check Pβ'.one_mem_P x⟩
  refine ⟨p_next, hpnN, hpnName, fun G' hG' hr'G' => ?_⟩
  let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G' }
  have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hβ' hββ' hG'
  have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
  have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
  obtain ⟨u, huA, huG'⟩ : ∃ u ∈ A, u ∈ G' := by
    let EA := ZFSet.sep (fun w => ∃ a ∈ A, Pβ'.Le w a) Pβ'.P
    have hEAM : EA ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (Pβ'.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) Pβ'.P_mem
    have hEADense : Pβ'.IsDense EA := fun p hpP => by
      obtain ⟨a, haA, w, hwP, hwp, hwa⟩ := hAMax.2 p hpP
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwp⟩
    obtain ⟨w, hwG', hwEA⟩ := hG'.meets_dense EA hEAM hEADense
    obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwEA
    exact ⟨a, haA, hG'.upward hwG' (hAMax.1.1 haA) hwa⟩
  have hValNext : val G' p_next = apply f u := by
    ext y; rw [mem_val]
    have hPairF := pair_apply_mem (isFunction_of_isFunc hfFunc)
      ((dom_eq_of_isFunc hfFunc).symm ▸ huA)
    constructor
    · rintro ⟨c, u', hcu', hu'G', rfl⟩
      obtain ⟨c', u'', hEq, hu'A, d, hdP, hu'd, x, hxd, rfl⟩ := (hpnIff _).mp hcu'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have huEq : u' = u := by
        by_contra hNe
        obtain ⟨w, hwG', hwu', hwu⟩ := hG'.directed hu'G' huG'
        exact hAMax.1.2 u' hu'A u huA hNe ⟨w, hG'.subset hwG', hwu', hwu⟩
      subst huEq
      rw [val_check h0G', apply_eq_of_mem (isFunction_of_isFunc hfFunc) hu'd]
      exact hxd
    · intro hy
      exact ⟨check ∅ y, u, (hpnIff _).mpr ⟨_, u, rfl, huA, apply f u,
        apply_mem_codomain hfFunc huA, hPairF, y, hy, rfl⟩, huG', val_check h0G' y⟩
  have huE := hASubE huA
  obtain ⟨hsP, hsRestrG'⟩ := hr'Force G' hG' hr'G'
  let s₀ := val Gβ p_dot
  rcases (ZFSet.mem_sep.mp huE).2 with ⟨s, hsP', huEq, d, hdD, hds, hud⟩ | huNo
  · obtain ⟨hfuD, hufR, s', hs'P, huEq', hfus'⟩ :=
      hfSpec u huA ⟨d, hDSub hdD, hdD, hud, s, hsP', huEq, hds⟩
    have huβGβ : restrict u β ∈ Gβ :=
      ⟨csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hβ'M (hG'.subset huG'),
        hG'.upward huG' (csIterP_mono spec hβM hβ'M hββ'
          (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hβ'M (hG'.subset huG')))
          (csIter_le_restrict_self spec hβ hβ' hββ' (hG'.subset huG'))⟩
    have hs'Eq : s₀ = s' :=
      ((truth_eq hGβ hpM (check_mem h0M (hTrans Pα.P_mem hs'P)) hpName
        (isName_check Pβ.one_mem_P s')).mpr ⟨restrict u β, huβGβ, huEq'⟩).trans (val_check h0Gβ s')
    rw [hValNext]
    exact ⟨hfuD, show Pα.Le (apply f u) s₀ from hs'Eq.symm ▸ hfus',
      hG'.upward huG' hufR.mem_right hufR⟩
  · exfalso
    obtain ⟨w₁, hw₁Gβ, hw₁Eq⟩ := (truth_eq hGβ hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
      (isName_check Pβ.one_mem_P s₀)).mp (val_check h0Gβ s₀).symm
    obtain ⟨v₁, hv₁G', hv₁u, hv₁w₁⟩ := hG'.directed huG' hw₁Gβ.2
    obtain ⟨v, hvG', hvv₁, hvs⟩ := hG'.directed hv₁G' hsRestrG'
    have hvβw₁ : Pβ.Le (restrict v β) w₁ := by
      have hvw₁ : Pβ'.Le v w₁ := hvv₁.trans hv₁w₁
      have hRestrW : restrict w₁ β = w₁ := by
        have hwS := (mem_csIterP spec hβ).mp hw₁Gβ.1
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨γ, valγ, rfl⟩ := hwS.2.1.1 z hz
          exact ⟨hz, γ, hwS.2.2.1 (mem_dom.mpr ⟨valγ, hz⟩), valγ, rfl⟩⟩
      rw [← hRestrW]; exact csIter_le_restrict spec hβ hβ' hvw₁
    exact huNo v (hG'.subset hvG') (hvv₁.trans hv₁u) s₀ hsP (hw₁Eq.mono hvβw₁) hvs

end ShelahPreservation

end TopologyByExample.Forcing
