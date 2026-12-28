/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Closure

/-!
# Agreement between a model and its ultrapower

For sets of size at most `λ` the model and its ultrapower have the same power set, the same
functions and the same injections. They have the same `P_κ(λ₁)` for `λ₁ ⊆ λ` and the same normal
fine ultrafilters on it if `λ` is large enough.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `B ∈ N_U` and `|B|^M ≤ λ`, then `𝒫^{N_U}(B) = 𝒫^M(B)`. -/
theorem powersetIn_ultrapower_eq {κ lam U B : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hBN : B ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hBInj : HasInjectionIn M B lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    TransitiveModel.powersetIn (ultrapowerCarrier M hκM hWκ hlamM hU) B =
      TransitiveModel.powersetIn M B := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hBM : B ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hBN
  ext x
  rw [TransitiveModel.mem_powersetIn (M := N) hBN, TransitiveModel.mem_powersetIn hBM]
  refine ⟨fun ⟨hxN, hxB⟩ => ⟨ultrapowerCarrier_subset hκM hWκ hlamM hU hxN, hxB⟩,
    fun ⟨hxM, hxB⟩ => ⟨subset_mem_ultrapower_of_hasInjectionIn hκM hWκ hκCard hlamM hlamOrd hU
      hxM (fun y hy => TransitiveModel.trans hBN (hxB hy))
      (hasInjectionIn_trans hxM hBM hlamM (hasInjectionIn_of_subset hxM hxB) hBInj), hxB⟩⟩

/-- If `A, B ∈ N_U` and `|A|^M ≤ λ`, then `funsIn N_U A B = funsIn M A B`. -/
theorem funsIn_ultrapower_eq {κ lam U A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hAN : A ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hBN : B ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hAInj : HasInjectionIn M A lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    TransitiveModel.funsIn (ultrapowerCarrier M hκM hWκ hlamM hU) A B =
      TransitiveModel.funsIn M A B := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hAM : A ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hAN
  have hBM : B ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hBN
  ext f
  rw [TransitiveModel.mem_funsIn (M := N) hAN hBN, TransitiveModel.mem_funsIn hAM hBM]
  refine ⟨fun ⟨hfN, hfF⟩ => ⟨ultrapowerCarrier_subset hκM hWκ hlamM hU hfN, hfF⟩,
    fun ⟨hfM, hfF⟩ => ⟨?_, hfF⟩⟩
  have hfSubN : ∀ p ∈ f, p ∈ N := fun p hp => by
    obtain ⟨a, haA, b, hbB, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hp)
    exact TransitiveModel.pair_mem (M := N)
      (TransitiveModel.trans hAN haA) (TransitiveModel.trans hBN hbB)
  have hfInjA : HasInjectionIn M f A := by
    let proj := ZFSet.sep (fun q => ∃ p ∈ f, ∃ a ∈ A, q = ZFSet.pair p a ∧
        ∃ b ∈ B, p = ZFSet.pair a b) (ZFSet.prod f A)
    have hprojM : proj ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=q, 1=f, 2=A, 3=B`
          ∃ p ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair p a ∧ ∃ b ∈ ρ 3, p = ZFSet.pair a b) :=
        PureDelta0.bex 1 (PureDelta0.bex 3
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [f, A, B] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hfM hAM)
    refine ⟨proj, hprojM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ _ p₂ _ a _ h1 h2 => ?_⟩
    · obtain ⟨a, haA, b, hbB, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hp)
      refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, haA⟩,
        ZFSet.pair a b, hp, a, haA, rfl, b, hbB, rfl⟩, fun a' ha' => ?_⟩
      obtain ⟨_, _, _, _, _, hq, b', _, hp'⟩ := ZFSet.mem_sep.mp ha'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
      exact (ZFSet.pair_inj.mp hp').1.symm
    · obtain ⟨_, _, _, _, _, hq1, b₁, _, hp1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq1
      obtain ⟨_, _, _, _, _, hq2, b₂, _, hp2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq2
      have h1f := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
      have h2f := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1
      rw [hp1] at h1f; rw [hp2] at h2f
      have hb : b₁ = b₂ := (isFunction_of_isFunc hfF).2 a b₁ b₂ h1f h2f
      rw [hp1, hp2, hb]
  exact subset_mem_ultrapower_of_hasInjectionIn hκM hWκ hκCard hlamM hlamOrd hU
    hfM hfSubN (hasInjectionIn_trans hfM hAM hlamM hfInjA hAInj)

/-- If `A, B ∈ N_U` and `|A|^M ≤ λ`, then `HasInjectionIn N_U A B ↔ HasInjectionIn M A B`. -/
theorem hasInjectionIn_ultrapower_iff {κ lam U A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hAN : A ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hBN : B ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hAInj : HasInjectionIn M A lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    HasInjectionIn (ultrapowerCarrier M hκM hWκ hlamM hU) A B ↔ HasInjectionIn M A B := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hAM : A ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hAN
  have hBM : B ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hBN
  constructor
  · rintro ⟨f, hfN, hfInj⟩
    exact ⟨f, ultrapowerCarrier_subset hκM hWκ hlamM hU hfN, hfInj⟩
  · rintro ⟨f, hfM, hfInj⟩
    have hfD : f ∈ TransitiveModel.funsIn N A B := by
      rw [funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hAN hBN hAInj]
      exact (TransitiveModel.mem_funsIn hAM hBM).mpr ⟨hfM, hfInj.1⟩
    exact ⟨f, ((TransitiveModel.mem_funsIn (M := N) hAN hBN).mp hfD).1, hfInj⟩

/-- If `λ₁ ∈ M` is an ordinal with `λ₁ ⊆ λ`, then `P_κ(λ₁)^{N_U} = P_κ(λ₁)^M`. -/
theorem pKappaLambdaIn_ultrapower_eq {κ lam U lam₁ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hlam₁M : lam₁ ∈ M) (hlam₁Ord : ZFSet.IsOrdinal lam₁) (hlam₁Sub : lam₁ ⊆ lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    pKappaLambdaIn (ultrapowerCarrier M hκM hWκ hlamM hU) κ lam₁ = pKappaLambdaIn M κ lam₁ := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hκN : κ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκCard.1
  have hlam₁N : lam₁ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hlam₁M hlam₁Ord
  have hlam₁Inj : HasInjectionIn M lam₁ lam := hasInjectionIn_of_subset hlam₁M hlam₁Sub
  have hPowEq := powersetIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hlam₁N hlam₁Inj
  ext x
  rw [mem_pKappaLambdaIn (M := N) hlam₁N, mem_pKappaLambdaIn hlam₁M]
  constructor
  · rintro ⟨hxN, hxSub, γ, hγκ, hxγ⟩
    have hxM := ultrapowerCarrier_subset hκM hWκ hlamM hU hxN
    have hxInj : HasInjectionIn M x lam :=
      hasInjectionIn_trans hxM hlam₁M hlamM (hasInjectionIn_of_subset hxM hxSub) hlam₁Inj
    exact ⟨hxM, hxSub, γ, hγκ,
      (hasInjectionIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU hxN
        (TransitiveModel.trans hκN hγκ) hxInj).mp hxγ⟩
  · rintro ⟨hxM, hxSub, γ, hγκ, hxγ⟩
    have hxPow : x ∈ TransitiveModel.powersetIn N lam₁ := by
      rw [hPowEq]; exact (TransitiveModel.mem_powersetIn hlam₁M).mpr ⟨hxM, hxSub⟩
    have hxN : x ∈ N := ((TransitiveModel.mem_powersetIn (M := N) hlam₁N).mp hxPow).1
    have hxInj : HasInjectionIn M x lam :=
      hasInjectionIn_trans hxM hlam₁M hlamM (hasInjectionIn_of_subset hxM hxSub) hlam₁Inj
    exact ⟨hxN, hxSub, γ, hγκ,
      (hasInjectionIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU hxN
        (TransitiveModel.trans hκN hγκ) hxInj).mpr hxγ⟩

/-- If every `V_α^M` (`α ∈ κ`) has size `< κ`, then `V_κ^{N_U} = V_κ^M`. -/
theorem vStageIn_ultrapower_eq {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ)
    (hlamM : lam ∈ M) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    vStageIn (ultrapowerCarrier M hκM hWκ hlamM hU) κ = vStageIn M κ := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hκN : κ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκOrd
  ext x
  rw [mem_vStageIn_iff (M := N) hκN hκOrd, mem_vStageIn_iff hκM hκOrd]
  refine ⟨fun ⟨hxN, hrk⟩ => ⟨ultrapowerCarrier_subset hκM hWκ hlamM hU hxN, hrk⟩,
    fun ⟨hxM, hrk⟩ => ⟨?_, hrk⟩⟩
  have hxV : x ∈ vStageIn M κ := (mem_vStageIn_iff hκM hκOrd).mpr ⟨hxM, hrk⟩
  have hFix := j_U_eq_self_of_mem_vStageIn hκM hWκ hκOrd hSmallV hlamM hU hxV
  exact hFix ▸ ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hxM

/-- Agreement of normal fine `κ`-complete ultrafilters on `P_κ(λ₁)` between `M` and `N_U` whenever
`κ ⊆ λ₁ ⊆ λ`, `|P_κ(λ₁)^M|^M ≤ λ`, and `|𝒫^M(P_κ(λ₁)^M)|^M ≤ λ`. -/
theorem isNormalFineKappaCompleteUltrafilterIn_ultrapower_iff {κ lam U lam₁ U₁ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hlam₁M : lam₁ ∈ M) (hlam₁Ord : ZFSet.IsOrdinal lam₁)
    (hκSub : κ ⊆ lam₁) (hlam₁Sub : lam₁ ⊆ lam)
    (hP₁Inj : HasInjectionIn M (pKappaLambdaIn M κ lam₁) lam)
    (hQ₁Inj : HasInjectionIn M (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁)) lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    IsNormalFineKappaCompleteUltrafilterIn (ultrapowerCarrier M hκM hWκ hlamM hU) κ lam₁ U₁ ↔
      IsNormalFineKappaCompleteUltrafilterIn M κ lam₁ U₁ := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hκN : κ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκCard.1
  have hlam₁N : lam₁ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hlam₁M hlam₁Ord
  have hP₁Eq : pKappaLambdaIn N κ lam₁ = pKappaLambdaIn M κ lam₁ :=
    pKappaLambdaIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hlam₁M hlam₁Ord hlam₁Sub
  have hP₁N : pKappaLambdaIn M κ lam₁ ∈ N := hP₁Eq ▸ pKappaLambdaIn_mem (M := N) hκN hlam₁N
  have hQ₁Eq : TransitiveModel.powersetIn N (pKappaLambdaIn M κ lam₁) =
      TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁) :=
    powersetIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hP₁N hP₁Inj
  have hQ₁N : TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁) ∈ N :=
    hQ₁Eq ▸ TransitiveModel.powersetIn_mem (M := N) hP₁N
  constructor
  · intro hU₁
    refine
      { mem := ultrapowerCarrier_subset hκM hWκ hlamM hU hU₁.mem
        subset_powerset := fun A hA => hQ₁Eq ▸ hP₁Eq ▸ hU₁.subset_powerset hA
        empty_notMem := hU₁.empty_notMem
        top_mem := hP₁Eq ▸ hU₁.top_mem
        upward := fun A hA B hB hAB => hU₁.upward A hA B (hP₁Eq.symm ▸ hQ₁Eq.symm ▸ hB) hAB
        inter_mem := hU₁.inter_mem
        ultra := fun A hA => by
          have h := hU₁.ultra A (hP₁Eq.symm ▸ hQ₁Eq.symm ▸ hA)
          rwa [hP₁Eq] at h
        fine := fun α hα => hP₁Eq ▸ hU₁.fine α hα
        kappa_complete := fun γ hγκ g hgM hgFunc => by
          have hγN : γ ∈ N := TransitiveModel.trans hκN hγκ
          have hγM : γ ∈ M := TransitiveModel.trans hκM hγκ
          have hγInj : HasInjectionIn M γ lam :=
            hasInjectionIn_of_subset hγM fun z hz =>
              hlam₁Sub (hκSub (hκCard.1.isTransitive _ hγκ hz))
          have hgN : g ∈ N := by
            have hD : g ∈ TransitiveModel.funsIn N γ U₁ := by
              rw [funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hγN hU₁.mem hγInj]
              exact (TransitiveModel.mem_funsIn hγM
                (ultrapowerCarrier_subset hκM hWκ hlamM hU hU₁.mem)).mpr ⟨hgM, hgFunc⟩
            exact ((TransitiveModel.mem_funsIn (M := N) hγN hU₁.mem).mp hD).1
          exact hP₁Eq ▸ hU₁.kappa_complete γ hγκ g hgN hgFunc
        normal := fun A hA g hgM hgFunc hreg => by
          have hAN : A ∈ N := TransitiveModel.trans hU₁.mem hA
          have hAM : A ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hAN
          have hASub : A ⊆ pKappaLambdaIn M κ lam₁ :=
            ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlam₁M)).mp
              (hQ₁Eq ▸ hP₁Eq ▸ hU₁.subset_powerset hA)).2
          have hAInj : HasInjectionIn M A lam :=
            hasInjectionIn_trans hAM (pKappaLambdaIn_mem hκM hlam₁M) hlamM
              (hasInjectionIn_of_subset hAM hASub) hP₁Inj
          have hgN : g ∈ N := by
            have hD : g ∈ TransitiveModel.funsIn N A lam₁ := by
              rw [funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hAN hlam₁N hAInj]
              exact (TransitiveModel.mem_funsIn hAM hlam₁M).mpr ⟨hgM, hgFunc⟩
            exact ((TransitiveModel.mem_funsIn (M := N) hAN hlam₁N).mp hD).1
          exact hU₁.normal A hA g hgN hgFunc hreg }
  · intro hU₁
    have hU₁N : U₁ ∈ N := subset_mem_ultrapower_of_hasInjectionIn hκM hWκ hκCard hlamM hlamOrd hU
      hU₁.mem (fun A hA => TransitiveModel.trans hQ₁N (hU₁.subset_powerset hA))
      (hasInjectionIn_trans hU₁.mem
        (TransitiveModel.powersetIn_mem (pKappaLambdaIn_mem hκM hlam₁M)) hlamM
        (hasInjectionIn_of_subset hU₁.mem hU₁.subset_powerset) hQ₁Inj)
    refine
      { mem := hU₁N
        subset_powerset := fun A hA => hP₁Eq.symm ▸ hQ₁Eq.symm ▸ hU₁.subset_powerset hA
        empty_notMem := hU₁.empty_notMem
        top_mem := hP₁Eq.symm ▸ hU₁.top_mem
        upward := fun A hA B hB hAB => hU₁.upward A hA B (hQ₁Eq ▸ hP₁Eq ▸ hB) hAB
        inter_mem := hU₁.inter_mem
        ultra := fun A hA => by
          have h := hU₁.ultra A (hQ₁Eq ▸ hP₁Eq ▸ hA)
          rwa [← hP₁Eq] at h
        fine := fun α hα => hP₁Eq.symm ▸ hU₁.fine α hα
        kappa_complete := fun γ hγκ g hgN hgFunc =>
          hP₁Eq.symm ▸ hU₁.kappa_complete γ hγκ g
            (ultrapowerCarrier_subset hκM hWκ hlamM hU hgN) hgFunc
        normal := fun A hA g hgN hgFunc hreg =>
          hU₁.normal A hA g (ultrapowerCarrier_subset hκM hWκ hlamM hU hgN) hgFunc hreg }

end TopologyByExample.Forcing
