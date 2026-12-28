/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Agreement
public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Restricted

/-!
# Laver functions

The definition of a Laver function for a supercompact cardinal `κ` in a transitive model, and of a
counterexample to it. The value of `j r` at `κ`, for a function `r` on `κ`, is computed by a
collapse in the model, and the ultrapower computes the same value.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For `α ⊆ λ`, the projection `x ↦ x ∩ α` collapses to `α` itself in `Ult(M, U)`. -/
theorem ultCollapse_proj_kappa_eq {α lam U : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαOrd : ZFSet.IsOrdinal α)
    (hlamM : lam ∈ M) (hαSub : α ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M α lam U) :
    ultCollapse hαM hWα hlamM hU
      (Quotient.mk (ultSetoid M hαM hlamM hU) (projUltFun hαM hlamM hαM)) = α := by
  ext w
  rw [mem_ultCollapse_projUltFun hαM hWα hlamM hαM hαSub hU]
  constructor
  · rintro ⟨β, hβα, rfl⟩
    rwa [j_U_eq_self_of_lt_kappa hαM hWα hαOrd hlamM hU hβα]
  · intro hwα
    exact ⟨w, hwα, (j_U_eq_self_of_lt_kappa hαM hWα hαOrd hlamM hU hwα).symm⟩

/-- Given `r : α → V_α^M`, the function `laverEvalFun M α lam r : P_α(λ)^M → V_α^M` sends
`z ↦ apply r (z ∩ α)` when `z ∩ α ∈ α`, and `z ↦ ∅` otherwise. -/
def laverEvalFun (M : Set ZFSet.{u}) [TransitiveModel M] (α lam r : ZFSet.{u}) : ZFSet.{u} :=
  let P := pKappaLambdaIn M α lam
  let V := vStageIn M α
  ZFSet.sep (fun p => ∃ z ∈ P, ∃ y ∈ V, p = ZFSet.pair z y ∧
    ((z ∩ α ∈ α ∧ ZFSet.pair (z ∩ α) y ∈ r) ∨ (z ∩ α ∉ α ∧ y = ∅))) (ZFSet.prod P V)

theorem laverEvalFun_mem_funsIn {α lam r : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαOrd : ZFSet.IsOrdinal α)
    (hlamM : lam ∈ M) (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α (vStageIn M α) r) :
    laverEvalFun M α lam r ∈ TransitiveModel.funsIn M (pKappaLambdaIn M α lam) (vStageIn M α) := by
  let P := pKappaLambdaIn M α lam
  let V := vStageIn M α
  have hPM := pKappaLambdaIn_mem (M := M) hαM hlamM
  have hVM := vStageIn_mem (M := M) hαM
  have h0α : (∅ : ZFSet.{u}) ∈ α :=
    hαOrd.isTransitive.mem_trans ZFSet.omega_zero hWα
  have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hαM hαOrd).mpr
    ⟨TransitiveModel.empty_mem M, ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem h0α⟩
  let pr := (projUltFun (M := M) hαM hlamM hαM).val
  have hprM : pr ∈ M := (projUltFun (M := M) hαM hlamM hαM).property.1
  have hprFn := (projUltFun (M := M) hαM hlamM hαM).property.2.1
  have hprDom := (projUltFun (M := M) hαM hlamM hαM).property.2.2
  have hSepM : laverEvalFun M α lam r ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=P, 2=V, 3=α, 4=r, 5=pr`
        ∃ z ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair z y ∧
          ∃ i ∈ ran (ρ 5), ZFSet.pair z i ∈ ρ 5 ∧
            ((i ∈ ρ 3 ∧ ZFSet.pair i y ∈ ρ 4) ∨ (i ∉ ρ 3 ∧ ∀ w ∈ y, w ∈ y ∧ w ∉ y))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_ran 7
            ((PureDelta0.pair_mem 2 0 8).and
              (((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 0 1 7)).or
                ((PureDelta0.mem 0 6).not.and
                  (PureDelta0.ball 1 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 2).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [P, V, α, r, pr] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    unfold laverEvalFun
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hPM hVM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun z => and_congr_right fun hzP =>
      exists_congr fun y => and_congr_right fun _ => and_congr_right fun _ => ?_
    have hEmptyIff : (∀ w ∈ y, w ∈ y ∧ w ∉ y) ↔ y = ∅ := by
      constructor
      · intro h; ext w; simp only [ZFSet.notMem_empty, iff_false]; intro hw; exact (h w hw).2 hw
      · intro h w hw; subst h; exact (ZFSet.notMem_empty _ hw).elim
    constructor
    · rintro ⟨i, _, hzi, hor⟩
      have hiEq : i = z ∩ α :=
        (apply_eq_of_mem hprFn hzi).symm.trans (apply_projUltFun hαM hlamM hαM hzP)
      subst hiEq
      exact hor.imp id fun ⟨h1, h2⟩ => ⟨h1, hEmptyIff.mp h2⟩
    · intro hor
      have hzi : ZFSet.pair z (z ∩ α) ∈ pr := by
        rw [← apply_projUltFun hαM hlamM hαM hzP]
        exact pair_apply_mem hprFn (by rw [hprDom]; exact hzP)
      exact ⟨z ∩ α, mem_ran.mpr ⟨z, hzi⟩, hzi, hor.imp id fun ⟨h1, h2⟩ => ⟨h1, hEmptyIff.mpr h2⟩⟩
  refine (TransitiveModel.mem_funsIn hPM hVM).mpr ⟨hSepM, ?_, fun z hzP => ?_⟩
  · unfold laverEvalFun; exact ZFSet.sep_subset
  · by_cases hi : z ∩ α ∈ α
    · have hyV : apply r (z ∩ α) ∈ V := apply_mem_codomain hrFunc hi
      have hip : ZFSet.pair (z ∩ α) (apply r (z ∩ α)) ∈ r :=
        pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hi)
      refine ⟨apply r (z ∩ α), ?_, fun y' hy' => ?_⟩
      · unfold laverEvalFun
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzP, hyV⟩,
          z, hzP, _, hyV, rfl, Or.inl ⟨hi, hip⟩⟩
      · unfold laverEvalFun at hy'
        obtain ⟨_, _, _, _, _, hp, hor⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases hor with ⟨_, hmem⟩ | ⟨hnot, _⟩
        · exact (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hmem).symm
        · exact (hnot hi).elim
    · refine ⟨∅, ?_, fun y' hy' => ?_⟩
      · unfold laverEvalFun
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzP, h0V⟩,
          z, hzP, ∅, h0V, rfl, Or.inr ⟨hi, rfl⟩⟩
      · unfold laverEvalFun at hy'
        obtain ⟨_, _, _, _, _, hp, hor⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases hor with ⟨hmem, _⟩ | ⟨_, rfl⟩
        · exact (hi hmem).elim
        · rfl

theorem apply_laverEvalFun_of_mem {α lam r z : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαOrd : ZFSet.IsOrdinal α)
    (hlamM : lam ∈ M) (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α (vStageIn M α) r)
    (hzP : z ∈ pKappaLambdaIn M α lam) (hi : z ∩ α ∈ α) :
    apply (laverEvalFun M α lam r) z = apply r (z ∩ α) := by
  have hf := ((TransitiveModel.mem_funsIn (pKappaLambdaIn_mem hαM hlamM) (vStageIn_mem hαM)).mp
    (laverEvalFun_mem_funsIn hαM hWα hαOrd hlamM hrM hrFunc)).2
  have hp := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hzP)
  unfold laverEvalFun at hp
  obtain ⟨_, _, _, _, _, hpeq, hor⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
  rcases hor with ⟨_, hmem⟩ | ⟨hnot, _⟩
  · exact (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hmem).symm
  · exact (hnot hi).elim

/-- **`apply (j_U r) α = apply π (laverEvalFun M α lam r)`** for every Mostowski collapse
approximation `π` on `funsIn M (P_α(λ)^M) (V_α^M)`. -/
theorem apply_ultrapowerEmb_kappa_eq_approx {α lam U r π : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαCard : IsCardinalIn M α)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam) (hαSub : α ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M α lam U)
    (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α (vStageIn M α) r)
    (hπ : IsUltCollapseApprox (pKappaLambdaIn M α lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M α lam) (vStageIn M α)) π) :
    apply (ultrapowerEmb M hαM hWα hlamM hU r) α = apply π (laverEvalFun M α lam r) := by
  let N := ultrapowerCarrier M hαM hWα hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hαM hWα hlamM hU
  let P := pKappaLambdaIn M α lam
  let V := vStageIn M α
  have hPM := pKappaLambdaIn_mem (M := M) hαM hlamM
  have hVM := vStageIn_mem (M := M) hαM
  have h0α : (∅ : ZFSet.{u}) ∈ α := hαCard.1.isTransitive.mem_trans ZFSet.omega_zero hWα
  have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hαM hαCard.1).mpr
    ⟨TransitiveModel.empty_mem M, ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem h0α⟩
  have hVTrans : V.IsTransitive := fun a ha b hba => by
    obtain ⟨haM, hark⟩ := (mem_vStageIn_iff hαM hαCard.1).mp ha
    exact (mem_vStageIn_iff hαM hαCard.1).mpr
      ⟨TransitiveModel.trans haM hba, (ZFSet.rank_lt_of_mem hba).trans hark⟩
  have hEvalD := laverEvalFun_mem_funsIn hαM hWα hαCard.1 hlamM hrM hrFunc
  obtain ⟨hEvalM, hEvalF⟩ := (TransitiveModel.mem_funsIn hPM hVM).mp hEvalD
  let hf : UltFun M α lam := ⟨laverEvalFun M α lam r, hEvalM,
    isFunction_of_isFunc hEvalF, dom_eq_of_isFunc hEvalF⟩
  have hColEq : ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU) hf) =
      apply π (laverEvalFun M α lam r) :=
    ultCollapse_eq_apply_approx hαM hWα hlamM hU hVM hVTrans h0V hπ hf hEvalD
  -- Since `α ⊆ lam ∈ j_U α`, we have `α ∈ j_U α`, so `{ z ∈ P | z ∩ α ∈ α } ∈ U`!
  have hαInJα : α ∈ ultrapowerEmb M hαM hWα hlamM hU α := by
    have hlamLt := j_U_kappa_gt_lambda hαM hWα hαCard hlamM hlamOrd hU
    have hjαOrd := ultrapowerEmb_isOrdinal hαM hWα hlamM hU hαM hαCard.1
    rcases ZFSet.IsOrdinal.mem_trichotomous hαCard.1 hlamOrd with hlt | heq | hgt
    · exact hjαOrd.isTransitive.mem_trans hlt hlamLt
    · exact heq ▸ hlamLt
    · exact (ZFSet.mem_irrefl _ (hαSub hgt)).elim
  have hGoodU : ultMemSet M α lam (projUltFun hαM hlamM hαM).val
      (constUltFun hαM hlamM hαM).val ∈ U := by
    have h1 : ultCollapse hαM hWα hlamM hU
        (Quotient.mk (ultSetoid M hαM hlamM hU) (projUltFun hαM hlamM hαM)) ∈
        ultrapowerEmb M hαM hWα hlamM hU α := by
      rwa [ultCollapse_proj_kappa_eq hαM hWα hαCard.1 hlamM hαSub hU]
    rw [ultrapowerEmb_eq hαM hWα hlamM hU hαM, ultCollapse_mem_iff hαM hWα hlamM hU] at h1
    exact h1
  let ρ : ℕ → UltFun M α lam := fun | 0 => projUltFun hαM hlamM hαM
                                    | 1 => hf
                                    | _ => constUltFun hαM hlamM hrM
  have hPairU : ZFSet.sep (fun z => Realize M (pairMemF 0 1 2) (fun i => apply (ρ i).val z)) P ∈
      U := by
    refine hU.mem_of_superset hαM hlamM hGoodU ?_ ZFSet.sep_subset fun z hzG => ?_
    · have hD := definable_realize_apply (M := M) (pairMemF 0 1 2) 0
        (fun i => (ρ i).val) (fun i => (ρ i).property.1)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]) hPM
    · obtain ⟨hzP, hmem⟩ := ZFSet.mem_sep.mp hzG
      rw [apply_projUltFun hαM hlamM hαM hzP, constUltFun, apply_mkConstFunc hzP] at hmem
      refine ZFSet.mem_sep.mpr ⟨hzP, ?_⟩
      have h2M : apply (ρ 2).val z ∈ M := by
        change apply (mkConstFunc P r) z ∈ M; rw [apply_mkConstFunc hzP]; exact hrM
      rw [realize_pairMemF h2M]
      change ZFSet.pair (apply (projUltFun hαM hlamM hαM).val z)
        (apply (laverEvalFun M α lam r) z) ∈ apply (mkConstFunc P r) z
      rw [apply_projUltFun hαM hlamM hαM hzP,
        apply_laverEvalFun_of_mem hαM hWα hαCard.1 hlamM hrM hrFunc hzP hmem,
        apply_mkConstFunc hzP]
      exact pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hmem)
  have hR := (realize_ultrapowerCarrier_iff_los hαM hWα hlamM hU (pairMemF 0 1 2) ρ).mpr hPairU
  have hjrN : ultrapowerEmb M hαM hWα hlamM hU r ∈ N :=
    ultrapowerEmb_mem_carrier hαM hWα hlamM hU hrM
  have h2N : ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU) (ρ 2)) ∈ N :=
    ⟨_, rfl⟩
  rw [realize_pairMemF (M := N) h2N] at hR
  change ZFSet.pair
    (ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU)
      (projUltFun hαM hlamM hαM)))
    (ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU) hf)) ∈
    ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU)
      (constUltFun hαM hlamM hrM)) at hR
  rw [ultCollapse_proj_kappa_eq hαM hWα hαCard.1 hlamM hαSub hU, hColEq,
    ← ultrapowerEmb_eq hαM hWα hlamM hU hrM] at hR
  have hjrFn : IsFunction (ultrapowerEmb M hαM hWα hlamM hU r) := by
    have hMFn : Realize M (isFunctionF 0) (fun _ => r) :=
      (realize_isFunctionF hrM).mpr (isFunction_of_isFunc hrFunc)
    have hNFn := (ultrapowerEmb_elementary hαM hWα hlamM hU (isFunctionF 0)
      (fun _ => r) (fun _ => hrM)).mp hMFn
    exact (realize_isFunctionF (M := N) hjrN).mp hNFn
  exact apply_eq_of_mem hjrFn hR

/-- Internal (Mostowski-collapse) formulation of `apply (j_U r) α = x` inside `M`:
there exists `π ∈ M` satisfying `IsUltCollapseApprox (P_α(λ)^M) U (funsIn M (P_α(λ)^M) (V_α^M)) π`
with `(laverEvalFun M α lam r, x) ∈ π`. -/
def UltApplyAtKappaEq (M : Set ZFSet.{u}) [TransitiveModel M]
    (α lam U r x : ZFSet.{u}) : Prop :=
  ∃ π ∈ M, IsUltCollapseApprox (pKappaLambdaIn M α lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M α lam) (vStageIn M α)) π ∧
    ZFSet.pair (laverEvalFun M α lam r) x ∈ π

theorem ultApplyAtKappaEq_iff_ultrapowerEmb {α lam U r x : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαCard : IsCardinalIn M α)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam) (hαSub : α ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M α lam U)
    (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α (vStageIn M α) r) :
    UltApplyAtKappaEq M α lam U r x ↔ apply (ultrapowerEmb M hαM hWα hlamM hU r) α = x := by
  have hVM := vStageIn_mem (M := M) hαM
  have hEvalD := laverEvalFun_mem_funsIn hαM hWα hαCard.1 hlamM hrM hrFunc
  constructor
  · rintro ⟨π, _, hπ, hpx⟩
    rw [apply_ultrapowerEmb_kappa_eq_approx hαM hWα hαCard hlamM hlamOrd hαSub hU hrM hrFunc hπ]
    exact apply_eq_of_mem hπ.1 hpx
  · intro heq
    obtain ⟨π, hπM, hπ⟩ := (exists_ultCollapseApprox_and_wf hαM hWα hlamM hU hVM).1
    refine ⟨π, hπM, hπ, ?_⟩
    rw [← heq, apply_ultrapowerEmb_kappa_eq_approx hαM hWα hαCard hlamM hlamOrd hαSub hU
      hrM hrFunc hπ]
    exact pair_apply_mem hπ.1 (by rw [hπ.2.1]; exact hEvalD)

/-- Agreement of `UltApplyAtKappaEq` between `M` and `N_U` when `lam₁ ⊆ lam` and `|P_κ(lam₁)|,
|𝒫^M(P_κ(lam₁))| ≤ lam`. -/
theorem ultApplyAtKappaEq_ultrapower_iff {κ lam U lam₁ U₁ r x : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hlam₁M : lam₁ ∈ M) (hlam₁Ord : ZFSet.IsOrdinal lam₁)
    (hκSub : κ ⊆ lam₁) (hlam₁Sub : lam₁ ⊆ lam)
    (hP₁Inj : HasInjectionIn M (pKappaLambdaIn M κ lam₁) lam)
    (hQ₁Inj : HasInjectionIn M (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁)) lam)
    (hU₁M : IsNormalFineKappaCompleteUltrafilterIn M κ lam₁ U₁)
    (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc κ (vStageIn M κ) r) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    UltApplyAtKappaEq (ultrapowerCarrier M hκM hWκ hlamM hU) κ lam₁ U₁ r x ↔
      UltApplyAtKappaEq M κ lam₁ U₁ r x := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hκN : κ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκCard.1
  have hlam₁N : lam₁ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hlam₁M hlam₁Ord
  have hP₁Eq : pKappaLambdaIn N κ lam₁ = pKappaLambdaIn M κ lam₁ :=
    pKappaLambdaIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hlam₁M hlam₁Ord hlam₁Sub
  have hP₁N : pKappaLambdaIn M κ lam₁ ∈ N := hP₁Eq ▸ pKappaLambdaIn_mem (M := N) hκN hlam₁N
  have hVEq : vStageIn N κ = vStageIn M κ :=
    vStageIn_ultrapower_eq hκM hWκ hκCard.1 hSmallV hlamM hU
  have hVN : vStageIn M κ ∈ N := hVEq ▸ vStageIn_mem (M := N) hκN
  have hD₁Eq : TransitiveModel.funsIn N (pKappaLambdaIn N κ lam₁) (vStageIn N κ) =
      TransitiveModel.funsIn M (pKappaLambdaIn M κ lam₁) (vStageIn M κ) := by
    rw [hP₁Eq, hVEq]
    exact funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hP₁N hVN hP₁Inj
  have hEvalEq : laverEvalFun N κ lam₁ r = laverEvalFun M κ lam₁ r := by
    unfold laverEvalFun; rw [hP₁Eq, hVEq]
  have hU₁N : IsNormalFineKappaCompleteUltrafilterIn N κ lam₁ U₁ :=
    (isNormalFineKappaCompleteUltrafilterIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU
      hlam₁M hlam₁Ord hκSub hlam₁Sub hP₁Inj hQ₁Inj).mpr hU₁M
  have hrN : r ∈ N := by
    have hrD : r ∈ TransitiveModel.funsIn N κ (vStageIn M κ) := by
      rw [funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hκN hVN
        (hasInjectionIn_of_subset hκM fun z hz => hlam₁Sub (hκSub hz))]
      exact (TransitiveModel.mem_funsIn hκM (vStageIn_mem hκM)).mpr ⟨hrM, hrFunc⟩
    exact ((TransitiveModel.mem_funsIn (M := N) hκN hVN).mp hrD).1
  have hκCardN : IsCardinalIn N κ := by
    have hMCard : Realize M (.and (isOrdinal 0) (ball 0 (.not (hasInjectionF 1 0))))
        (fun _ => κ) := by
      rw [realize_and, realize_isOrdinal TransitiveModel.trans hκM,
        realize_ball_of_transitive TransitiveModel.trans hκM]
      refine ⟨hκCard.1, fun α hα => ?_⟩
      rw [realize_not, realize_hasInjectionF TransitiveModel.trans (by simpa using hκM)
        (TransitiveModel.trans hκM hα)]
      exact hκCard.2 α hα
    refine ⟨hκCard.1, fun α hα hInjN => ?_⟩
    exact hκCard.2 α hα (let ⟨f, hfN, hf⟩ := hInjN
      ⟨f, ultrapowerCarrier_subset hκM hWκ hlamM hU hfN, hf⟩)
  constructor
  · rintro ⟨π, hπN, hπ, hpx⟩
    refine ⟨π, ultrapowerCarrier_subset hκM hWκ hlamM hU hπN, ?_, hEvalEq ▸ hpx⟩
    rwa [hD₁Eq, hP₁Eq] at hπ
  · intro hM
    obtain ⟨π, hπN, hπ⟩ := (exists_ultCollapseApprox_and_wf (M := N) hκN hWκ hlam₁N hU₁N
      (vStageIn_mem (M := N) hκN)).1
    have hπM : IsUltCollapseApprox (pKappaLambdaIn M κ lam₁) U₁
        (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam₁) (vStageIn M κ)) π := by
      rwa [hD₁Eq, hP₁Eq] at hπ
    have hAppEq : apply (ultrapowerEmb M hκM hWκ hlam₁M hU₁M r) κ = x :=
      (ultApplyAtKappaEq_iff_ultrapowerEmb hκM hWκ hκCard hlam₁M hlam₁Ord hκSub hU₁M hrM hrFunc).mp
        hM
    have hVal : apply π (laverEvalFun M κ lam₁ r) = x :=
      (apply_ultrapowerEmb_kappa_eq_approx hκM hWκ hκCard hlam₁M hlam₁Ord hκSub hU₁M
        hrM hrFunc hπM).symm.trans hAppEq
    have hEvalD : laverEvalFun N κ lam₁ r ∈
        TransitiveModel.funsIn N (pKappaLambdaIn N κ lam₁) (vStageIn N κ) :=
      laverEvalFun_mem_funsIn (M := N) hκN hWκ hκCardN.1 hlam₁N hrN (hVEq.symm ▸ hrFunc)
    refine ⟨π, hπN, hπ, ?_⟩
    rw [← hVal, ← hEvalEq]
    exact pair_apply_mem hπ.1 (by rw [hπ.2.1]; exact hEvalD)

/-- **Laver's diamond function inside `M`**: `f ∈ M` maps `κ → V_κ^M`, and for every `x ∈ M` and
every ordinal `λ ∈ M` with `κ ⊆ λ` and `|tc {x}|^M ≤ λ`, there exists a normal fine `κ`-complete
ultrafilter `U ∈ M` on `P_κ(λ)^M` such that `apply (j_U f) κ = x`. -/
def IsLaverFunctionIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ f : ZFSet.{u}) : Prop :=
  f ∈ M ∧ ZFSet.IsFunc κ (vStageIn M κ) f ∧
  ∀ x ∈ M, ∀ lam ∈ M, ZFSet.IsOrdinal lam → κ ⊆ lam →
    HasInjectionIn M (tc ({x} : ZFSet.{u})) lam →
    ∃ (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
      (U : ZFSet.{u}) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U),
      apply (ultrapowerEmb M hκM hWκ hlamM hU f) κ = x

/-- Semantic counterexample predicate for Laver's recursion: `(lam, x)` witnesses failure of
`r : α → V_α^M` to be a Laver function at `(α, lam, x)`. -/
def IsLaverCounterexampleIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (α r lam x : ZFSet.{u}) : Prop :=
  HasInjectionIn M (tc ({x} : ZFSet.{u})) lam ∧
  ¬ ∃ U, IsNormalFineKappaCompleteUltrafilterIn M α lam U ∧ UltApplyAtKappaEq M α lam U r x

end TopologyByExample.Forcing
