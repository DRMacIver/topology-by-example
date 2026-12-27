/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Submodels.Elementary

/-!
# Proper forcing preserves `ω₁`

In a generic extension by a proper poset, `ω₁` of the ground model is still uncountable.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section ProperPreservesAleph1

private theorem proper_surj_omega_aleph1_dense_bound (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hProp : IsProperIn M.carrier poset)
    {φSurj : ZFFormula}
    (hφSurj : ∀ (N : Set ZFSet.{u}), (∀ x y, x ∈ N → y ∈ x → y ∈ N) →
      ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ N) →
        (Realize N φSurj ρ ↔ IsSurjection (ρ 0) (ρ 1) (ρ 2)))
    {τ p : ZFSet.{u}} (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hpP : p ∈ poset.P)
    (hpF : Forces poset φSurj p (fun
      | 0 => check poset.one ZFSet.omega.{u}
      | 1 => check poset.one (aleph1In M.carrier)
      | _ => τ)) :
    poset.IsDenseBelow p (ZFSet.sep (fun q => ∃ δ ∈ aleph1In M.carrier,
      ∀ r ∈ poset.P, poset.Le r q → ∀ n ∈ ZFSet.omega.{u}, ∀ α ∈ aleph1In M.carrier,
        ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one α)) τ →
        α ∈ δ) poset.P) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hpM : p ∈ M.carrier := hTrans poset.P_mem hpP
  let ρNames : ℕ → ZFSet.{u} := fun
    | 0 => check poset.one ZFSet.omega.{u}
    | 1 => check poset.one (aleph1In M.carrier)
    | _ => τ
  have hρM : ∀ i, ρNames i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _
    · exact check_mem poset.one_mem hW
    · exact check_mem poset.one_mem aleph1In_mem
    · exact hτM
  have hρName : ∀ i, IsName poset.P (ρNames i) := fun i => by
    rcases i with _ | _ | _
    · exact isName_check poset.one_mem_P _
    · exact isName_check poset.one_mem_P _
    · exact hτName
  intro p' hp'P hp'p
  have hp'M : p' ∈ M.carrier := hTrans poset.P_mem hp'P
  let S_par := insert (TransitiveModel.powersetIn M.carrier poset.P)
    (insert poset.le (insert poset.one (insert p (insert p' ({τ} : ZFSet.{u})))))
  have hS_parM : S_par ∈ M.carrier :=
    TransitiveModel.insert_mem (TransitiveModel.powersetIn_mem poset.P_mem)
      (TransitiveModel.insert_mem poset.le_mem
        (TransitiveModel.insert_mem poset.one_mem
          (TransitiveModel.insert_mem hpM
            (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM)))))
  obtain ⟨θ, hθM, hθReg, h1θ, hS_parH⟩ :=
    exists_regular_uncountable_cardinal_with (M := M.carrier) hS_parM
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPowH : TransitiveModel.powersetIn M.carrier poset.P ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert _ _)
  have hPH : poset.P ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hPowH ((TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨poset.P_mem, fun _ h => h⟩)
  have hLeH : poset.le ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hOneH : poset.one ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert _ _)))
  have hpH : p ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hp'H : p' ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  have hτH : τ ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))))))
  let X := insert poset.P (insert poset.le (insert poset.one
    (insert p (insert p' ({τ} : ZFSet.{u})))))
  have hXM : X ∈ M.carrier :=
    TransitiveModel.insert_mem poset.P_mem
      (TransitiveModel.insert_mem poset.le_mem
        (TransitiveModel.insert_mem poset.one_mem
          (TransitiveModel.insert_mem hpM
            (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM)))))
  have hXSub : X ⊆ heredCardLtIn M.carrier θ := fun z hz => by
    simp only [X, ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  have hXCnt : IsCountableIn M.carrier X :=
    isCountableIn_insert poset.P_mem (TransitiveModel.insert_mem poset.le_mem
      (TransitiveModel.insert_mem poset.one_mem (TransitiveModel.insert_mem hpM
        (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM)))))
      (isCountableIn_insert poset.le_mem (TransitiveModel.insert_mem poset.one_mem
        (TransitiveModel.insert_mem hpM (TransitiveModel.insert_mem hp'M
          (TransitiveModel.singleton_mem hτM))))
        (isCountableIn_insert poset.one_mem (TransitiveModel.insert_mem hpM
          (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM)))
          (isCountableIn_insert hpM
            (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM))
            (isCountableIn_insert hp'M (TransitiveModel.singleton_mem hτM)
              (isCountableIn_singleton hτM)))))
  obtain ⟨N, _, hXSubN, hNEl⟩ :=
    exists_countable_elemSubmodel (heredCardLtIn_mem hθM) hXM hXSub hXCnt
  have hPN : poset.P ∈ N := hXSubN (ZFSet.mem_insert _ _)
  have hLeN : poset.le ∈ N := hXSubN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hOneN : poset.one ∈ N := hXSubN (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have hpN : p ∈ N := hXSubN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hp'N : p' ∈ N := hXSubN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  have hτN : τ ∈ N := hXSubN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))))))
  obtain ⟨q, hqP, hqp', hqGen⟩ :=
    hProp θ hθM hθReg h1θ hPowH N hNEl hPN hLeN p' hp'P hp'N
  let δ := N ∩ aleph1In M.carrier
  have hδ1 : δ ∈ aleph1In M.carrier :=
    (elemSubmodel_inter_aleph1In_isOrdinal hθM hθReg h1θ hNEl).2
  refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, δ, hδ1, fun r hrP hrq n hnW α hα1 hFM => ?_⟩, hqp'⟩
  let Dn := ZFSet.sep (fun u =>
    (∃ β ∈ aleph1In M.carrier,
      ForcesMem poset u (opairName poset.one (check poset.one n) (check poset.one β)) τ) ∨
    poset.Incompat u p) poset.P
  have hDnN : Dn ∈ N :=
    elemSubmodel_decides_fun_value_mem hθM hθReg h1θ poset hPowH hNEl.2.2
      hPN hLeN hOneN hpN hτN hnW
  have hDnDense : poset.IsDense Dn := by
    intro u huP
    by_cases hComp : poset.Compat u p
    · obtain ⟨v, hvP, hvu, hvp⟩ := hComp
      obtain ⟨H, hH, hvH⟩ := exists_generic M poset hvP
      have hpH' : p ∈ H := hH.upward hvH hpP hvp
      have hSurjH : IsSurjection ZFSet.omega.{u} (aleph1In M.carrier) (val H τ) := by
        have hR := (truth_lemma hH φSurj hρM hρName).mpr ⟨p, hpH', hpF⟩
        have hR' := (hφSurj _ (M.extend poset hH).model.trans (val H ∘ ρNames)
          fun i => ⟨ρNames i, hρM i, hρName i, rfl⟩).mp hR
        simpa only [Function.comp_apply, ρNames, val_check hH.one_mem] using hR'
      obtain ⟨β, hnm, _⟩ := hSurjH.1.2 n hnW
      have hβ1 : β ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp (hSurjH.1.1 hnm)).2
      have hOpName := isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P β)
      have hOpM := opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans hW hnW))
        (check_mem poset.one_mem (hTrans aleph1In_mem hβ1))
      have hValOp : val H (opairName poset.one (check poset.one n) (check poset.one β)) ∈
          val H τ := by
        rw [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem]; exact hnm
      obtain ⟨w, hwH, hwFM⟩ := (truth_mem hH hOpM hτM hOpName hτName).mp hValOp
      obtain ⟨w', hw'H, hw'v, hw'w⟩ := hH.directed hvH hwH
      exact ⟨w', ZFSet.mem_sep.mpr ⟨hH.subset hw'H,
        Or.inl ⟨β, hβ1, hwFM.mono hw'w⟩⟩, hw'v.trans hvu⟩
    · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr hComp⟩, poset.le_refl u huP⟩
  obtain ⟨a, haDnN, w, hwP, hwr, hwa⟩ := hqGen.2 Dn hDnN ZFSet.sep_subset hDnDense r hrq
  obtain ⟨haDn, haN⟩ := ZFSet.mem_inter.mp haDnN
  obtain ⟨_, hDisj⟩ := ZFSet.mem_sep.mp haDn
  have hCompAP : poset.Compat a p := ⟨w, hwP, hwa, ((hwr.trans hrq).trans hqp').trans hp'p⟩
  have hExβ : ∃ β ∈ aleph1In M.carrier,
      ForcesMem poset a (opairName poset.one (check poset.one n) (check poset.one β)) τ :=
    hDisj.resolve_right fun hInc => hInc hCompAP
  obtain ⟨β, hβδ, haFM⟩ :=
    elemSubmodel_forces_fun_value_witness hθM hθReg h1θ poset hPowH hNEl.2.2
      hPN hLeN hOneN haN hτN hnW hExβ
  obtain ⟨H, hH, hwH⟩ := exists_generic M poset hwP
  have hrH : r ∈ H := hH.upward hwH hrP hwr
  have haH : a ∈ H := hH.upward hwH hwa.mem_right hwa
  have hpH' : p ∈ H := hH.upward hwH hpP (((hwr.trans hrq).trans hqp').trans hp'p)
  have hSurjH : IsSurjection ZFSet.omega.{u} (aleph1In M.carrier) (val H τ) := by
    have hR := (truth_lemma hH φSurj hρM hρName).mpr ⟨p, hpH', hpF⟩
    have hR' := (hφSurj _ (M.extend poset hH).model.trans (val H ∘ ρNames)
      fun i => ⟨ρNames i, hρM i, hρName i, rfl⟩).mp hR
    simpa only [Function.comp_apply, ρNames, val_check hH.one_mem] using hR'
  have hβ1 : β ∈ aleph1In M.carrier := (ZFSet.mem_inter.mp hβδ).2
  have hαIn : ZFSet.pair n α ∈ val H τ := by
    have hVal := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem
        (hTrans hW hnW)) (check_mem poset.one_mem (hTrans aleph1In_mem hα1))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P α)) hτName).mpr ⟨r, hrH, hFM⟩
    rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hVal
  have hβIn : ZFSet.pair n β ∈ val H τ := by
    have hVal := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem
        (hTrans hW hnW)) (check_mem poset.one_mem (hTrans aleph1In_mem hβ1))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P β)) hτName).mpr ⟨a, haH, haFM⟩
    rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hVal
  have hαβ : α = β := (isFunction_of_isFunc hSurjH.1).2 n α β hαIn hβIn
  exact hαβ ▸ hβδ

/-- Proper forcing preserves `ω₁^M`. -/
theorem proper_preserves_aleph1 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hProp : IsProperIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let M' := (M.extend poset hG).carrier
  refine (eq_aleph1In_of_char (M := M')
    (subset_genericExtension poset hG.one_mem aleph1In_mem) isOrdinal_aleph1In
    ?_ fun α hα => ?_).symm
  · intro hCnt
    have h0_1 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    obtain ⟨f, hfM', hfSurj⟩ := hasSurjectionIn_of_hasInjectionIn (M := M')
      (subset_genericExtension poset hG.one_mem aleph1In_mem)
      (subset_genericExtension poset hG.one_mem hW) h0_1 hCnt
    obtain ⟨τ, hτM, hτName, hτVal⟩ := hfM'
    have hSurjP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsSurjection (ρ 0) (ρ 1) (ρ 2)) :=
      ((PureDelta0.isFunc 0 1 2).and
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))).of_iff fun _ => Iff.rfl
    obtain ⟨φSurj, _, hφSurj⟩ := hSurjP
    let ρNames : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one ZFSet.omega.{u}
      | 1 => check poset.one (aleph1In M.carrier)
      | _ => τ
    have hρM : ∀ i, ρNames i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _
      · exact check_mem poset.one_mem hW
      · exact check_mem poset.one_mem aleph1In_mem
      · exact hτM
    have hρName : ∀ i, IsName poset.P (ρNames i) := fun i => by
      rcases i with _ | _ | _
      · exact isName_check poset.one_mem_P _
      · exact isName_check poset.one_mem_P _
      · exact hτName
    have hRealM' : Realize M' φSurj (val G ∘ ρNames) := by
      refine (hφSurj M' TransitiveModel.trans (val G ∘ ρNames) fun i => ?_).mpr ?_
      · exact ⟨ρNames i, hρM i, hρName i, rfl⟩
      · simp only [Function.comp_apply, ρNames, val_check hG.one_mem, hτVal]
        exact hfSurj
    obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φSurj hρM hρName).mp hRealM'
    have hpP : p ∈ poset.P := hG.subset hpG
    let E := ZFSet.sep (fun q => ∃ δ ∈ aleph1In M.carrier,
      ∀ r ∈ poset.P, poset.Le r q → ∀ n ∈ ZFSet.omega.{u}, ∀ α ∈ aleph1In M.carrier,
        ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one α)) τ →
        α ∈ δ) poset.P
    have hEM : E ∈ M.carrier := by
      have hFPM := definable3_forcesPairMem poset hτM
      have hPred : Definable1 M.carrier (fun q => ∃ δ ∈ aleph1In M.carrier,
          ∀ r ∈ poset.P, poset.Le r q → ∀ n ∈ ZFSet.omega.{u}, ∀ α ∈ aleph1In M.carrier,
            ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one α)) τ →
            α ∈ δ) :=
        (DefinablePred.bex_const hTrans aleph1In_mem
          (DefinablePred.ball_const hTrans poset.P_mem
            ((poset.delta0_le 0 2).toDefinable.imp
              (DefinablePred.ball_const hTrans hW
                (DefinablePred.ball_const hTrans aleph1In_mem
                  ((hFPM.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).imp
                    (Delta0Pred.mem TransitiveModel.nonempty 0 3).toDefinable)))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hPred poset.P_mem
    have hEDense : poset.IsDenseBelow p E :=
      proper_surj_omega_aleph1_dense_bound M poset hProp hφSurj hτM hτName hpP hpF
    obtain ⟨q, hqG, hqE, _⟩ := hG.meets_denseBelow hpG hEM hEDense
    obtain ⟨_, δ, hδ1, hqBd⟩ := ZFSet.mem_sep.mp hqE
    obtain ⟨n, hnW, hnδ⟩ := hfSurj.2 δ hδ1
    have hValδ : val G (opairName poset.one (check poset.one n) (check poset.one δ)) ∈ val G τ := by
      rw [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem, hτVal]; exact hnδ
    obtain ⟨r₁, hr₁G, hr₁FM⟩ := (truth_mem hG
      (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans hW hnW))
        (check_mem poset.one_mem (hTrans aleph1In_mem hδ1))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P δ)) hτName).mp hValδ
    obtain ⟨r, hrG, hrq, hrr₁⟩ := hG.directed hqG hr₁G
    exact ZFSet.mem_irrefl δ (hqBd r (hG.subset hrG) hrq n hnW δ hδ1 (hr₁FM.mono hrr₁))
  · obtain ⟨f, hfM, hfInj⟩ := isCountableIn_of_mem_aleph1In (M := M.carrier) hα
    exact ⟨f, subset_genericExtension poset hG.one_mem hfM, hfInj⟩

end ProperPreservesAleph1

end TopologyByExample.Forcing
