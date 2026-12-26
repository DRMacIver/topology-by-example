/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.VStage

/-!
# Closure of the ultrapower under sequences of length `λ`

Every sequence of length `λ` in `M` with values in the ultrapower is an element of the ultrapower.
Hence the ultrapower contains every set of `M` whose transitive closure has size at most `λ`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem ultrapower_lambda_closed_choose_reps {κ lam U s V π : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hsM : s ∈ M) (hsFn : IsFunction s) (hsDom : dom s = lam)
    (hVM : V ∈ M) (hπM : π ∈ M)
    (hπ : IsUltCollapseApprox (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) π)
    (hRepEx : ∀ α ∈ lam, ∃ g ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V,
      apply π g = apply s α) :
    ∃ G ∈ M, ZFSet.IsFunc lam (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) G ∧
      ∀ α ∈ lam, apply G α ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V ∧
        apply π (apply G α) = apply s α := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let D := TransitiveModel.funsIn M P V
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  obtain ⟨μ, hμM, hμOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hDM
  let G := ZFSet.sep (fun p => ∃ α ∈ lam, ∃ g ∈ D, p = ZFSet.pair α g ∧
      ∃ y ∈ ran s, ZFSet.pair α y ∈ s ∧ ZFSet.pair g y ∈ π ∧
      ∃ ξ ∈ μ, ZFSet.pair ξ g ∈ e ∧
        ∀ η ∈ ξ, ∀ g' ∈ D, ZFSet.pair η g' ∈ e → ZFSet.pair g' y ∉ π) (ZFSet.prod lam D)
  have hGM : G ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=lam, 2=D, 3=s, 4=π, 5=μ, 6=e`
        ∃ α ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair α g ∧
          ∃ y ∈ ran (ρ 3), ZFSet.pair α y ∈ ρ 3 ∧ ZFSet.pair g y ∈ ρ 4 ∧
          ∃ ξ ∈ ρ 5, ZFSet.pair ξ g ∈ ρ 6 ∧
            ∀ η ∈ ξ, ∀ g' ∈ ρ 2, ZFSet.pair η g' ∈ ρ 6 → ZFSet.pair g' y ∉ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_ran 5
            ((PureDelta0.pair_mem 2 0 6).and
              ((PureDelta0.pair_mem 1 0 7).and
                (PureDelta0.bex 8
                  ((PureDelta0.pair_mem 0 2 10).and
                    (PureDelta0.ball 0 (PureDelta0.ball 7
                      ((PureDelta0.pair_mem 1 0 12).imp
                        (PureDelta0.pair_mem 0 3 10).not))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [lam, D, s, π, μ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hlamM hDM)
  have hGFunc : ZFSet.IsFunc lam D G := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    have hps := pair_apply_mem hsFn (hsDom.symm ▸ hα)
    have hyRan : apply s α ∈ ran s := mem_ran.mpr ⟨α, hps⟩
    obtain ⟨g₀, hg₀D, hg₀Eq⟩ := hRepEx α hα
    obtain ⟨ξ₀, hξ₀μ, hξ₀g₀⟩ := heSurj g₀ hg₀D
    let E : Set Ordinal.{u} := { rk | ∃ ξ ∈ μ, rk = ξ.rank ∧ ∃ g ∈ D,
      ZFSet.pair ξ g ∈ e ∧ ZFSet.pair g (apply s α) ∈ π }
    have hpg₀ : ZFSet.pair g₀ (apply s α) ∈ π :=
      hg₀Eq ▸ pair_apply_mem hπ.1 (by rw [hπ.2.1]; exact hg₀D)
    obtain ⟨ξ, hξμ, hξr, g, hgD, hξg, hgy⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) E
        ⟨ξ₀.rank, ξ₀, hξ₀μ, rfl, g₀, hg₀D, hξ₀g₀, hpg₀⟩
    have hMin : ∀ η ∈ ξ, ∀ g' ∈ D, ZFSet.pair η g' ∈ e → ZFSet.pair g' (apply s α) ∉ π :=
      fun η hη g' hg' hηg' hg'y =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) E
          ⟨η, hμOrd.isTransitive.mem_trans hη hξμ, rfl, g', hg', hηg', hg'y⟩
          (hξr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hgD⟩, α, hα, g, hgD, rfl,
      apply s α, hyRan, hps, hgy, ξ, hξμ, hξg, hMin⟩, fun g₁ hg₁ => ?_⟩
    obtain ⟨_, _, _, _, _, hp, y₁, _, hαy₁, hg₁y₁, ξ₁, hξ₁μ, hξ₁g₁, hMin₁⟩ := ZFSet.mem_sep.mp hg₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hyEq : y₁ = apply s α := (apply_eq_of_mem hsFn hαy₁).symm
    subst hyEq
    have hg₁D : g₁ ∈ D := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hg₁)).2
    have hξEq : ξ₁ = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hμOrd.mem hξ₁μ) (hμOrd.mem hξμ) with
        hlt | heq | hgt
      · exact (hMin ξ₁ hlt g₁ hg₁D hξ₁g₁ hg₁y₁).elim
      · exact heq
      · exact (hMin₁ ξ hgt g hgD hξg hgy).elim
    subst hξEq
    exact (isFunction_of_isFunc heFunc).2 ξ₁ g₁ g hξ₁g₁ hξg
  refine ⟨G, hGM, hGFunc, fun α hα => ?_⟩
  have hpg := pair_apply_mem (isFunction_of_isFunc hGFunc) ((dom_eq_of_isFunc hGFunc).symm ▸ hα)
  obtain ⟨_, _, _, _, _, hp, y, _, hαy, hgy, _⟩ := ZFSet.mem_sep.mp hpg
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨apply_mem_codomain hGFunc hα,
    (apply_eq_of_mem hπ.1 hgy).trans (apply_eq_of_mem hsFn hαy).symm⟩

private theorem ultrapower_lambda_closed_build_H {κ lam V G : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hVM : V ∈ M) (hGM : G ∈ M)
    (hGFunc : ZFSet.IsFunc lam (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) G) :
    ∃ H : UltFun M κ lam,
      ∀ x ∈ pKappaLambdaIn M κ lam, ZFSet.IsFunc x V (apply H.val x) ∧
        ∀ α ∈ x, ZFSet.pair α (apply (apply G α) x) ∈ apply H.val x := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let D := TransitiveModel.funsIn M P V
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  let W := TransitiveModel.powersetIn M (ZFSet.prod lam V)
  have hWM : W ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hlamM hVM)
  let H := ZFSet.sep (fun p => ∃ x ∈ P, ∃ f ∈ W, p = ZFSet.pair x f ∧
      ZFSet.IsFunc x V f ∧ ∀ α ∈ x, ∀ y ∈ V, ZFSet.pair α y ∈ f ↔
        ∃ g ∈ D, ZFSet.pair α g ∈ G ∧ ZFSet.pair x y ∈ g) (ZFSet.prod P W)
  have hHM : H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=P, 2=W, 3=V, 4=D, 5=G`
        ∃ x ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair x f ∧ ZFSet.IsFunc x (ρ 3) f ∧
          ∀ α ∈ x, ∀ y ∈ ρ 3, ZFSet.pair α y ∈ f ↔
            ∃ g ∈ ρ 4, ZFSet.pair α g ∈ ρ 5 ∧ ZFSet.pair x y ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.isFunc 1 5 0).and
            (PureDelta0.ball 1 (PureDelta0.ball 6
              ((PureDelta0.pair_mem 1 0 2).iff
                (PureDelta0.bex 8
                  ((PureDelta0.pair_mem 2 0 10).and (PureDelta0.pair_mem 4 1 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [P, W, V, D, G] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hPM hWM)
  have hHFunc : ZFSet.IsFunc P W H := by
    refine ⟨ZFSet.sep_subset, fun x hxP => ?_⟩
    have hxM := TransitiveModel.trans hPM hxP
    have hxSub : x ⊆ lam := ((mem_pKappaLambdaIn hlamM).mp hxP).2.1
    let fx := ZFSet.sep (fun p => ∃ α ∈ x, ∃ y ∈ V, p = ZFSet.pair α y ∧
        ∃ g ∈ D, ZFSet.pair α g ∈ G ∧ ZFSet.pair x y ∈ g) (ZFSet.prod x V)
    have hfxM : fx ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=p, 1=x, 2=V, 3=D, 4=G`
          ∃ α ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair α y ∧
            ∃ g ∈ ρ 3, ZFSet.pair α g ∈ ρ 4 ∧ ZFSet.pair (ρ 1) y ∈ g) :=
        PureDelta0.bex 1 (PureDelta0.bex 3
          ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 4 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := M) [x, V, D, G] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hxM hVM)
    have hfxW : fx ∈ W := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hlamM hVM)).mpr
      ⟨hfxM, fun p hp => by
        obtain ⟨α, hαx, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hxSub hαx, hyV⟩⟩
    have hfxFunc : ZFSet.IsFunc x V fx := by
      refine ⟨ZFSet.sep_subset, fun α hαx => ?_⟩
      have hαlam := hxSub hαx
      have hgD : apply G α ∈ D := apply_mem_codomain hGFunc hαlam
      have hgF := ((TransitiveModel.mem_funsIn hPM hVM).mp hgD).2
      have hαg := pair_apply_mem (isFunction_of_isFunc hGFunc)
        (by rw [dom_eq_of_isFunc hGFunc]; exact hαlam)
      have hyV := apply_mem_codomain hgF hxP
      have hxy := pair_apply_mem (isFunction_of_isFunc hgF)
        (by rw [dom_eq_of_isFunc hgF]; exact hxP)
      refine ⟨apply (apply G α) x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαx, hyV⟩,
        α, hαx, _, hyV, rfl, apply G α, hgD, hαg, hxy⟩, fun y₁ hy₁ => ?_⟩
      obtain ⟨_, _, _, _, _, hp, g₁, _, hαg₁, hxy₁⟩ := ZFSet.mem_sep.mp hy₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hgEq : g₁ = apply G α := (apply_eq_of_mem (isFunction_of_isFunc hGFunc) hαg₁).symm
      subst hgEq
      exact (apply_eq_of_mem (isFunction_of_isFunc hgF) hxy₁).symm
    have hfxIff : ∀ α ∈ x, ∀ y ∈ V, ZFSet.pair α y ∈ fx ↔
        ∃ g ∈ D, ZFSet.pair α g ∈ G ∧ ZFSet.pair x y ∈ g := fun α hαx y hyV => by
      simp only [fx, ZFSet.mem_sep, ZFSet.pair_mem_prod, hαx, hyV, true_and]
      constructor
      · rintro ⟨_, _, _, _, hp, hrest⟩; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hrest
      · intro hrest; exact ⟨α, hαx, y, hyV, rfl, hrest⟩
    refine ⟨fx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hfxW⟩,
      x, hxP, fx, hfxW, rfl, hfxFunc, hfxIff⟩, fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hf'Func, hf'Iff⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    ext p
    constructor
    · intro hp'
      obtain ⟨α, hαx, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (hf'Func.1 hp')
      exact (hfxIff α hαx y hyV).mpr ((hf'Iff α hαx y hyV).mp hp')
    · intro hp'
      obtain ⟨α, hαx, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (hfxFunc.1 hp')
      exact (hf'Iff α hαx y hyV).mpr ((hfxIff α hαx y hyV).mp hp')
  refine ⟨⟨H, hHM, isFunction_of_isFunc hHFunc, dom_eq_of_isFunc hHFunc⟩, fun x hxP => ?_⟩
  have hHpx := pair_apply_mem (isFunction_of_isFunc hHFunc)
    (by rw [dom_eq_of_isFunc hHFunc]; exact hxP)
  obtain ⟨_, _, _, _, _, hp, hfFunc, hfIff⟩ := ZFSet.mem_sep.mp hHpx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  refine ⟨hfFunc, fun α hαx => ?_⟩
  have hαlam := ((mem_pKappaLambdaIn hlamM).mp hxP).2.1 hαx
  have hgD : apply G α ∈ D := apply_mem_codomain hGFunc hαlam
  have hgF := ((TransitiveModel.mem_funsIn hPM hVM).mp hgD).2
  refine (hfIff α hαx _ (apply_mem_codomain hgF hxP)).mpr ⟨apply G α, hgD,
    pair_apply_mem (isFunction_of_isFunc hGFunc) (by rw [dom_eq_of_isFunc hGFunc]; exact hαlam),
    pair_apply_mem (isFunction_of_isFunc hgF) (by rw [dom_eq_of_isFunc hgF]; exact hxP)⟩

/-- **`λ`-Closure of the Ultrapower (`ultrapower_lambda_closed`)**: every function `s ∈ M` with
domain `λ` and all values in `N_U` belongs to `N_U`! -/
theorem ultrapower_lambda_closed {κ lam U s : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hsM : s ∈ M) (hsFn : IsFunction s) (hsDom : dom s = lam)
    (hsVal : ∀ α ∈ lam, apply s α ∈ ultrapowerCarrier M hκM hWκ hlamM hU) :
    s ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let γ := insert (ran s).rank.toZFSet (ran s).rank.toZFSet
  have hγM : γ ∈ M :=
    TransitiveModel.insert_mem (rank_toZFSet_mem (ran_mem hsM)) (rank_toZFSet_mem (ran_mem hsM))
  have hγOrd : ZFSet.IsOrdinal γ := ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)
  let V := vStageIn M γ
  have hVM : V ∈ M := vStageIn_mem hγM
  have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hγM hγOrd).mpr
    ⟨TransitiveModel.empty_mem M, by
      rw [ZFSet.rank_empty]
      have hpos : (∅ : ZFSet.{u}) ∈ γ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hγOrd with h | h | h
        · exact h
        · exfalso
          have hm : (ran s).rank.toZFSet ∈ γ := ZFSet.mem_insert _ _
          rw [← h] at hm; exact ZFSet.notMem_empty _ hm
        · exact (ZFSet.notMem_empty _ h).elim
      exact ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem hpos⟩
  have hVTrans : V.IsTransitive := fun a ha b hba => by
    obtain ⟨haM, hark⟩ := (mem_vStageIn_iff hγM hγOrd).mp ha
    exact (mem_vStageIn_iff hγM hγOrd).mpr
      ⟨TransitiveModel.trans haM hba, (ZFSet.rank_lt_of_mem hba).trans hark⟩
  let D := TransitiveModel.funsIn M P V
  obtain ⟨π, hπM, hπ⟩ := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).1
  have hRepEx : ∀ α ∈ lam, ∃ g ∈ D, apply π g = apply s α := fun α hα => by
    have hyN : apply s α ∈ N := hsVal α hα
    have hyRan : apply s α ∈ ran s := mem_ran.mpr ⟨α, pair_apply_mem hsFn (hsDom.symm ▸ hα)⟩
    have hyrk : (apply s α).rank < γ.rank :=
      (ZFSet.rank_lt_of_mem hyRan).trans (by
        have := ZFSet.rank_lt_of_mem (ZFSet.mem_insert (ran s).rank.toZFSet (ran s).rank.toZFSet)
        rwa [Ordinal.rank_toZFSet] at this)
    have hjγOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hγM hγOrd
    have hyjγ : (apply s α).rank < (ultrapowerEmb M hκM hWκ hlamM hU γ).rank := by
      have hsub := ord_subset_ultrapowerEmb hκM hWκ hlamM hU hγM hγOrd
      rcases ZFSet.IsOrdinal.mem_trichotomous hγOrd hjγOrd with hlt | heq | hgt
      · exact hyrk.trans (ZFSet.rank_lt_of_mem hlt)
      · exact heq ▸ hyrk
      · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
    have hyjV : apply s α ∈ ultrapowerEmb M hκM hWκ hlamM hU V := by
      rw [ultrapowerEmb_vStageIn hκM hWκ hlamM hU hγM hγOrd,
        mem_vStageIn_iff (M := N) (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hγM) hjγOrd]
      exact ⟨hyN, hyjγ⟩
    rw [ultrapowerEmb_eq hκM hWκ hlamM hU hVM, mem_ultCollapse] at hyjV
    obtain ⟨z, hz, hzy⟩ := hyjV
    induction z using Quotient.inductionOn with
    | _ g =>
      have hAU : ultMemSet M κ lam g.val (constUltFun hκM hlamM hVM).val ∈ U := hz
      have hInV : ∀ x ∈ ultMemSet M κ lam g.val (constUltFun hκM hlamM hVM).val,
          apply g.val x ∈ V := fun x hx => by
        have h1 := (ZFSet.mem_sep.mp hx).2
        rwa [constUltFun, apply_mkConstFunc (ZFSet.mem_sep.mp hx).1] at h1
      obtain ⟨g', hg'D, hg'Eq⟩ :=
        exists_funsIn_equiv_of_mem_range hκM hlamM hU hVM h0V g hAU hInV
      refine ⟨g'.val, hg'D, ?_⟩
      rw [← ultCollapse_eq_apply_approx hκM hWκ hlamM hU hVM hVTrans h0V hπ g' hg'D,
        Quotient.sound hg'Eq, hzy]
  obtain ⟨G, hGM, hGFunc, hGApp⟩ :=
    ultrapower_lambda_closed_choose_reps hκM hlamM hsM hsFn hsDom hVM hπM hπ hRepEx
  obtain ⟨Hf, hHProp⟩ := ultrapower_lambda_closed_build_H hκM hlamM hVM hGM hGFunc
  let hN := ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) Hf)
  have hhNN : hN ∈ N := ⟨_, rfl⟩
  let S := ultCollapse hκM hWκ hlamM hU
    (Quotient.mk (ultSetoid M hκM hlamM hU) (idUltFun hκM hlamM))
  have hhNFunc : ZFSet.IsFunc S (ultrapowerEmb M hκM hWκ hlamM hU V) hN := by
    let ρ : ℕ → UltFun M κ lam := fun | 0 => idUltFun hκM hlamM
                                      | 1 => constUltFun hκM hlamM hVM
                                      | _ => Hf
    have hAll : ZFSet.sep (fun x => Realize M (isFunc 0 1 2) (fun i => apply (ρ i).val x)) P =
        P := by
      ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]; intro hxP
      have h0M : apply (ρ 0).val x ∈ M := by
        change apply (idUltFun hκM hlamM).val x ∈ M
        rw [apply_idUltFun hκM hlamM hxP]; exact TransitiveModel.trans hPM hxP
      have h1M : apply (ρ 1).val x ∈ M := by
        change apply (mkConstFunc (pKappaLambdaIn M κ lam) V) x ∈ M
        rw [apply_mkConstFunc hxP]; exact hVM
      have h2M : apply (ρ 2).val x ∈ M := apply_mem Hf.property.1 (TransitiveModel.trans hPM hxP)
      rw [realize_isFunc TransitiveModel.trans h0M h1M h2M]
      change ZFSet.IsFunc (apply (idUltFun hκM hlamM).val x)
        (apply (mkConstFunc (pKappaLambdaIn M κ lam) V) x) (apply Hf.val x)
      rw [apply_idUltFun hκM hlamM hxP, apply_mkConstFunc hxP]
      exact (hHProp x hxP).1
    have hR := (realize_ultrapowerCarrier_iff_los hκM hWκ hlamM hU (isFunc 0 1 2) ρ).mpr
      (by rw [hAll]; exact hU.top_mem)
    have h0N : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (ρ 0)) ∈ N :=
      ⟨_, rfl⟩
    have h1N : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (ρ 1)) ∈ N :=
      ⟨_, rfl⟩
    have h2N : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (ρ 2)) ∈ N :=
      ⟨_, rfl⟩
    rw [realize_isFunc (M := N) TransitiveModel.trans h0N h1N h2N] at hR
    change ZFSet.IsFunc S
      (ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU)
        (constUltFun hκM hlamM hVM))) hN at hR
    rwa [← ultrapowerEmb_eq hκM hWκ hlamM hU hVM] at hR
  have hhNVal : ∀ α ∈ lam, ZFSet.pair (ultrapowerEmb M hκM hWκ hlamM hU α) (apply s α) ∈ hN := by
    intro α hα
    have hαM := TransitiveModel.trans hlamM hα
    have hgD := (hGApp α hα).1
    have hgF := ((TransitiveModel.mem_funsIn hPM hVM).mp hgD).2
    let gf : UltFun M κ lam := ⟨apply G α, ((TransitiveModel.mem_funsIn hPM hVM).mp hgD).1,
      isFunction_of_isFunc hgF, dom_eq_of_isFunc hgF⟩
    have hgfCol : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) gf) =
        apply s α := by
      rw [ultCollapse_eq_apply_approx hκM hWκ hlamM hU hVM hVTrans h0V hπ gf hgD]
      exact (hGApp α hα).2
    let ρ : ℕ → UltFun M κ lam := fun | 0 => constUltFun hκM hlamM hαM | 1 => gf | _ => Hf
    have hFineU := hU.fine α hα
    have hPairU : ZFSet.sep (fun x => Realize M (pairMemF 0 1 2) (fun i => apply (ρ i).val x)) P ∈
        U := by
      refine hU.mem_of_superset hκM hlamM hFineU ?_ ZFSet.sep_subset fun x hxF => ?_
      · have hD := definable_realize_apply (M := M) (pairMemF 0 1 2) 0
          (fun i => (ρ i).val) (fun i => (ρ i).property.1)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]) hPM
      · obtain ⟨hxP, hαx⟩ := ZFSet.mem_sep.mp hxF
        refine ZFSet.mem_sep.mpr ⟨hxP, ?_⟩
        rw [realize_pairMemF (apply_mem Hf.property.1 (TransitiveModel.trans hPM hxP))]
        change ZFSet.pair (apply (mkConstFunc (pKappaLambdaIn M κ lam) α) x)
          (apply (apply G α) x) ∈ apply Hf.val x
        rw [apply_mkConstFunc hxP]
        exact (hHProp x hxP).2 α hαx
    have hR := (realize_ultrapowerCarrier_iff_los hκM hWκ hlamM hU (pairMemF 0 1 2) ρ).mpr hPairU
    rw [realize_pairMemF (M := N) hhNN] at hR
    change ZFSet.pair (ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU)
      (constUltFun hκM hlamM hαM)))
      (ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) gf)) ∈ hN at hR
    rwa [← ultrapowerEmb_eq hκM hWκ hlamM hU hαM, hgfCol] at hR
  obtain ⟨_, _, ⟨eN, heNN, heNBij, heNApp⟩, _⟩ :=
    ultrapower_idCollapse_and_j_kappa_gt_lambda hκM hWκ hκCard hlamM hlamOrd hU
  have hlamN : lam ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hlamM hlamOrd
  have hSN : S ∈ N := ⟨_, rfl⟩
  have hjVN : ultrapowerEmb M hκM hWκ hlamM hU V ∈ N :=
    ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hVM
  let s' := compFunc lam S (ultrapowerEmb M hκM hWκ hlamM hU V) eN hN
  have hs'N : s' ∈ N := compFunc_mem (M := N) hlamN hSN hjVN heNN hhNN
  have hs'Eq : s' = s := by
    have hs'Func : ZFSet.IsFunc lam (ultrapowerEmb M hκM hWκ hlamM hU V) s' :=
      isFunc_compFunc heNBij.1.1 hhNFunc
    ext p
    constructor
    · intro hp
      obtain ⟨α, hα, z, hzV, rfl⟩ := ZFSet.mem_prod.mp (hs'Func.1 hp)
      obtain ⟨_, _, w, hwS, hαw, hwz⟩ := pair_mem_compFunc.mp hp
      have hwEq : w = ultrapowerEmb M hκM hWκ hlamM hU α :=
        (apply_eq_of_mem (isFunction_of_isFunc heNBij.1.1) hαw).symm.trans (heNApp α hα)
      have hzEq : z = apply s α :=
        (isFunction_of_isFunc hhNFunc).2 _ z (apply s α) (hwEq ▸ hwz) (hhNVal α hα)
      rw [hzEq]
      exact pair_apply_mem hsFn (hsDom.symm ▸ hα)
    · intro hp
      obtain ⟨α, y, rfl⟩ := hsFn.1 p hp
      have hα : α ∈ lam := hsDom ▸ mem_dom.mpr ⟨y, hp⟩
      have hyEq : y = apply s α := (apply_eq_of_mem hsFn hp).symm
      rw [hyEq]
      have hjaS : ultrapowerEmb M hκM hWκ hlamM hU α ∈ S :=
        (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mpr ⟨α, hα, rfl⟩
      have hyjV : apply s α ∈ ultrapowerEmb M hκM hWκ hlamM hU V :=
        (ZFSet.pair_mem_prod.mp (hhNFunc.1 (hhNVal α hα))).2
      exact pair_mem_compFunc.mpr ⟨hα, hyjV, ultrapowerEmb M hκM hWκ hlamM hU α, hjaS,
        heNApp α hα ▸ pair_apply_mem (isFunction_of_isFunc heNBij.1.1)
          ((dom_eq_of_isFunc heNBij.1.1).symm ▸ hα),
        hhNVal α hα⟩
  exact hs'Eq ▸ hs'N

/-- Corollary of `λ`-closure: any `X ∈ M` with `X ⊆ N_U` and `HasInjectionIn M X lam`
lies in `N_U`. -/
theorem subset_mem_ultrapower_of_hasInjectionIn {κ lam U X : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hXM : X ∈ M) (hXSub : ∀ y ∈ X, y ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hXInj : HasInjectionIn M X lam) :
    X ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x₀, hx₀⟩
  · exact TransitiveModel.empty_mem N
  · obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hXM hlamM hx₀ hXInj
    have hsN : s ∈ N := ultrapower_lambda_closed hκM hWκ hκCard hlamM hlamOrd hU hsM
      (isFunction_of_isFunc hsFunc) (dom_eq_of_isFunc hsFunc)
      (fun α hα => hXSub _ (apply_mem_codomain hsFunc hα))
    have hRanEq : ran s = X := by
      ext y; rw [mem_ran]
      exact ⟨fun ⟨α, hαy⟩ => (ZFSet.pair_mem_prod.mp (hsFunc.1 hαy)).2,
        fun hy => let ⟨α, _, hαy⟩ := hsSurj y hy; ⟨α, hαy⟩⟩
    exact hRanEq ▸ ran_mem (M := N) hsN

/-- **Agreement of `N_U` with `M` on `H(λ^+)^M`**: `heredCardLtIn M (cardSuccIn M lam) ⊆ N_U`. -/
theorem heredCardLtIn_subset_ultrapower {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    ∀ x ∈ heredCardLtIn M (cardSuccIn M lam), x ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  intro x
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro hx
    have hθM := cardSuccIn_mem (M := M) hlamM
    have hθCard := isCardinalIn_cardSuccIn (M := M) hlamM
    obtain ⟨hxM, α, hαθ, htcInj⟩ := (mem_heredCardLtIn hθM hθCard).mp hx
    have hxSub : ∀ y ∈ x, y ∈ ultrapowerCarrier M hκM hWκ hlamM hU := fun y hyx =>
      ih y hyx (heredCardLtIn_isTransitive hθM hθCard x hx hyx)
    have hxInj : HasInjectionIn M x lam :=
      hasInjectionIn_trans hxM (tc_mem hxM) hlamM (hasInjectionIn_of_subset hxM (subset_tc x))
        (hasInjectionIn_trans (tc_mem hxM) (TransitiveModel.trans hθM hαθ) hlamM htcInj
          (hasInjectionIn_of_mem_cardSuccIn hlamM hαθ))
    exact subset_mem_ultrapower_of_hasInjectionIn hκM hWκ hκCard hlamM hlamOrd hU hxM hxSub hxInj

end TopologyByExample.Forcing
