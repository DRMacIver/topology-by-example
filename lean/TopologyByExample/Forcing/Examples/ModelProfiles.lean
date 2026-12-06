/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Axioms
public import TopologyByExample.Forcing.Examples.CohenCardinals
public import TopologyByExample.Forcing.Examples.MartinAxiom

/-!
# Complete Model Profiles and Extended `MA(ℵ₁)` / Cohen Consequences

This file fills out the 4-model × 12-axiom matrix for the "Set Theory by Example" monograph:

1. **Pure ZFC implications and König's theorem** (`konig_alephOmega`), plus the general ccc
   size-`≤ ℵ₂` nice-name cardinal bound (`ccc_aleph2_poset_cardinal_bounds`) giving
   `𝒫(ω) ↪ ω₂`, `𝒫(ω₁) ↪ ω₂`, and `¬ (ℵ_ω ≤ 2^𝔠)` simultaneously for both Model 2
   (`L[Add(ω, ω₂)]`) and Model 4 (`MA(ℵ₁)`).
2. **Cohen preservation theorems**: for any `κ ∈ M`, `Add(ω, κ)` has precaliber `ℵ₁`, preserves
   any normal binary Souslin tree `T ∈ M`, and adds no dominating reals (preserving `𝔟 = ℵ₁`
   from `CH`).
3. **Tower cofinality and `MA(ℵ₁) → ¬ ♣*`**:
   - `towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2`: pure ZFC theorem showing that any
     tower of ordinal length `≤ ℵ₁` yields an `ω₁`-tower, so `¬ (𝔱 = ℵ₁) ∧ 𝔠 ≤ ℵ₂ → 𝔱 = 𝔠`.
   - `martinAxiomAleph1In_implies_not_clubGuessingStarIn`: `MA(ℵ₁) → ¬ ♣*` via a ccc ladder-avoiding
     poset (giving full ZFC independence of `♣*`).
4. **Bundled profiles for all 4 flagship models**:
   - Model 1 (`L`): 12 / 12 axioms decided (`exists_ctm_model1_L_profile`).
   - Model 2 (`L[Add(ω, ω₂)]`): 11 / 12 axioms decided (`exists_ctm_model2_cohen_aleph2_profile`).
   - Model 3 (`L[Add(ω, ℵ_ω)]`): 11 / 12 axioms decided
     (`exists_ctm_model3_cohen_alephOmega_profile`).
   - Model 4 (Solovay–Tennenbaum `MA(ℵ₁)`): 12 / 12 axioms decided
     (`exists_ctm_model4_ma_aleph1_profile`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Section 1: Pure ZFC Implications, Cardinal Bounds, and König's Theorem -/

section ZFCAndCardinals

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `𝔠 = ℵ₂` implies `¬ CH`. -/
theorem continuumEqAleph2In_implies_not_chIn (h : ContinuumEqAleph2In M) : ¬ CHIn M :=
  fun hCH => chIn_implies_not_continuumEqAleph2In hCH h

/-- `𝔠 = ℵ₂` implies `¬ (ℵ₂ < 𝔠)`. -/
theorem continuumEqAleph2In_implies_not_continuumGtAleph2In (h : ContinuumEqAleph2In M) :
    ¬ ContinuumGtAleph2In M :=
  fun hGt => hGt h.2

/-- `𝔠 = ℵ₂` implies `¬ (ℵ_ω ≤ 𝔠)`. -/
theorem continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn (h : ContinuumEqAleph2In M) :
    ¬ ContinuumGeAlephOmegaIn M :=
  fun hGe => continuumEqAleph2In_implies_not_continuumGtAleph2In h
    (continuumGeAlephOmegaIn_implies_continuumGtAleph2In hGe)

/-- `ℵ₂ < 𝔠` implies `¬ CH`. -/
theorem continuumGtAleph2In_implies_not_chIn (h : ContinuumGtAleph2In M) : ¬ CHIn M :=
  fun hCH => chIn_implies_not_continuumGtAleph2In hCH h

/-- `ℵ₂ < 𝔠` implies `¬ (𝔠 = ℵ₂)`. -/
theorem continuumGtAleph2In_implies_not_continuumEqAleph2In (h : ContinuumGtAleph2In M) :
    ¬ ContinuumEqAleph2In M :=
  fun hEq => h hEq.2

/-- `ℵ_ω ≤ 𝔠` implies `¬ CH`. -/
theorem continuumGeAlephOmegaIn_implies_not_chIn (h : ContinuumGeAlephOmegaIn M) : ¬ CHIn M :=
  fun hCH => chIn_implies_not_continuumGeAlephOmegaIn hCH h

/-- `ℵ_ω ≤ 𝔠` implies `¬ (𝔠 = ℵ₂)`. -/
theorem continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In (h : ContinuumGeAlephOmegaIn M) :
    ¬ ContinuumEqAleph2In M :=
  continuumGtAleph2In_implies_not_continuumEqAleph2In
    (continuumGeAlephOmegaIn_implies_continuumGtAleph2In h)

/-- `2^{ℵ₁} = 𝔠` implies `¬ CH`. -/
theorem powerAleph1EqContinuumIn_implies_not_chIn (h : PowerAleph1EqContinuumIn M) : ¬ CHIn M :=
  fun hCH => chIn_implies_not_powerAleph1EqContinuumIn hCH h

/-- `¬ CH ∧ 𝔱 = ℵ₁` implies `¬ (𝔱 = 𝔠)`. -/
theorem not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn
    (hNotCH : ¬ CHIn M) (hT : TowerNumberEqAleph1In M) : ¬ TowerNumberEqContinuumIn M :=
  fun hTC => hNotCH (hTC (aleph1In M) aleph1In_mem isOrdinal_aleph1In hT)

/-- If `a` does not inject into `b` in `M`, then `cardSuccIn M b` injects into `a` in `M`. -/
theorem hasInjectionIn_cardSuccIn_of_not_hasInjectionIn {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hno : ¬ HasInjectionIn M a b) :
    HasInjectionIn M (cardSuccIn M b) a := by
  obtain ⟨γ, hγM, hγOrd, hBij⟩ := exists_hasBijectionIn_ordinal (M := M) ha
  have hγNot : ¬ HasInjectionIn M γ b := fun hinj =>
    hno (hasInjectionIn_trans ha hγM hb
      (let ⟨f, hfM, hfI, _⟩ := hasBijectionIn_symm hγM ha hBij; ⟨f, hfM, hfI⟩) hinj)
  have hSub : cardSuccIn M b ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγOrd (isOrdinal_cardSuccIn hb) with hlt | heq | hgt
    · exact (hγNot (hasInjectionIn_of_mem_cardSuccIn hb hlt)).elim
    · rw [heq]
    · exact hγOrd.isTransitive _ hgt
  obtain ⟨g, hgM, hgI, _⟩ := hBij
  exact hasInjectionIn_trans (cardSuccIn_mem hb) hγM ha
    (hasInjectionIn_of_subset (cardSuccIn_mem hb) hSub) ⟨g, hgM, hgI⟩

/-- CCC forcing preserves `cardSuccIn M κ` for every cardinal `κ ∈ M`. -/
theorem ccc_cardSuccIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ) :
    cardSuccIn (M.extend poset hG).carrier κ = cardSuccIn M.carrier κ := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hκMG : κ ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem hκM
  have hSuccCard := ccc_preserves_cardinals M poset hccc hG (cardSuccIn_mem hκM)
    (isCardinalIn_cardSuccIn hκM)
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := (M.extend poset hG).carrier) hκMG)
      (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
    exact not_hasInjectionIn_cardSuccIn (M := (M.extend poset hG).carrier) hκMG
      ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩
  · exact heq
  · exfalso
    have hinj := hasInjectionIn_of_mem_cardSuccIn (M := (M.extend poset hG).carrier) hκMG hgt
    exact hSuccCard.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) hinj

/-- Under `GCHIn M`, any ccc poset of size `≤ ℵ₂` has `|antichainsIn M poset| ≤ ℵ₂`. -/
theorem hasInjectionIn_antichains_of_ccc_aleph2_gch (poset : ForcingPoset M)
    (hccc : HasCCC M poset) (hPInj : HasInjectionIn M poset.P (aleph2In M))
    (hGCH : GCHIn M) :
    HasInjectionIn M (antichainsIn M poset) (aleph2In M) :=
  hasInjectionIn_trans (antichainsIn_mem poset) (cntSubsetsIn_mem poset.P_mem) aleph2In_mem
    (hasInjectionIn_of_subset (antichainsIn_mem poset) fun A hA =>
      let ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hA
      (mem_cntSubsetsIn poset.P_mem).mpr ⟨hAM, hAnti.1, hccc A hAM hAnti⟩)
    (hasInjectionIn_cntSubsets_aleph2_of_gch hGCH poset.P_mem poset.one_mem_P hPInj)

/-- Under `GCHIn M`, `funsIn M ℵ₂ ℵ₂ ↪ ℵ₃`. -/
theorem hasInjectionIn_funsIn_aleph2_aleph2_aleph3_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph2In M) (aleph2In M)) (aleph3In M) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h22M := TransitiveModel.prod_mem h2M h2M
  have hF22Sub : TransitiveModel.funsIn M (aleph2In M) (aleph2In M) ⊆
      TransitiveModel.powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M)) := fun f hf =>
    let ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn h2M h2M).mp hf
    (TransitiveModel.mem_powersetIn h22M).mpr ⟨hfM, hfF.1⟩
  have hF22ToP2 : HasInjectionIn M
      (TransitiveModel.funsIn M (aleph2In M) (aleph2In M))
      (TransitiveModel.powersetIn M (aleph2In M)) :=
    hasInjectionIn_trans (TransitiveModel.funsIn_mem h2M h2M)
      (TransitiveModel.powersetIn_mem h22M) (TransitiveModel.powersetIn_mem h2M)
      (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem h2M h2M) hF22Sub)
      (hasInjectionIn_powersetIn_of_hasInjectionIn h22M h2M
        (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))
  have hP2To3 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph2In M)) (aleph3In M) :=
    hGCH (aleph2In M) h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem h2M h2M)
    (TransitiveModel.powersetIn_mem h2M) aleph3In_mem hF22ToP2 hP2To3

/-- **General CCC Size-`≤ ℵ₂` Cardinal Bounds**: forcing over `M ⊨ GCH` with any ccc poset of
size `≤ ℵ₂` produces a generic extension `MG` satisfying `𝒫^{MG}(ω) ↪ ω₂^{MG}`,
`𝒫^{MG}(ω₁^{MG}) ↪ ω₂^{MG}`, and `¬ (ℵ_ω ≤ 2^𝔠)` (since `2^𝔠 ≤ ℵ₃ < ℵ_ω`). -/
theorem ccc_aleph2_poset_cardinal_bounds (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset)
    (hPInj : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) ∧
    HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    ¬ PowerContinuumGeAlephOmegaIn MG := by
  let MG := (M.extend poset hG).carrier
  -- First build the three ground-model injections in `M.carrier` (one `TransitiveModel` instance).
  obtain ⟨fW, hfWM, hfWInj, f1, hf1M, hf1Inj, f2, hf2M, hf2Inj, hFWM, hF1M, hF2M⟩ :
      ∃ (fW : ZFSet.{u}), fW ∈ M.carrier ∧
        IsInjection (TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset))
          (aleph2In M.carrier) fW ∧
      ∃ (f1 : ZFSet.{u}), f1 ∈ M.carrier ∧
        IsInjection (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
          (antichainsIn M.carrier poset)) (aleph2In M.carrier) f1 ∧
      ∃ (f2 : ZFSet.{u}), f2 ∈ M.carrier ∧
        IsInjection (TransitiveModel.funsIn M.carrier (aleph2In M.carrier)
          (antichainsIn M.carrier poset)) (aleph3In M.carrier) f2 ∧
      TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset) ∈ M.carrier ∧
      TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (antichainsIn M.carrier poset) ∈ M.carrier ∧
      TransitiveModel.funsIn M.carrier (aleph2In M.carrier)
        (antichainsIn M.carrier poset) ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hAntTo2 := hasInjectionIn_antichains_of_ccc_aleph2_gch poset hccc hPInj hGCH
    have hFWM := TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset)
    have hF1M := TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem poset)
    have hF2M := TransitiveModel.funsIn_mem aleph2In_mem (antichainsIn_mem poset)
    obtain ⟨fW, hfWM, hfWInj⟩ := hasInjectionIn_trans hFWM
      (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph2In_mem) aleph2In_mem
      (hasInjectionIn_funsIn_of_codomain TransitiveModel.omega_mem (antichainsIn_mem poset)
        aleph2In_mem hAntTo2)
      (hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH)
    obtain ⟨f1, hf1M, hf1Inj⟩ := hasInjectionIn_trans hF1M
      (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
      (hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem poset)
        aleph2In_mem hAntTo2)
      (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)
    obtain ⟨f2, hf2M, hf2Inj⟩ := hasInjectionIn_trans hF2M
      (TransitiveModel.funsIn_mem aleph2In_mem aleph2In_mem) aleph3In_mem
      (hasInjectionIn_funsIn_of_codomain aleph2In_mem (antichainsIn_mem poset)
        aleph2In_mem hAntTo2)
      (hasInjectionIn_funsIn_aleph2_aleph2_aleph3_of_gch hGCH)
    exact ⟨fW, hfWM, hfWInj, f1, hf1M, hf1Inj, f2, hf2M, hf2Inj, hFWM, hF1M, hF2M⟩
  -- Now switch to `MG` (single `TransitiveModel` instance in scope).
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M poset hccc hG
  have h3Eq : aleph3In MG = aleph3In M.carrier := ccc_alephNatIn_eq M poset hccc hG 3
  have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG
    (TransitiveModel.omega_mem (M := M.carrier))
  have h2 := ccc_powersetIn_injects_funsIn_antichains M poset hG (aleph1In_mem (M := M.carrier))
  have h3 := ccc_powersetIn_injects_funsIn_antichains M poset hG (aleph2In_mem (M := M.carrier))
  have : TransitiveModel MG := (M.extend poset hG).model
  have hPowWMG := TransitiveModel.powersetIn_mem (M := MG) TransitiveModel.omega_mem
  have hPow1MG := TransitiveModel.powersetIn_mem (M := MG) aleph1In_mem
  have hPow2MG := TransitiveModel.powersetIn_mem (M := MG) aleph2In_mem
  have hPowWTo2 : HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) :=
    hasInjectionIn_trans hPowWMG (subset_genericExtension poset hG.one_mem hFWM) aleph2In_mem h1
      ⟨fW, subset_genericExtension poset hG.one_mem hfWM, by rw [h2Eq]; exact hfWInj⟩
  have hPow1To2 :
      HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) := by
    have hPow1M' : TransitiveModel.powersetIn MG (aleph1In M.carrier) ∈ MG := by
      rw [← h1Eq]; exact hPow1MG
    rw [h1Eq]
    exact hasInjectionIn_trans hPow1M' (subset_genericExtension poset hG.one_mem hF1M)
      aleph2In_mem h2
      ⟨f1, subset_genericExtension poset hG.one_mem hf1M, by rw [h2Eq]; exact hf1Inj⟩
  have hPow2To3 :
      HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph2In MG)) (aleph3In MG) := by
    have hPow2M' : TransitiveModel.powersetIn MG (aleph2In M.carrier) ∈ MG := by
      rw [← h2Eq]; exact hPow2MG
    rw [h2Eq]
    exact hasInjectionIn_trans hPow2M' (subset_genericExtension poset hG.one_mem hF2M)
      aleph3In_mem h3
      ⟨f2, subset_genericExtension poset hG.one_mem hf2M, by rw [h3Eq]; exact hf2Inj⟩
  have hNotPowGe : ¬ PowerContinuumGeAlephOmegaIn MG := by
    intro hGe
    have hPPTo3 : HasInjectionIn MG
        (TransitiveModel.powersetIn MG (TransitiveModel.powersetIn MG ZFSet.omega))
        (aleph3In MG) :=
      hasInjectionIn_trans (TransitiveModel.powersetIn_mem hPowWMG) hPow2MG aleph3In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hPowWMG aleph2In_mem hPowWTo2) hPow2To3
    have h4To3 : HasInjectionIn MG (alephNatIn MG 4) (aleph3In MG) :=
      hasInjectionIn_trans (alephNatIn_mem 4) alephOmegaIn_mem aleph3In_mem
        (hasInjectionIn_of_subset (alephNatIn_mem 4) (alephNatIn_subset_alephOmegaIn 4))
        (hasInjectionIn_trans alephOmegaIn_mem (TransitiveModel.powersetIn_mem hPowWMG)
          aleph3In_mem hGe hPPTo3)
    exact not_hasInjectionIn_cardSuccIn aleph3In_mem h4To3
  exact ⟨hPowWTo2, hPow1To2, hNotPowGe⟩

/-- Currying injection `funsIn M a (funsIn M b c) ↪ funsIn M (a × b) c` in `M`. -/
theorem hasInjectionIn_funsIn_curry {a b c : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) :
    HasInjectionIn M (TransitiveModel.funsIn M a (TransitiveModel.funsIn M b c))
      (TransitiveModel.funsIn M (ZFSet.prod a b) c) := by
  have hFbc := TransitiveModel.funsIn_mem hb hc
  have hF1 := TransitiveModel.funsIn_mem ha hFbc
  have hab := TransitiveModel.prod_mem ha hb
  have hF2 := TransitiveModel.funsIn_mem hab hc
  let Φ := ZFSet.sep (fun pr => ∃ f g, pr = ZFSet.pair f g ∧
      f ∈ TransitiveModel.funsIn M a (TransitiveModel.funsIn M b c) ∧
      g ∈ TransitiveModel.funsIn M (ZFSet.prod a b) c ∧
      ∀ x ∈ a, ∀ h ∈ TransitiveModel.funsIn M b c, ZFSet.pair x h ∈ f →
        ∀ y ∈ b, ∀ z ∈ c, ZFSet.pair y z ∈ h → ZFSet.pair (ZFSet.pair x y) z ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M a (TransitiveModel.funsIn M b c))
      (TransitiveModel.funsIn M (ZFSet.prod a b) c))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=F1, 2=F2, 3=a, 4=Fbc, 5=b, 6=c`
        ∃ f g, ρ 0 = ZFSet.pair f g ∧ f ∈ ρ 1 ∧ g ∈ ρ 2 ∧
          ∀ x ∈ ρ 3, ∀ h ∈ ρ 4, ZFSet.pair x h ∈ f →
            ∀ y ∈ ρ 5, ∀ z ∈ ρ 6, ZFSet.pair y z ∈ h →
              ∃ p ∈ g, ∃ q ∈ p, ∃ u ∈ q, p = ZFSet.pair u z ∧ u = ZFSet.pair x y) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.ball 9 (PureDelta0.ball 11 ((PureDelta0.pair_mem 1 0 2).imp
            (PureDelta0.bex 4 (PureDelta0.bex 0 (PureDelta0.bex 0
              ((PureDelta0.isPair 0 3 2).and (PureDelta0.isPair 6 4 0)))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M a (TransitiveModel.funsIn M b c),
       TransitiveModel.funsIn M (ZFSet.prod a b) c, a, TransitiveModel.funsIn M b c, b, c]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun f => exists_congr fun g => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ =>
        forall_congr' fun x => imp_congr_right fun _ =>
        forall_congr' fun h => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun y => imp_congr_right fun _ =>
        forall_congr' fun z => imp_congr_right fun _ => imp_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨p, hpg, _, _, u, _, rfl, rfl⟩; exact hpg
      · intro hmem
        exact ⟨ZFSet.pair (ZFSet.pair x y) z, hmem, {ZFSet.pair x y},
          ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair x y, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩)
      (TransitiveModel.prod_mem hF1 hF2)
  refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩,
    fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn ha hFbc).mp hf
    let g := ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, ∃ z ∈ c,
        p = ZFSet.pair (ZFSet.pair x y) z ∧
        ∃ h ∈ TransitiveModel.funsIn M b c, ZFSet.pair x h ∈ f ∧ ZFSet.pair y z ∈ h)
      (ZFSet.prod (ZFSet.prod a b) c)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=p, 1=a, 2=b, 3=c, 4=Fbc, 5=f`
          ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ z ∈ ρ 3,
            (∃ q ∈ ρ 0, ∃ u ∈ q, ρ 0 = ZFSet.pair u z ∧ u = ZFSet.pair x y) ∧
            ∃ h ∈ ρ 4, ZFSet.pair x h ∈ ρ 5 ∧ ZFSet.pair y z ∈ h) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.bex 3 (PureDelta0.bex 0
            ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
           (PureDelta0.bex 7 ((PureDelta0.pair_mem 3 0 9).and (PureDelta0.pair_mem 2 1 0))))))
      have hD1 := hRaw.toDefinable1 (M := M) [a, b, c, TransitiveModel.funsIn M b c, f]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun x => and_congr_right fun _ =>
          exists_congr fun y => and_congr_right fun _ =>
          exists_congr fun z => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ Iff.rfl
        · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
        · intro hp
          exact ⟨{ZFSet.pair x y}, hp ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair x y,
            ZFSet.mem_singleton.mpr rfl, hp, rfl⟩) (TransitiveModel.prod_mem hab hc)
    have hgFunc : ZFSet.IsFunc (ZFSet.prod a b) c g := by
      refine ⟨ZFSet.sep_subset, fun u hu => ?_⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain ⟨h, hxh, _⟩ := hfFunc.2 x hx
      have hhFbc := (ZFSet.pair_mem_prod.mp (hfFunc.1 hxh)).2
      have hhFunc := ((TransitiveModel.mem_funsIn hb hc).mp hhFbc).2
      obtain ⟨z, hyz, hzU⟩ := hhFunc.2 y hy
      have hzc := (ZFSet.pair_mem_prod.mp (hhFunc.1 hyz)).2
      refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hzc⟩,
        x, hx, y, hy, z, hzc, rfl, h, hhFbc, hxh, hyz⟩, fun z' hz' => ?_⟩
      obtain ⟨_, x', _, y', _, z'', _, hp, h', _, hx'h', hy'z''⟩ := ZFSet.mem_sep.mp hz'
      obtain ⟨hxy, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
      have hhEq := (isFunction_of_isFunc hfFunc).2 x h' h hx'h' hxh
      exact hzU z' (hhEq ▸ hy'z'')
    have hgIn : g ∈ TransitiveModel.funsIn M (ZFSet.prod a b) c :=
      (TransitiveModel.mem_funsIn hab hc).mpr ⟨hgM, hgFunc⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgIn⟩, f, g, rfl, hf, hgIn,
      fun x hx h hh hxh y hy z hz hyz => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, hz⟩, x, hx, y, hy, z, hz, rfl, h, hh, hxh, hyz⟩⟩,
      fun g' hg' => ?_⟩
    obtain ⟨_, _, _, hp, _, hg'In, hSpec⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hg'Func := ((TransitiveModel.mem_funsIn hab hc).mp hg'In).2
    ext p; constructor
    · intro hp'
      obtain ⟨u, hu, z', hz', rfl⟩ := ZFSet.mem_prod.mp (hg'Func.1 hp')
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain ⟨h, hxh, _⟩ := hfFunc.2 x hx
      have hhFbc := (ZFSet.pair_mem_prod.mp (hfFunc.1 hxh)).2
      have hhFunc := ((TransitiveModel.mem_funsIn hb hc).mp hhFbc).2
      obtain ⟨z, hyz, _⟩ := hhFunc.2 y hy
      have hzc := (ZFSet.pair_mem_prod.mp (hhFunc.1 hyz)).2
      have hInG' := hSpec x hx h hhFbc hxh y hy z hzc hyz
      have hzEq := (isFunction_of_isFunc hg'Func).2 (ZFSet.pair x y) z' z hp' hInG'
      exact hzEq ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hzc⟩,
        x, hx, y, hy, z, hzc, rfl, h, hhFbc, hxh, hyz⟩
    · intro hp'
      obtain ⟨_, x, hx, y, hy, z, hz, rfl, h, hh, hxh, hyz⟩ := ZFSet.mem_sep.mp hp'
      exact hSpec x hx h hh hxh y hy z hz hyz
  · obtain ⟨_, _, _, hp1, _, _, h1'⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, h2'⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hf1F := ((TransitiveModel.mem_funsIn ha hFbc).mp hf₁).2
    have hf2F := ((TransitiveModel.mem_funsIn ha hFbc).mp hf₂).2
    have hgF := ((TransitiveModel.mem_funsIn hab hc).mp
      (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h1).1).2).2
    have hEqAt : ∀ x ∈ a, ∀ h₁ h₂, ZFSet.pair x h₁ ∈ f₁ → ZFSet.pair x h₂ ∈ f₂ → h₁ = h₂ := by
      intro x hx h₁ h₂ hx1 hx2
      have hh1 := (ZFSet.pair_mem_prod.mp (hf1F.1 hx1)).2
      have hh2 := (ZFSet.pair_mem_prod.mp (hf2F.1 hx2)).2
      have hh1F := ((TransitiveModel.mem_funsIn hb hc).mp hh1).2
      have hh2F := ((TransitiveModel.mem_funsIn hb hc).mp hh2).2
      ext q; constructor
      · intro hq
        obtain ⟨y, hy, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hh1F.1 hq)
        obtain ⟨z', hyz', _⟩ := hh2F.2 y hy
        have hz'c := (ZFSet.pair_mem_prod.mp (hh2F.1 hyz')).2
        have hzEq := (isFunction_of_isFunc hgF).2 (ZFSet.pair x y) z z'
          (h1' x hx h₁ hh1 hx1 y hy z hz hq) (h2' x hx h₂ hh2 hx2 y hy z' hz'c hyz')
        exact hzEq ▸ hyz'
      · intro hq
        obtain ⟨y, hy, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hh2F.1 hq)
        obtain ⟨z', hyz', _⟩ := hh1F.2 y hy
        have hz'c := (ZFSet.pair_mem_prod.mp (hh1F.1 hyz')).2
        have hzEq := (isFunction_of_isFunc hgF).2 (ZFSet.pair x y) z z'
          (h2' x hx h₂ hh2 hx2 y hy z hz hq) (h1' x hx h₁ hh1 hx1 y hy z' hz'c hyz')
        exact hzEq ▸ hyz'
    ext p; constructor
    · intro hp
      obtain ⟨x, hx, h₁, _, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hp)
      obtain ⟨h₂, hx2, _⟩ := hf2F.2 x hx
      exact (hEqAt x hx h₁ h₂ hp hx2) ▸ hx2
    · intro hp
      obtain ⟨x, hx, h₂, _, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hp)
      obtain ⟨h₁, hx1, _⟩ := hf1F.2 x hx
      exact (hEqAt x hx h₁ h₂ hx1 hp).symm ▸ hx1

/-- König diagonalization step: given an injection `e : funsIn M ω ℵ_ω ↪ ℵ_ω`, for every `n ∈ ω`
there exists `y ∈ ℵ_{n+1}` avoided by all `f` with `e(f) ∈ ℵ_n`. -/
private theorem konig_exists_avoid {e : ZFSet.{u}} (heM : e ∈ M)
    (heInj : IsInjection (TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M))
      (alephOmegaIn M) e) :
    ∀ n ∈ ZFSet.omega, ∃ y ∈ apply (alephSeqIn M) (insert n n),
      ∀ f ∈ TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M),
        ZFSet.pair n y ∈ f → ∀ α ∈ apply (alephSeqIn M) n, ZFSet.pair f α ∉ e := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hAωM : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hFunsAωM := TransitiveModel.funsIn_mem hW hAωM
  intro n hnW
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
  have hS : insert (zfNat.{u} k) (zfNat k) = zfNat (k + 1) := rfl
  rw [hS, apply_alephSeqIn_zfNat k, apply_alephSeqIn_zfNat (k + 1)]
  by_contra hAll; push Not at hAll
  let R := ZFSet.sep (fun pr => ∃ y ∈ alephNatIn M (k + 1), ∃ α ∈ alephNatIn M k,
      pr = ZFSet.pair α y ∧ ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M),
        ZFSet.pair (zfNat k) y ∈ f ∧ ZFSet.pair f α ∈ e)
    (ZFSet.prod (alephNatIn M k) (alephNatIn M (k + 1)))
  have hRM : R ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ y ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair α y ∧
          ∃ f ∈ ρ 3, ZFSet.pair (ρ 4) y ∈ f ∧ ZFSet.pair f α ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 0 1 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 7 2 0).and (PureDelta0.pair_mem 0 1 8)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [alephNatIn M (k + 1), alephNatIn M k,
       TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M), zfNat k, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact alephNatIn_mem (k + 1)
        · exact alephNatIn_mem k
        · exact hFunsAωM
        · exact TransitiveModel.trans hW (zfNat_mem_omega k)
        · exact heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (alephNatIn_mem k) (alephNatIn_mem (k + 1)))
  let g := ZFSet.sep (fun pr => ∃ α ∈ alephNatIn M k, ∃ y ∈ alephNatIn M (k + 1),
      pr = ZFSet.pair α y ∧
      (ZFSet.pair α y ∈ R ∨ (y = ∅ ∧ ∀ y' ∈ alephNatIn M (k + 1), ZFSet.pair α y' ∉ R)))
    (ZFSet.prod (alephNatIn M k) (alephNatIn M (k + 1)))
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair α y ∧
          (ZFSet.pair α y ∈ ρ 3 ∨ (y = ∅ ∧ ∀ y' ∈ ρ 2, ZFSet.pair α y' ∉ ρ 3))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 1 0 5).or
         ((PureDelta0.isEmpty 0).and (PureDelta0.ball 4 (PureDelta0.pair_mem 2 0 6).not)))))
    have hD1 := hRaw.toDefinable1 (M := M) [alephNatIn M k, alephNatIn M (k + 1), R]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact alephNatIn_mem k
        · exact alephNatIn_mem (k + 1)
        · exact hRM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (alephNatIn_mem k) (alephNatIn_mem (k + 1)))
  have hRFun : ∀ α y₁ y₂, ZFSet.pair α y₁ ∈ R → ZFSet.pair α y₂ ∈ R → y₁ = y₂ := by
    intro α y₁ y₂ h1 h2
    obtain ⟨_, _, _, _, _, hp1, f₁, hf₁, hn1, he1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hp2, f₂, hf₂, hn2, he2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hfEq := heInj.2 f₁ hf₁ f₂ hf₂ α (alephNatIn_subset_alephOmegaIn k
      (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h1).1).1) he1 he2
    exact (isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hAωM).mp hf₁).2).2
      (zfNat k) y₁ y₂ hn1 (hfEq ▸ hn2)
  have hSurj : HasSurjectionIn M (alephNatIn M k) (alephNatIn M (k + 1)) := by
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun y hy => ?_⟩
    · by_cases hex : ∃ y ∈ alephNatIn M (k + 1), ZFSet.pair α y ∈ R
      · obtain ⟨y, hy, hαy⟩ := hex
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hy⟩, α, hα, y, hy, rfl,
          Or.inl hαy⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, h1 | ⟨_, hno⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hRFun α y' y h1 hαy
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno y hy hαy).elim
      · push Not at hex
        have h0k1 : (∅ : ZFSet.{u}) ∈ alephNatIn M (k + 1) :=
          omega_subset_alephNatIn (k + 1) ZFSet.omega_zero
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, h0k1⟩, α, hα, ∅, h0k1, rfl,
          Or.inr ⟨rfl, hex⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, h1 | ⟨rfl, _⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hex y' ‹_› h1).elim
        · exact (ZFSet.pair_inj.mp hp).2
    · obtain ⟨f, hf, hny, α, hα, hfα⟩ := hAll y hy
      have hαy : ZFSet.pair α y ∈ R := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hy⟩,
        y, hy, α, hα, rfl, f, hf, hny, hfα⟩
      exact ⟨α, hα, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hy⟩, α, hα, y, hy, rfl,
        Or.inl hαy⟩⟩
  exact not_hasInjectionIn_cardSuccIn (alephNatIn_mem k)
    (hasInjectionIn_of_hasSurjectionIn (alephNatIn_mem (k + 1)) (alephNatIn_mem k) hSurj)

/-- **König's Theorem for `ℵ_ω`**: in any `[TransitiveModel M]`, `ℵ_ω^M` cannot be the cardinality
of `𝒫^M(ω)` — if `ℵ_ω ≤ 𝔠`, then `𝒫^M(ω)` does not inject into `ℵ_ω^M` (hence `ℵ_{ω+1} ≤ 𝔠`). -/
theorem konig_not_hasInjectionIn_powersetIn_omega_alephOmegaIn
    (hGe : ContinuumGeAlephOmegaIn M) :
    ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (alephOmegaIn M) := by
  intro hLe
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hAωM : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hFunsAωM := TransitiveModel.funsIn_mem hW hAωM
  have hSeqM : alephSeqIn M ∈ M := alephSeqIn_mem
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_trans hFunsAωM (TransitiveModel.funsIn_mem hW hPW) hAωM
    (hasInjectionIn_funsIn_of_codomain hW hAωM hPW hGe)
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hPW)
      (TransitiveModel.powersetIn_mem hWW) hAωM (hasInjectionIn_funsIn_powersetIn hW hW)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hWW) hPW hAωM
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega) hLe))
  have hExAvoid := konig_exists_avoid heM heInj
  -- Build the diagonal function `d : ω → ℵ_ω` picking the least avoiding ordinal at each `n ∈ ω`.
  let d := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ y ∈ alephOmegaIn M, pr = ZFSet.pair n y ∧
      (∃ m ∈ ZFSet.omega, m = insert n n ∧ ∃ B ∈ ran (alephSeqIn M), ZFSet.pair m B ∈ alephSeqIn M ∧
        y ∈ B ∧
        (∀ f ∈ TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M), ZFSet.pair n y ∈ f →
          ∀ A ∈ ran (alephSeqIn M), ZFSet.pair n A ∈ alephSeqIn M → ∀ α ∈ A, ZFSet.pair f α ∉ e) ∧
        ∀ y' ∈ y, ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M), ZFSet.pair n y' ∈ f ∧
          ∃ A ∈ ran (alephSeqIn M), ZFSet.pair n A ∈ alephSeqIn M ∧ ∃ α ∈ A, ZFSet.pair f α ∈ e))
    (ZFSet.prod ZFSet.omega (alephOmegaIn M))
  have hdM : d ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ω, 2=ℵ_ω, 3=alephSeq, 4=Funs, 5=e`
        ∃ n ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair n y ∧
          ∃ m ∈ ρ 1, m = insert n n ∧ ∃ B ∈ ran (ρ 3), ZFSet.pair m B ∈ ρ 3 ∧ y ∈ B ∧
            (∀ f ∈ ρ 4, ZFSet.pair n y ∈ f →
              ∀ A ∈ ran (ρ 3), ZFSet.pair n A ∈ ρ 3 → ∀ α ∈ A, ZFSet.pair f α ∉ ρ 5) ∧
            ∀ y' ∈ y, ∃ f ∈ ρ 4, ZFSet.pair n y' ∈ f ∧
              ∃ A ∈ ran (ρ 3), ZFSet.pair n A ∈ ρ 3 ∧ ∃ α ∈ A, ZFSet.pair f α ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 ((PureDelta0.isSucc 2 0).and (PureDelta0.bex_ran 6
          ((PureDelta0.pair_mem 1 0 7).and ((PureDelta0.mem 2 0).and
            ((PureDelta0.ball 8 ((PureDelta0.pair_mem 4 3 0).imp
              (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 5 0 9).imp
                (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 12).not))))).and
             (PureDelta0.ball 2 (PureDelta0.bex 9 ((PureDelta0.pair_mem 5 1 0).and
              (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 6 0 10).and
                (PureDelta0.bex 0 (PureDelta0.pair_mem 2 0 13)))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega, alephOmegaIn M, alephSeqIn M,
       TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M), e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hAωM)
  have hdFunc : ZFSet.IsFunc ZFSet.omega (alephOmegaIn M) d := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    obtain ⟨y₀, hy₀B, hy₀Av⟩ := hExAvoid n hnW
    let S : Set Ordinal.{u} := { r | ∃ y ∈ apply (alephSeqIn M) (insert n n), r = y.rank ∧
      ∀ f ∈ TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M), ZFSet.pair n y ∈ f →
        ∀ α ∈ apply (alephSeqIn M) n, ZFSet.pair f α ∉ e }
    obtain ⟨y, hyB, hyr, hyAv⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨y₀.rank, y₀, hy₀B, rfl, hy₀Av⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    have hAn : apply (alephSeqIn M) (zfNat k) = alephNatIn M k := apply_alephSeqIn_zfNat k
    have hBn : apply (alephSeqIn M) (insert (zfNat k) (zfNat k)) = alephNatIn M (k + 1) :=
      apply_alephSeqIn_zfNat (k + 1)
    have hyAω : y ∈ alephOmegaIn M := alephNatIn_subset_alephOmegaIn (k + 1) (hBn ▸ hyB)
    have hPairA := pair_apply_mem isFunction_alephSeqIn
      (dom_alephSeqIn (M := M) ▸ zfNat_mem_omega k)
    have hPairB := pair_apply_mem isFunction_alephSeqIn
      (dom_alephSeqIn (M := M) ▸ zfNat_mem_omega (k + 1))
    have hMin : ∀ y' ∈ y, ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M),
        ZFSet.pair (zfNat k) y' ∈ f ∧ ∃ α ∈ apply (alephSeqIn M) (zfNat k), ZFSet.pair f α ∈ e := by
      intro y' hy'
      have hy'B : y' ∈ apply (alephSeqIn M) (insert (zfNat k) (zfNat k)) :=
        hBn.symm ▸ (isOrdinal_alephNatIn (k + 1)).isTransitive _ (hBn ▸ hyB) hy'
      by_contra hNo; push Not at hNo
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨y', hy'B, rfl, hNo⟩ (hyr ▸ ZFSet.rank_lt_of_mem hy')
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hyAω⟩,
      zfNat k, zfNat_mem_omega k, y, hyAω, rfl, insert (zfNat k) (zfNat k),
      zfNat_mem_omega (k + 1), rfl, _, mem_ran.mpr ⟨_, hPairB⟩, hPairB, hyB,
      fun f hf hny A _ hnA α hα => hyAv f hf hny α
        ((apply_eq_of_mem isFunction_alephSeqIn hnA).symm ▸ hα),
      fun y' hy' => let ⟨f, hf, hny', α, hα, hfα⟩ := hMin y' hy'
        ⟨f, hf, hny', _, mem_ran.mpr ⟨_, hPairA⟩, hPairA, α, hα, hfα⟩⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, _, hy'Aω, hp, _, _, _, B', _, hmB', hy'B', hy'Av, hy'Min⟩ :=
      ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_alephOmegaIn.mem hy'Aω)
        (isOrdinal_alephOmegaIn.mem hyAω) with hlt | heq | hgt
    · obtain ⟨f, hf, hny', α, hα, hfα⟩ := hMin y' hlt
      exact (hy'Av f hf hny' _ (mem_ran.mpr ⟨_, hPairA⟩) hPairA α hα hfα).elim
    · exact heq
    · obtain ⟨f, hf, hny, A', _, hnA', α, hα, hfα⟩ := hy'Min y hgt
      exact (hyAv f hf hny α ((apply_eq_of_mem isFunction_alephSeqIn hnA').symm ▸ hα) hfα).elim
  have hdIn : d ∈ TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M) :=
    (TransitiveModel.mem_funsIn hW hAωM).mpr ⟨hdM, hdFunc⟩
  obtain ⟨α, hdα, _⟩ := heInj.1.2 d hdIn
  have hαAω : α ∈ alephOmegaIn M := (ZFSet.pair_mem_prod.mp (heInj.1.1 hdα)).2
  obtain ⟨k, hαk⟩ := mem_alephOmegaIn_iff.mp hαAω
  obtain ⟨y, hny, _⟩ := hdFunc.2 (zfNat k) (zfNat_mem_omega k)
  obtain ⟨_, _, _, _, _, hp, _, _, _, _, _, _, _, hAv, _⟩ := ZFSet.mem_sep.mp hny
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hPairA := pair_apply_mem isFunction_alephSeqIn (dom_alephSeqIn (M := M) ▸ zfNat_mem_omega k)
  exact hAv d hdIn hny _ (mem_ran.mpr ⟨_, hPairA⟩) hPairA α
    ((apply_alephSeqIn_zfNat (M := M) k).symm ▸ hαk) hdα

/-- Ground-model antichain bound for `Add(ω, ℵ_ω)`: every antichain is countable, giving
`antichainsIn M (Add(ω, ℵ_ω)) ↪ funsIn M ω (insert ℵ_ω ℵ_ω)`. -/
private theorem hasInjectionIn_cohenPoset_alephOmega_antichains :
    HasInjectionIn M (antichainsIn M (cohenPoset M (alephOmegaIn M) alephOmegaIn_mem))
      (TransitiveModel.funsIn M ZFSet.omega (insert (alephOmegaIn M) (alephOmegaIn M))) := by
  let poset := cohenPoset M (alephOmegaIn M) alephOmegaIn_mem
  have hccc := cohenPoset_hasCCC (M := M) (alephOmegaIn_mem (M := M))
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hAωM : alephOmegaIn M ∈ M := alephOmegaIn_mem
  let B := insert (alephOmegaIn M) (alephOmegaIn M)
  have hBM : B ∈ M := TransitiveModel.insert_mem hAωM hAωM
  have hAntM := antichainsIn_mem poset
  have hFPM := TransitiveModel.funsIn_mem hW poset.P_mem
  have hFBM := TransitiveModel.funsIn_mem hW hBM
  have hPInj : HasInjectionIn M poset.P (alephOmegaIn M) :=
    hasInjectionIn_cohenPoset_card hAωM isCardinalIn_alephOmegaIn
      (fun z hz => alephNatIn_subset_alephOmegaIn 0 hz)
  obtain ⟨e, heM, heInj⟩ := hPInj
  let NonemptyAnt := antichainsIn M poset \ {∅}
  have hNAM : NonemptyAnt ∈ M := TransitiveModel.sdiff_mem hAntM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  let p0A : ZFSet.{u} := {poset.one}
  have hp0AM : p0A ∈ NonemptyAnt := ZFSet.mem_sdiff.mpr
    ⟨(mem_antichainsIn poset).mpr ⟨TransitiveModel.singleton_mem poset.one_mem,
      fun q hq => (ZFSet.mem_singleton.mp hq) ▸ poset.one_mem_P,
      fun p hp q hq hne => (hne ((ZFSet.mem_singleton.mp hp).trans
        (ZFSet.mem_singleton.mp hq).symm)).elim⟩,
     fun h => ZFSet.notMem_empty poset.one
       ((ZFSet.mem_singleton.mp h) ▸ ZFSet.mem_singleton.mpr rfl)⟩
  have hp0M : p0A ∈ M := TransitiveModel.trans hNAM hp0AM
  let Φ := ZFSet.sep (fun pr => ∃ f A, pr = ZFSet.pair f A ∧
      f ∈ TransitiveModel.funsIn M ZFSet.omega poset.P ∧ A ∈ NonemptyAnt ∧
      ((ran f ∈ NonemptyAnt ∧ A = ran f) ∨ (ran f ∉ NonemptyAnt ∧ A = p0A)))
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega poset.P) NonemptyAnt)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f A, ρ 0 = ZFSet.pair f A ∧ f ∈ ρ 1 ∧ A ∈ ρ 2 ∧
          ((∃ B ∈ ρ 2, (∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B) ∧ A = B) ∨
           ((∀ B ∈ ρ 2, ¬ ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B))) ∧ A = ρ 3))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.eq 0 5)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega poset.P, NonemptyAnt, p0A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun f => exists_congr fun A => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => or_congr ?_ ?_
      · exact ⟨fun ⟨B, hB, h1, h2, hAB⟩ => ⟨(ZFSet.ext fun z => ⟨h2 z, h1 z⟩) ▸ hB,
            hAB.trans (ZFSet.ext fun z => ⟨h1 z, h2 z⟩)⟩,
          fun ⟨hr, hA⟩ => ⟨ran f, hr, fun _ h => h, fun _ h => h, hA⟩⟩
      · exact and_congr ⟨fun h hr => h (ran f) hr ⟨fun _ h => h, fun _ h => h⟩,
          fun h B hB ⟨h1, h2⟩ => h ((ZFSet.ext fun z => ⟨h2 z, h1 z⟩) ▸ hB)⟩ Iff.rfl)
      (TransitiveModel.prod_mem hFPM hNAM)
  have hSurjNA : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega poset.P) NonemptyAnt := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩, fun A hA => ?_⟩
    · by_cases hr : ran f ∈ NonemptyAnt
      · refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hr⟩,
          f, ran f, rfl, hf, hr, Or.inl ⟨hr, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, hdisj⟩ := ZFSet.mem_sep.mp hA'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases hdisj with ⟨_, rfl⟩ | ⟨hno, _⟩
        · rfl
        · exact (hno hr).elim
      · refine ⟨p0A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hp0AM⟩,
          f, p0A, rfl, hf, hp0AM, Or.inr ⟨hr, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, hdisj⟩ := ZFSet.mem_sep.mp hA'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases hdisj with ⟨hyes, _⟩ | ⟨_, rfl⟩
        · exact (hr hyes).elim
        · rfl
    · obtain ⟨hAant, hAne⟩ := ZFSet.mem_sdiff.mp hA
      obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAant
      have hExA : ∃ p, p ∈ A := by
        by_contra hno; push Not at hno
        exact hAne (ZFSet.mem_singleton.mpr (ZFSet.ext fun z =>
          ⟨fun hz => (hno z hz).elim, fun hz => (ZFSet.notMem_empty _ hz).elim⟩))
      obtain ⟨p₀, hp₀A⟩ := hExA
      obtain ⟨f, hfF, hrf⟩ := exists_funsIn_ran_eq_of_isCountableIn hAM poset.P_mem
        hAnti.1 (hccc A hAM hAnti) hp₀A
      exact ⟨f, hfF, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfF, hA⟩, f, A, rfl, hfF, hA,
        Or.inl ⟨hrf.symm ▸ hA, hrf.symm⟩⟩⟩
  obtain ⟨gNA, hgNAM, hgNAInj⟩ := hasInjectionIn_trans hNAM hFPM
    (TransitiveModel.funsIn_mem hW hAωM)
    (hasInjectionIn_of_hasSurjectionIn hNAM hFPM hSurjNA)
    (hasInjectionIn_funsIn_of_codomain hW poset.P_mem hAωM ⟨e, heM, heInj⟩)
  let cAω := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega, p = ZFSet.pair n (alephOmegaIn M))
    (ZFSet.prod ZFSet.omega B)
  have hcAωM : cAω ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ n ∈ ρ 1, ρ 0 = ZFSet.pair n (ρ 2)) :=
      PureDelta0.bex 1 (PureDelta0.isPair 0 3 1)
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, alephOmegaIn M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hBM)
  have hcAωIn : cAω ∈ TransitiveModel.funsIn M ZFSet.omega B :=
    (TransitiveModel.mem_funsIn hW hBM).mpr ⟨hcAωM, ZFSet.sep_subset, fun n hn =>
      ⟨alephOmegaIn M, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hn, ZFSet.mem_insert _ _⟩, n, hn, rfl⟩, fun y hy =>
        let ⟨_, _, _, hp⟩ := ZFSet.mem_sep.mp hy; (ZFSet.pair_inj.mp hp).2⟩⟩
  have hFSub : TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M) ⊆
      TransitiveModel.funsIn M ZFSet.omega B := fun f hf =>
    let ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hAωM).mp hf
    (TransitiveModel.mem_funsIn hW hBM).mpr ⟨hfM, fun p hp =>
      let ⟨x, hx, y, hy, hpeq⟩ := ZFSet.mem_prod.mp (hfF.1 hp)
      hpeq ▸ ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_insert_of_mem _ hy⟩, hfF.2⟩
  let gAll := insert (ZFSet.pair ∅ cAω) gNA
  have hgAllM : gAll ∈ M :=
    TransitiveModel.insert_mem (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) hcAωM) hgNAM
  have hSubIns : antichainsIn M poset ⊆ insert ∅ NonemptyAnt := fun A hA => by
    classical
    exact if h : A = ∅ then h ▸ ZFSet.mem_insert _ _
    else ZFSet.mem_insert_of_mem _
      (ZFSet.mem_sdiff.mpr ⟨hA, fun h' => h (ZFSet.mem_singleton.mp h')⟩)
  refine hasInjectionIn_trans hAntM
    (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNAM) hFBM
    (hasInjectionIn_of_subset hAntM hSubIns)
    ⟨gAll, hgAllM, ⟨fun p hp => ?_, fun A hA => ?_⟩, fun A₁ hA₁ A₂ hA₂ f _ h1 h2 => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hp with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hcAωIn⟩
    · obtain ⟨A, hA, f, hf, rfl⟩ := ZFSet.mem_prod.mp (hgNAInj.1.1 h')
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hA, hFSub hf⟩
  · rcases ZFSet.mem_insert_iff.mp hA with rfl | hA'
    · refine ⟨cAω, ZFSet.mem_insert _ _, fun f' hf' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hf' with hp | h'
      · exact (ZFSet.pair_inj.mp hp).2
      · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hgNAInj.1.1 h')).1).2
          (ZFSet.mem_singleton.mpr rfl)).elim
    · obtain ⟨f, hAf, hU⟩ := hgNAInj.1.2 A hA'
      refine ⟨f, ZFSet.mem_insert_of_mem _ hAf, fun f' hf' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hf' with hp | h'
      · exact ((ZFSet.mem_sdiff.mp hA').2 (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp hp).1)).elim
      · exact hU f' h'
  · rcases ZFSet.mem_insert_iff.mp h1 with hp1 | h1' <;>
      rcases ZFSet.mem_insert_iff.mp h2 with hp2 | h2'
    · exact (ZFSet.pair_inj.mp hp1).1.trans (ZFSet.pair_inj.mp hp2).1.symm
    · have hfEq := (ZFSet.pair_inj.mp hp1).2
      have hfAω := (ZFSet.pair_mem_prod.mp (hgNAInj.1.1 h2')).2
      have h0c : ZFSet.pair ∅ (alephOmegaIn M) ∈ cAω := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.mem_insert _ _⟩, ∅, ZFSet.omega_zero, rfl⟩
      have hAωMem := (ZFSet.pair_mem_prod.mp
        (((TransitiveModel.mem_funsIn hW hAωM).mp hfAω).2.1 (hfEq ▸ h0c))).2
      exact (ZFSet.mem_irrefl _ hAωMem).elim
    · have hfEq := (ZFSet.pair_inj.mp hp2).2
      have hfAω := (ZFSet.pair_mem_prod.mp (hgNAInj.1.1 h1')).2
      have h0c : ZFSet.pair ∅ (alephOmegaIn M) ∈ cAω := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.mem_insert _ _⟩, ∅, ZFSet.omega_zero, rfl⟩
      have hAωMem := (ZFSet.pair_mem_prod.mp
        (((TransitiveModel.mem_funsIn hW hAωM).mp hfAω).2.1 (hfEq ▸ h0c))).2
      exact (ZFSet.mem_irrefl _ hAωMem).elim
    · exact hgNAInj.2 A₁ (ZFSet.pair_mem_prod.mp (hgNAInj.1.1 h1')).1
        A₂ (ZFSet.pair_mem_prod.mp (hgNAInj.1.1 h2')).1 f
        (ZFSet.pair_mem_prod.mp (hgNAInj.1.1 h1')).2 h1' h2'

/-- Ground-model nice-name bound for `𝒫(ω₁)` in `Add(ω, ℵ_ω)` under `GCH`:
`funsIn M ω₁ (antichainsIn M (Add(ω, ℵ_ω))) ↪ cardSuccIn M ℵ_ω`. -/
private theorem hasInjectionIn_funsIn_aleph1_antichains_alephOmega (hGCH : GCHIn M) :
    HasInjectionIn M
      (TransitiveModel.funsIn M (aleph1In M)
        (antichainsIn M (cohenPoset M (alephOmegaIn M) alephOmegaIn_mem)))
      (cardSuccIn M (alephOmegaIn M)) := by
  let poset := cohenPoset M (alephOmegaIn M) alephOmegaIn_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hAωM : alephOmegaIn M ∈ M := alephOmegaIn_mem
  let B := insert (alephOmegaIn M) (alephOmegaIn M)
  have hBM : B ∈ M := TransitiveModel.insert_mem hAωM hAωM
  have h1W := TransitiveModel.prod_mem h1M hW
  have h1WB := TransitiveModel.prod_mem h1W hBM
  have hBToAω : HasInjectionIn M B (alephOmegaIn M) :=
    hasInjectionIn_insert_card hAωM (fun z hz => alephNatIn_subset_alephOmegaIn 0 hz) hAωM
  have h1WToAω : HasInjectionIn M (ZFSet.prod (aleph1In M) ZFSet.omega) (alephOmegaIn M) :=
    hasInjectionIn_trans h1W (TransitiveModel.prod_mem hAωM hAωM) hAωM
      (hasInjectionIn_prod_map h1M hW hAωM hAωM
        (hasInjectionIn_of_subset h1M (alephNatIn_subset_alephOmegaIn 1))
        (hasInjectionIn_of_subset hW (alephNatIn_subset_alephOmegaIn 0)))
      (hasInjectionIn_card_prod_self hAωM isCardinalIn_alephOmegaIn
        (fun z hz => alephNatIn_subset_alephOmegaIn 0 hz))
  have h1WBToAω : HasInjectionIn M
      (ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega) B) (alephOmegaIn M) :=
    hasInjectionIn_trans h1WB (TransitiveModel.prod_mem hAωM hAωM) hAωM
      (hasInjectionIn_prod_map h1W hBM hAωM hAωM h1WToAω hBToAω)
      (hasInjectionIn_card_prod_self hAωM isCardinalIn_alephOmegaIn
        (fun z hz => alephNatIn_subset_alephOmegaIn 0 hz))
  have hGCH_Aω : HasInjectionIn M (TransitiveModel.powersetIn M (alephOmegaIn M))
      (cardSuccIn M (alephOmegaIn M)) :=
    hGCH (alephOmegaIn M) hAωM isCardinalIn_alephOmegaIn
      (fun z hz => alephNatIn_subset_alephOmegaIn 0 hz)
  have hFunsAntM := TransitiveModel.funsIn_mem h1M (antichainsIn_mem poset)
  have hFunsBM := TransitiveModel.funsIn_mem hW hBM
  have hFSubPow : TransitiveModel.funsIn M (ZFSet.prod (aleph1In M) ZFSet.omega) B ⊆
      TransitiveModel.powersetIn M (ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega) B) :=
    fun f hf =>
      let ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn h1W hBM).mp hf
      (TransitiveModel.mem_powersetIn h1WB).mpr ⟨hfM, hfF.1⟩
  exact hasInjectionIn_trans hFunsAntM
    (TransitiveModel.funsIn_mem h1M hFunsBM) (cardSuccIn_mem hAωM)
    (hasInjectionIn_funsIn_of_codomain h1M (antichainsIn_mem poset) hFunsBM
      hasInjectionIn_cohenPoset_alephOmega_antichains)
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem h1M hFunsBM)
      (TransitiveModel.funsIn_mem h1W hBM) (cardSuccIn_mem hAωM)
      (hasInjectionIn_funsIn_curry h1M hW hBM)
      (hasInjectionIn_trans (TransitiveModel.funsIn_mem h1W hBM)
        (TransitiveModel.powersetIn_mem h1WB) (cardSuccIn_mem hAωM)
        (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem h1W hBM) hFSubPow)
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem h1WB)
          (TransitiveModel.powersetIn_mem hAωM) (cardSuccIn_mem hAωM)
          (hasInjectionIn_powersetIn_of_hasInjectionIn h1WB hAωM h1WBToAω) hGCH_Aω)))

/-- In Model 3 (`L[Add(ω, ℵ_ω)]`, over `M ⊨ GCH`), `2^{ℵ₁} = 𝔠` holds (both equal `ℵ_{ω+1}`). -/
theorem cohenPoset_alephOmega_powerAleph1EqContinuum (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) G) :
    PowerAleph1EqContinuumIn
      (M.extend (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) hG).carrier := by
  let poset := cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) (alephOmegaIn_mem (M := M.carrier))
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have hAωEq : alephOmegaIn MG = alephOmegaIn M.carrier := ccc_alephOmegaIn_eq M poset hccc hG
  have hSuccEq :
      cardSuccIn MG (alephOmegaIn MG) = cardSuccIn M.carrier (alephOmegaIn M.carrier) := by
    rw [hAωEq]
    exact ccc_cardSuccIn_eq M poset hccc hG alephOmegaIn_mem isCardinalIn_alephOmegaIn
  obtain ⟨f, hfM, hfInj, hFunsAntM⟩ :
      ∃ f ∈ M.carrier,
        IsInjection (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
          (antichainsIn M.carrier poset)) (cardSuccIn M.carrier (alephOmegaIn M.carrier)) f ∧
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
          (antichainsIn M.carrier poset) ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨f, hfM, hfInj⟩ :=
      hasInjectionIn_funsIn_aleph1_antichains_alephOmega (M := M.carrier) hGCH
    exact ⟨f, hfM, hfInj, TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem poset)⟩
  have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG (aleph1In_mem (M := M.carrier))
  have hGe : ContinuumGeAlephOmegaIn MG := (cohenPoset_alephOmega_axioms M hG).1
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSuccToPowW : HasInjectionIn MG (cardSuccIn MG (alephOmegaIn MG))
      (TransitiveModel.powersetIn MG ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) alephOmegaIn_mem
      (konig_not_hasInjectionIn_powersetIn_omega_alephOmegaIn hGe)
  have hPow1ToSucc : HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG))
      (cardSuccIn MG (alephOmegaIn MG)) := by
    have hPow1M' : TransitiveModel.powersetIn MG (aleph1In M.carrier) ∈ MG := by
      rw [← h1Eq]; exact TransitiveModel.powersetIn_mem aleph1In_mem
    rw [h1Eq]
    exact hasInjectionIn_trans hPow1M' (subset_genericExtension poset hG.one_mem hFunsAntM)
      (cardSuccIn_mem alephOmegaIn_mem) h1
      ⟨f, subset_genericExtension poset hG.one_mem hfM, by rw [hSuccEq]; exact hfInj⟩
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
    (cardSuccIn_mem alephOmegaIn_mem) (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    hPow1ToSucc hSuccToPowW

end ZFCAndCardinals

/-! ### Section 2: Cohen Preservation of Souslin Trees and `𝔟 = ℵ₁` -/

section CohenPreservation

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Countable pigeonhole principle inside `M`: if `g : A → B` with `A` uncountable and `B`
countable, then some fiber `{a ∈ A | (a, b) ∈ g}` (`b ∈ B`) is in `M` and uncountable. -/
theorem exists_uncountable_fiber {A B g : ZFSet.{u}} (hAM : A ∈ M) (hBM : B ∈ M) (hgM : g ∈ M)
    (hgFunc : ZFSet.IsFunc A B g) (hAUnc : ¬ IsCountableIn M A) (hBCnt : IsCountableIn M B) :
    ∃ b ∈ B, ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A ∈ M ∧
      ¬ IsCountableIn M (ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A) := by
  by_contra hAllCnt; push Not at hAllCnt
  have hTrans := TransitiveModel.trans (M := M)
  have hPA := TransitiveModel.powersetIn_mem hAM
  have hFibMem : ∀ b ∈ B, ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A ∈ M := by
    intro b hb
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
      PureDelta0.pair_mem 0 1 2
    have hD1 := hRaw.toDefinable1 (M := M) [b, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hTrans hBM hb
      · exact hgM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hAM
  let Φ := ZFSet.sep (fun pr => ∃ b ∈ B, ∃ S ∈ TransitiveModel.powersetIn M A,
      pr = ZFSet.pair b S ∧ (∀ a ∈ S, ZFSet.pair a b ∈ g) ∧
      (∀ a ∈ A, ZFSet.pair a b ∈ g → a ∈ S))
    (ZFSet.prod B (TransitiveModel.powersetIn M A))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ b ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair b S ∧
          (∀ a ∈ S, ZFSet.pair a b ∈ ρ 4) ∧ (∀ a ∈ ρ 3, ZFSet.pair a b ∈ ρ 4 → a ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 7)).and
         (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 2 7).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, TransitiveModel.powersetIn M A, A, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hPA)
  have hΦFunc : ZFSet.IsFunc B (ran Φ) Φ := by
    refine ⟨fun z hz => ?_, fun b hb => ?_⟩
    · obtain ⟨b, hb, S, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hb, mem_ran.mpr ⟨b, hz⟩⟩
    · let S := ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A
      have hSP : S ∈ TransitiveModel.powersetIn M A :=
        (TransitiveModel.mem_powersetIn hAM).mpr ⟨hFibMem b hb, ZFSet.sep_subset⟩
      refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hSP⟩, b, hb, S, hSP, rfl,
        fun a ha => (ZFSet.mem_sep.mp ha).2, fun a ha hgab => ZFSet.mem_sep.mpr ⟨ha, hgab⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, hS'P, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext a; rw [ZFSet.mem_sep]
      exact ⟨fun ha => ⟨((TransitiveModel.mem_powersetIn hAM).mp hS'P).2 ha, h1 a ha⟩,
        fun ⟨ha, hg⟩ => h2 a ha hg⟩
  have hRanCnt : IsCountableIn M (ran Φ) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hΦM) hBM ⟨Φ, hΦM, hΦFunc, fun S hS =>
      let ⟨b, hbS⟩ := mem_ran.mp hS
      ⟨b, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hbS)).1, hbS⟩⟩ hBCnt
  have hAEq : A = ZFSet.sUnion (ran Φ) := by
    ext a; rw [ZFSet.mem_sUnion]; constructor
    · intro ha
      obtain ⟨b, hab, _⟩ := hgFunc.2 a ha
      have hb : b ∈ B := (ZFSet.pair_mem_prod.mp (hgFunc.1 hab)).2
      obtain ⟨S, hbS, _⟩ := hΦFunc.2 b hb
      obtain ⟨_, _, _, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hbS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨S, mem_ran.mpr ⟨b, hbS⟩, h2 a ha hab⟩
    · rintro ⟨S, hS, haS⟩
      obtain ⟨b, hbS⟩ := mem_ran.mp hS
      have hSP := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hbS).1).2
      exact ((TransitiveModel.mem_powersetIn hAM).mp hSP).2 haS
  apply hAUnc
  rw [hAEq]
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem hΦM) hRanCnt fun S hS => ?_
  obtain ⟨b, hbS⟩ := mem_ran.mp hS
  obtain ⟨_, _, hb, _, hSP, hp, h1, h2⟩ := ZFSet.mem_sep.mp hbS
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hSEq : S = ZFSet.sep (fun a => ZFSet.pair a b ∈ g) A := by
    ext a; rw [ZFSet.mem_sep]
    exact ⟨fun ha => ⟨((TransitiveModel.mem_powersetIn hAM).mp hSP).2 ha, h1 a ha⟩,
      fun ⟨ha, hg⟩ => h2 a ha hg⟩
  rw [hSEq]
  exact hAllCnt b hb (hFibMem b hb)

/-- Two Cohen conditions in `Add(ω, κ)` agreeing on their shared domain are compatible via
`p₁ ∪ p₂`. -/
theorem cohenPoset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (cohenPoset M κ hκM).P) (hp₂ : p₂ ∈ (cohenPoset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (cohenPoset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁sub, hp₁Fn, hp₁Fin⟩ := (mem_cohenPoset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂sub, hp₂Fn, hp₂Fin⟩ := (mem_cohenPoset_P hκM).mp hp₂
  have hFn : IsFunction (p₁ ∪ p₂) := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hDomU : dom (p₁ ∪ p₂) = dom p₁ ∪ dom p₂ := by
    ext x; simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun h1 => Or.inl ⟨y, h1⟩) (fun h2 => Or.inr ⟨y, h2⟩),
      fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
  have hU : p₁ ∪ p₂ ∈ (cohenPoset M κ hκM).P := (mem_cohenPoset_P hκM).mpr
    ⟨TransitiveModel.union_mem hp₁M hp₂M,
     fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hp₁sub h) (fun h => hp₂sub h),
     hFn, hDomU ▸ isFiniteIn_union (dom_mem hp₁M) (dom_mem hp₂M) hp₁Fin hp₂Fin⟩
  exact ⟨p₁ ∪ p₂, hU,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₁, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₂, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩

/-- Functoriality of Cohen forcing under injections: `I ↪ J` induces
`(Add(ω, I)).P ↪ (Add(ω, J)).P`. -/
theorem hasInjectionIn_cohenPoset_of_hasInjectionIn {I J : ZFSet.{u}}
    (hIM : I ∈ M) (hJM : J ∈ M) (hIJ : HasInjectionIn M I J) :
    HasInjectionIn M (cohenPoset M I hIM).P (cohenPoset M J hJM).P := by
  let posI := cohenPoset M I hIM
  let posJ := cohenPoset M J hJM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨e, heM, heInj⟩ := hIJ
  let Φ := ZFSet.sep (fun pr => ∃ p ∈ posI.P, ∃ q ∈ posJ.P, pr = ZFSet.pair p q ∧
      (∀ z ∈ p, ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        z = ZFSet.pair (ZFSet.pair α m) b ∧
        ∃ β ∈ J, ZFSet.pair α β ∈ e ∧ ZFSet.pair (ZFSet.pair β m) b ∈ q) ∧
      (∀ w ∈ q, ∃ α ∈ I, ∃ β ∈ J, ZFSet.pair α β ∈ e ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        w = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p))
    (ZFSet.prod posI.P posJ.P)
  have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
    (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
  have hPM (a b c s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ s) :=
    (PureDelta0.bex s (hPP (a + 1) (b + 1) (c + 1) 0)).of_iff fun ρ =>
      ⟨fun ⟨z, hz, heq⟩ => by simpa [envCons_zero, envCons_succ] using heq ▸ hz,
       fun h => ⟨_, h, rfl⟩⟩
  have hΦM : Φ ∈ M := by
    -- Env: `0=pr, 1=posI.P, 2=posJ.P, 3=I, 4=ω, 5=2, 6=J, 7=e`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair p q ∧
          (∀ z ∈ p, ∃ α ∈ ρ 3, ∃ m ∈ ρ 4, ∃ b ∈ ρ 5, z = ZFSet.pair (ZFSet.pair α m) b ∧
            ∃ β ∈ ρ 6, ZFSet.pair α β ∈ ρ 7 ∧ ZFSet.pair (ZFSet.pair β m) b ∈ q) ∧
          (∀ w ∈ q, ∃ α ∈ ρ 3, ∃ β ∈ ρ 6, ZFSet.pair α β ∈ ρ 7 ∧ ∃ m ∈ ρ 4, ∃ b ∈ ρ 5,
            w = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 1 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
          ((hPP 2 1 0 3).and (PureDelta0.bex 12 ((PureDelta0.pair_mem 3 0 14).and
            (hPM 0 2 1 5)))))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 12).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((hPP 2 1 0 4).and (hPM 3 1 0 6)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [posI.P, posJ.P, I, ZFSet.omega, zfNat.{u} 2, J, e]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact posI.P_mem
        · exact posJ.P_mem
        · exact hIM
        · exact hW
        · exact h2M
        · exact hJM
        · exact heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem posI.P_mem posJ.P_mem)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 => ?_⟩
  · obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hIM).mp hp
    -- Image `q` of `p` under `((α, m), b) ↦ ((e(α), m), b)` inside `(J × ω) × 2`.
    let q := ZFSet.sep (fun w => ∃ α ∈ I, ∃ β ∈ J, ZFSet.pair α β ∈ e ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
          w = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p)
      (ZFSet.prod (ZFSet.prod J ZFSet.omega.{u}) (zfNat.{u} 2))
    have hqM : q ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ β ∈ ρ 2, ZFSet.pair α β ∈ ρ 3 ∧ ∃ m ∈ ρ 4, ∃ b ∈ ρ 5,
            ρ 0 = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ ρ 6) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
          (PureDelta0.bex 6 (PureDelta0.bex 8 ((hPP 2 1 0 4).and (hPM 3 1 0 10))))))
      have hD1 := hRaw.toDefinable1 (M := M) [I, J, e, ZFSet.omega, zfNat.{u} 2, p]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem hJM hW) h2M)
    have hqFn : IsFunction q := by
      refine ⟨fun w hw => by
          obtain ⟨_, _, _, β, _, _, m, _, b, _, rfl, _⟩ := ZFSet.mem_sep.mp hw
          exact ⟨ZFSet.pair β m, b, rfl⟩, fun x b₁ b₂ hb1 hb2 => ?_⟩
      obtain ⟨_, α₁, hα₁, β₁, hβ₁, he1, m₁, _, _, _, hpeq1, hp1⟩ := ZFSet.mem_sep.mp hb1
      obtain ⟨_, α₂, hα₂, β₂, hβ₂, he2, m₂, _, _, _, hpeq2, hp2⟩ := ZFSet.mem_sep.mp hb2
      obtain ⟨hx1, rfl⟩ := ZFSet.pair_inj.mp hpeq1
      obtain ⟨hx2, rfl⟩ := ZFSet.pair_inj.mp hpeq2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx1.symm.trans hx2)
      have hαEq : α₁ = α₂ := heInj.2 α₁ hα₁ α₂ hα₂ β₁ hβ₁ he1 he2
      exact hpFn.2 (ZFSet.pair α₁ m₁) b₁ b₂ hp1 (hαEq ▸ hp2)
    have hqFin : IsFiniteIn M (dom q) := by
      obtain ⟨k, g, hgM, hgInj, hgSurj⟩ := hpFin
      -- Compose `g : k ↔ dom p` with `(α, m) ↦ (e(α), m)` to get a bijection `k ↔ dom q`.
      let g' := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ u ∈ dom q, pr = ZFSet.pair i u ∧
          ∃ α ∈ I, ∃ β ∈ J, ZFSet.pair α β ∈ e ∧ ∃ m ∈ ZFSet.omega.{u},
            ZFSet.pair i (ZFSet.pair α m) ∈ g ∧ u = ZFSet.pair β m)
        (ZFSet.prod (zfNat.{u} k) (dom q))
      have hg'M : g' ∈ M := by
        have hP2 (a b c : ℕ) (s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ s) :=
          (PureDelta0.bex s (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 (a + 3)).and
            (PureDelta0.isPair (b + 3) (c + 3) 0)))).of_iff fun ρ =>
              ⟨fun ⟨z, hz, x, y, hxy, hx, hy⟩ => by
                simp only [envCons_zero, envCons_succ] at hxy hx hy
                rw [hxy, hx, hy] at hz; exact hz,
               fun h => ⟨ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)), h,
                 ρ a, ZFSet.pair (ρ b) (ρ c), rfl, rfl, rfl⟩⟩
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ i ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair i u ∧ ∃ α ∈ ρ 3, ∃ β ∈ ρ 4,
              ZFSet.pair α β ∈ ρ 5 ∧ ∃ m ∈ ρ 6, ZFSet.pair i (ZFSet.pair α m) ∈ ρ 7 ∧
              u = ZFSet.pair β m) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
              (PureDelta0.bex 10 ((hP2 4 2 0 12).and (PureDelta0.isPair 1 0 3))))))))
        have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k, dom q, I, J, e, ZFSet.omega, g]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega k)
            · exact dom_mem hqM
            · exact hIM
            · exact hJM
            · exact heM
            · exact hW
            · exact hgM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.trans hW (zfNat_mem_omega k)) (dom_mem hqM))
      have hg'Func : ZFSet.IsFunc (zfNat.{u} k) (dom q) g' := by
        refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
        obtain ⟨x, hix, _⟩ := hgInj.1.2 i hi
        have hxD : x ∈ dom p := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hix)).2
        obtain ⟨b, hxb⟩ := mem_dom.mp hxD
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hpSub hxb)).1
        have hb2 := (ZFSet.pair_mem_prod.mp (hpSub hxb)).2
        obtain ⟨β, hαβ, _⟩ := heInj.1.2 α hαI
        have hβJ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαβ)).2
        have huq : ZFSet.pair β m ∈ dom q := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβJ, hmW⟩, hb2⟩,
           α, hαI, β, hβJ, hαβ, m, hmW, b, hb2, rfl, hxb⟩⟩
        refine ⟨ZFSet.pair β m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, huq⟩,
          i, hi, ZFSet.pair β m, huq, rfl, α, hαI, β, hβJ, hαβ, m, hmW, hix, rfl⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', α', _, β', _, hαβ', m', _, hix', rfl⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hgInj.1).2 i _ _ hix' hix)
        rw [(isFunction_of_isFunc heInj.1).2 α' β' β hαβ' hαβ]
      refine ⟨k, g', hg'M, ⟨hg'Func, fun i₁ hi₁ i₂ hi₂ u _ h1 h2 => ?_⟩,
        ⟨hg'Func, fun u hu => ?_⟩⟩
      · obtain ⟨_, _, _, _, _, hp1, α₁, hα₁, β₁, hβ₁, he1, m₁, _, hg1, hu1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, α₂, hα₂, β₂, hβ₂, he2, m₂, _, hg2, hu2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
        have hαEq := heInj.2 α₁ hα₁ α₂ hα₂ β₁ hβ₁ he1 he2
        exact hgInj.2 i₁ hi₁ i₂ hi₂ (ZFSet.pair α₁ m₁)
          (ZFSet.pair_mem_prod.mp (hgInj.1.1 hg1)).2 hg1 (hαEq ▸ hg2)
      · obtain ⟨b, hub⟩ := mem_dom.mp hu
        obtain ⟨_, α, hαI, β, hβJ, hαβ, m, hmW, _, _, hpeq, hpm⟩ := ZFSet.mem_sep.mp hub
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
        obtain ⟨i, hi, hig⟩ := hgSurj.2 (ZFSet.pair α m) (mem_dom.mpr ⟨b, hpm⟩)
        exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hu⟩,
          i, hi, ZFSet.pair β m, hu, rfl, α, hαI, β, hβJ, hαβ, m, hmW, hig, rfl⟩⟩
    have hqP : q ∈ posJ.P := (mem_cohenPoset_P hJM).mpr ⟨hqM, ZFSet.sep_subset, hqFn, hqFin⟩
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqP⟩, p, hp, q, hqP, rfl,
      fun z hz => by
        obtain ⟨u, hu, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hu
        obtain ⟨β, hαβ, _⟩ := heInj.1.2 α hαI
        have hβJ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαβ)).2
        exact ⟨α, hαI, m, hmW, b, hb2, rfl, β, hβJ, hαβ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβJ, hmW⟩, hb2⟩,
           α, hαI, β, hβJ, hαβ, m, hmW, b, hb2, rfl, hz⟩⟩,
      fun w hw => (ZFSet.mem_sep.mp hw).2⟩, fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, hq'P, hp', h1, h2⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    ext w; rw [ZFSet.mem_sep]; constructor
    · intro hw; exact ⟨((mem_cohenPoset_P hJM).mp hq'P).2.1 hw, h2 w hw⟩
    · rintro ⟨_, α, _, β, _, hαβ, m, _, b, _, rfl, hpz⟩
      obtain ⟨α', _, m', _, b', _, hpeq, β', _, hα'β', hq'm⟩ := h1 _ hpz
      obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      rw [(isFunction_of_isFunc heInj.1).2 α β β' hαβ hα'β']; exact hq'm
  · obtain ⟨_, _, _, _, _, hp1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, _, _, hp2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    ext z; constructor
    · intro hz
      obtain ⟨α, hα, m, _, b, _, rfl, β, hβ, hαβ, hq⟩ := h1a z hz
      obtain ⟨α', hα', β', _, hα'β', m', _, b', _, hpeq, hp2z⟩ := h2b _ hq
      obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      exact (heInj.2 α hα α' hα' β hβ hαβ hα'β') ▸ hp2z
    · intro hz
      obtain ⟨α, hα, m, _, b, _, rfl, β, hβ, hαβ, hq⟩ := h2a z hz
      obtain ⟨α', hα', β', _, hα'β', m', _, b', _, hpeq, hp1z⟩ := h1b _ hq
      obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      exact (heInj.2 α hα α' hα' β hβ hαβ hα'β') ▸ hp1z

/-- If `I ∈ M` is countable, then `(Add(ω, I)).P` is countable in `M`. -/
theorem isCountableIn_cohenPoset_of_isCountableIn {I : ZFSet.{u}}
    (hIM : I ∈ M) (hICnt : IsCountableIn M I) :
    IsCountableIn M (cohenPoset M I hIM).P :=
  hasInjectionIn_trans (cohenPoset M I hIM).P_mem
    (cohenPoset M ZFSet.omega TransitiveModel.omega_mem).P_mem TransitiveModel.omega_mem
    (hasInjectionIn_cohenPoset_of_hasInjectionIn hIM TransitiveModel.omega_mem hICnt)
    (hasInjectionIn_cohenPoset_card TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
      (fun _ h => h))

/-- For any finite `d ∈ M`, `funsIn M d 2` is countable in `M` (embedding into `(Add(ω, d)).P`). -/
theorem isCountableIn_funsIn_two_of_isFiniteIn {d : ZFSet.{u}}
    (hdM : d ∈ M) (hdFin : IsFiniteIn M d) :
    IsCountableIn M (TransitiveModel.funsIn M d (zfNat.{u} 2)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hFdM := TransitiveModel.funsIn_mem hdM h2M
  let posD := cohenPoset M d hdM
  let Φ := ZFSet.sep (fun pr => ∃ h ∈ TransitiveModel.funsIn M d (zfNat.{u} 2), ∃ p ∈ posD.P,
      pr = ZFSet.pair h p ∧
      (∀ x ∈ d, ∀ b ∈ zfNat.{u} 2, ZFSet.pair x b ∈ h → ZFSet.pair (ZFSet.pair x ∅) b ∈ p) ∧
      (∀ z ∈ p, ∃ x ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair x ∅) b ∧ ZFSet.pair x b ∈ h))
    (ZFSet.prod (TransitiveModel.funsIn M d (zfNat.{u} 2)) posD.P)
  have hΦM : Φ ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hPM (a b c s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ s) :=
      (PureDelta0.bex s (hPP (a + 1) (b + 1) (c + 1) 0)).of_iff fun ρ =>
        ⟨fun ⟨z, hz, heq⟩ => by simpa [envCons_zero, envCons_succ] using heq ▸ hz,
         fun h => ⟨_, h, rfl⟩⟩
    -- Env: `0=pr, 1=Fd, 2=posD.P, 3=d, 4=2, 5=∅`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ h ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair h p ∧
          (∀ x ∈ ρ 3, ∀ b ∈ ρ 4, ZFSet.pair x b ∈ h → ZFSet.pair (ZFSet.pair x (ρ 5)) b ∈ p) ∧
          (∀ z ∈ p, ∃ x ∈ ρ 3, ∃ b ∈ ρ 4,
            z = ZFSet.pair (ZFSet.pair x (ρ 5)) b ∧ ZFSet.pair x b ∈ h)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (hPM 1 9 0 2)))).and
         (PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
          ((hPP 1 10 0 2).and (PureDelta0.pair_mem 1 0 4))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M d (zfNat.{u} 2), posD.P, d, zfNat.{u} 2, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hFdM
        · exact posD.P_mem
        · exact hdM
        · exact h2M
        · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFdM posD.P_mem)
  have hInj : HasInjectionIn M (TransitiveModel.funsIn M d (zfNat.{u} 2)) posD.P := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun h hh => ?_⟩, fun h₁ hh₁ h₂ hh₂ p _ h1 h2 => ?_⟩
    · obtain ⟨hhM, hhFunc⟩ := (TransitiveModel.mem_funsIn hdM h2M).mp hh
      let p := ZFSet.sep (fun z => ∃ x ∈ d, ∃ b ∈ zfNat.{u} 2,
          z = ZFSet.pair (ZFSet.pair x ∅) b ∧ ZFSet.pair x b ∈ h)
        (ZFSet.prod (ZFSet.prod d ZFSet.omega.{u}) (zfNat.{u} 2))
      have hpM : p ∈ M := by
        have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
          (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
            (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
              ⟨fun ⟨u, w, huw, hu, hw⟩ => by
                simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
               fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair (ZFSet.pair x (ρ 3)) b ∧ ZFSet.pair x b ∈ ρ 4) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((hPP 1 5 0 2).and (PureDelta0.pair_mem 1 0 6)))
        have hD1 := hRaw.toDefinable1 (M := M) [d, zfNat.{u} 2, ∅, h] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hdM
          · exact h2M
          · exact TransitiveModel.empty_mem M
          · exact hhM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem hdM hW) h2M)
      have hpFn : IsFunction p := by
        refine ⟨fun z hz => by
            obtain ⟨_, x, _, b, _, rfl, _⟩ := ZFSet.mem_sep.mp hz; exact ⟨ZFSet.pair x ∅, b, rfl⟩,
          fun u b₁ b₂ h1 h2 => ?_⟩
        obtain ⟨_, x₁, _, _, _, hp1, hx1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, x₂, _, _, _, hp2, hx2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨hu1, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨hu2, rfl⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
        exact (isFunction_of_isFunc hhFunc).2 x₁ b₁ b₂ hx1 hx2
      have hpFin : IsFiniteIn M (dom p) := by
        obtain ⟨k, g, hgM, hgInj, hgSurj⟩ := hdFin
        let g' := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ u ∈ dom p, pr = ZFSet.pair i u ∧
            ∃ x ∈ d, ZFSet.pair i x ∈ g ∧ u = ZFSet.pair x ∅)
          (ZFSet.prod (zfNat.{u} k) (dom p))
        have hg'M : g' ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ i ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair i u ∧ ∃ x ∈ ρ 3,
                ZFSet.pair i x ∈ ρ 4 ∧ u = ZFSet.pair x (ρ 5)) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.isPair 0 8 1)))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k, dom p, d, g, ∅] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega k)
            · exact dom_mem hpM
            · exact hdM
            · exact hgM
            · exact TransitiveModel.empty_mem M)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ])
            (TransitiveModel.prod_mem (TransitiveModel.trans hW (zfNat_mem_omega k)) (dom_mem hpM))
        have hg'Func : ZFSet.IsFunc (zfNat.{u} k) (dom p) g' := by
          refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
          obtain ⟨x, hix, _⟩ := hgInj.1.2 i hi
          have hxd : x ∈ d := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hix)).2
          obtain ⟨b, hxb, _⟩ := hhFunc.2 x hxd
          have hb2 := (ZFSet.pair_mem_prod.mp (hhFunc.1 hxb)).2
          have huP : ZFSet.pair x ∅ ∈ dom p := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxd, ZFSet.omega_zero⟩, hb2⟩,
             x, hxd, b, hb2, rfl, hxb⟩⟩
          refine ⟨ZFSet.pair x ∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, huP⟩,
            i, hi, ZFSet.pair x ∅, huP, rfl, x, hxd, hix, rfl⟩, fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, _, hp', x', _, hix', rfl⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [(isFunction_of_isFunc hgInj.1).2 i x' x hix' hix]
        refine ⟨k, g', hg'M, ⟨hg'Func, fun i₁ hi₁ i₂ hi₂ u _ h1 h2 => ?_⟩,
          ⟨hg'Func, fun u hu => ?_⟩⟩
        · obtain ⟨_, _, _, _, _, hp1, x₁, _, hg1, hu1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
          obtain ⟨_, _, _, _, _, hp2, x₂, _, hg2, hu2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
          exact hgInj.2 i₁ hi₁ i₂ hi₂ x₁ (ZFSet.pair_mem_prod.mp (hgInj.1.1 hg1)).2 hg1 hg2
        · obtain ⟨b, hub⟩ := mem_dom.mp hu
          obtain ⟨_, x, hxd, _, _, hpeq, _⟩ := ZFSet.mem_sep.mp hub
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
          obtain ⟨i, hi, hix⟩ := hgSurj.2 x hxd
          exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hu⟩,
            i, hi, ZFSet.pair x ∅, hu, rfl, x, hxd, hix, rfl⟩⟩
      have hpP : p ∈ posD.P := (mem_cohenPoset_P hdM).mpr ⟨hpM, ZFSet.sep_subset, hpFn, hpFin⟩
      refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hh, hpP⟩, h, hh, p, hpP, rfl,
        fun x hx b hb hxb => ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.omega_zero⟩, hb⟩,
           x, hx, b, hb, rfl, hxb⟩,
        fun z hz => (ZFSet.mem_sep.mp hz).2⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpeq, h1, h2⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
      ext z; rw [ZFSet.mem_sep]; constructor
      · intro hz; exact ⟨((mem_cohenPoset_P hdM).mp hp'P).2.1 hz, h2 z hz⟩
      · rintro ⟨_, x, hx, b, hb, rfl, hxb⟩; exact h1 x hx b hb hxb
    · obtain ⟨_, _, _, _, _, hp1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hh1F := ((TransitiveModel.mem_funsIn hdM h2M).mp hh₁).2
      have hh2F := ((TransitiveModel.mem_funsIn hdM h2M).mp hh₂).2
      ext z; constructor
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hh1F.1 hz)
        obtain ⟨x', _, b', _, hpeq, h2z⟩ := h2b _ (h1a x hx b hb hz)
        obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact h2z
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hh2F.1 hz)
        obtain ⟨x', _, b', _, hpeq, h1z⟩ := h1b _ (h2a x hx b hb hz)
        obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact h1z
  exact isCountableIn_of_hasInjectionIn hFdM posD.P_mem hInj
    (isCountableIn_cohenPoset_of_isCountableIn hdM (isCountableIn_of_isFiniteIn hdM hdFin))

/-- Uncountable-domain `Δ`-system branch of `cohenPoset_precaliber_aleph1`. -/
private theorem cohenPoset_precaliber_delta_case {κ f domMap : ZFSet.{u}}
    (hκM : κ ∈ M) (hfM : f ∈ M)
    (hfFunc : ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P f)
    (hDomMapM : domMap ∈ M) (hDomMapFunc : ZFSet.IsFunc (aleph1In M) (ran domMap) domMap)
    (hDomSpec : ∀ α d, ZFSet.pair α d ∈ domMap → d = dom (apply f α))
    (hDUnc : ¬ IsCountableIn M (ran domMap)) (hDFin : ∀ d ∈ ran domMap, IsFiniteIn M d) :
    ∃ U ∈ M, U ⊆ aleph1In M ∧ ¬ IsCountableIn M U ∧
      ∀ α ∈ U, ∀ β ∈ U, (cohenPoset M κ hκM).Compat (apply f α) (apply f β) := by
  let poset := cohenPoset M κ hκM
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  let D := ran domMap
  have hDM : D ∈ M := ran_mem hDomMapM
  obtain ⟨B, hBM, hBSub, hBUnc, r, hrM, hBRoot⟩ := delta_system_lemma hDM hDUnc hDFin
  have hrSub : ∀ d ∈ B, r ⊆ d := by
    intro d hd
    have hEx : ∃ d' ∈ B, d' ≠ d := by
      by_contra hno; push Not at hno
      have hEq : B = {d} := ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_singleton.mpr (hno x hx),
        fun hx => (ZFSet.mem_singleton.mp hx) ▸ hd⟩
      exact hBUnc (hEq ▸ isCountableIn_singleton (hTrans hBM hd))
    obtain ⟨d', hd', hne⟩ := hEx
    rw [← hBRoot d hd d' hd' hne.symm]
    exact fun x hx => (ZFSet.mem_inter.mp hx).1
  have hrFin : IsFiniteIn M r := by
    rcases ZFSet.eq_empty_or_nonempty B with rfl | ⟨d, hd⟩
    · exact (hBUnc isCountableIn_empty).elim
    · exact isFiniteIn_of_subset hrM (hTrans hBM hd) (hrSub d hd) (hDFin d (hBSub hd))
  let pick := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ α ∈ aleph1In M, pr = ZFSet.pair d α ∧
      ZFSet.pair α d ∈ domMap ∧ ∀ α' ∈ α, ZFSet.pair α' d ∉ domMap)
    (ZFSet.prod B (aleph1In M))
  have hPickM : pick ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair d α ∧
          ZFSet.pair α d ∈ ρ 3 ∧ ∀ α' ∈ α, ZFSet.pair α' d ∉ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, aleph1In M, domMap] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM h1M)
  have hPickFunc : ZFSet.IsFunc B (aleph1In M) pick := by
    refine ⟨ZFSet.sep_subset, fun d hd => ?_⟩
    obtain ⟨α₀, hα₀d⟩ := mem_ran.mp (hBSub hd)
    have hα₀1 := (ZFSet.pair_mem_prod.mp (hDomMapFunc.1 hα₀d)).1
    let S : Set Ordinal.{u} := { rk | ∃ α ∈ aleph1In M, rk = α.rank ∧ ZFSet.pair α d ∈ domMap }
    obtain ⟨α, hα1, hαrk, hαd⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨α₀.rank, α₀, hα₀1, rfl, hα₀d⟩
    have hMin : ∀ α' ∈ α, ZFSet.pair α' d ∉ domMap := fun α' hα' hα'd =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨α', isOrdinal_aleph1In.isTransitive _ hα1 hα', rfl, hα'd⟩
        (hαrk ▸ ZFSet.rank_lt_of_mem hα')
    refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hα1⟩, d, hd, α, hα1, rfl,
      hαd, hMin⟩, fun α' hα' => ?_⟩
    obtain ⟨_, _, _, _, hα'1, hp, hα'd, hMin'⟩ := ZFSet.mem_sep.mp hα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα'1)
        (isOrdinal_aleph1In.mem hα1) with hlt | heq | hgt
    · exact (hMin α' hlt hα'd).elim
    · exact heq
    · exact (hMin' α hgt hαd).elim
  have hFrM := TransitiveModel.funsIn_mem hrM h2M
  let restr := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ h ∈ TransitiveModel.funsIn M r (zfNat.{u} 2),
      pr = ZFSet.pair d h ∧
      ∃ α ∈ aleph1In M, ZFSet.pair d α ∈ pick ∧ ∃ p ∈ poset.P, ZFSet.pair α p ∈ f ∧ h ⊆ p)
    (ZFSet.prod B (TransitiveModel.funsIn M r (zfNat.{u} 2)))
  have hRestrM : restr ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ h ∈ ρ 2, ρ 0 = ZFSet.pair d h ∧
          ∃ α ∈ ρ 3, ZFSet.pair d α ∈ ρ 4 ∧ ∃ p ∈ ρ 5, ZFSet.pair α p ∈ ρ 6 ∧ h ⊆ p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.subset 2 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [B, TransitiveModel.funsIn M r (zfNat.{u} 2), aleph1In M, pick, poset.P, f]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hBM
        · exact hFrM
        · exact h1M
        · exact hPickM
        · exact poset.P_mem
        · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hFrM)
  have hRestrFunc : ZFSet.IsFunc B (TransitiveModel.funsIn M r (zfNat.{u} 2)) restr := by
    refine ⟨ZFSet.sep_subset, fun d hd => ?_⟩
    obtain ⟨α, hdα, _⟩ := hPickFunc.2 d hd
    have hα1 := (ZFSet.pair_mem_prod.mp (hPickFunc.1 hdα)).2
    obtain ⟨_, _, _, _, _, hpp, hαd, _⟩ := ZFSet.mem_sep.mp hdα
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpp
    obtain ⟨p, hαp, _⟩ := hfFunc.2 α hα1
    have hpP : p ∈ poset.P := (ZFSet.pair_mem_prod.mp (hfFunc.1 hαp)).2
    have hdEq : d = dom p :=
      (hDomSpec α d hαd).trans (by rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαp])
    obtain ⟨hpM, hpSub, hpFn, _⟩ := (mem_cohenPoset_P hκM).mp hpP
    let h := ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p
    have hhM : h ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
      have hD1 := hRaw.toDefinable1 (M := M) [r, zfNat.{u} 2] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hpM
    have hhTwo : h ∈ TransitiveModel.funsIn M r (zfNat.{u} 2) :=
      (TransitiveModel.mem_funsIn hrM h2M).mpr ⟨hhM, fun z hz => by
        obtain ⟨_, x, hx, y, hy, rfl⟩ := ZFSet.mem_sep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
      fun x hx => by
        obtain ⟨y, hxy⟩ := mem_dom.mp (hdEq ▸ hrSub d hd hx)
        have hy2 := (ZFSet.pair_mem_prod.mp (hpSub hxy)).2
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hxy, x, hx, y, hy2, rfl⟩,
          fun y' hy' => hpFn.2 x y' y (ZFSet.sep_subset hy') hxy⟩⟩
    refine ⟨h, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hhTwo⟩, d, hd, h, hhTwo, rfl,
      α, hα1, hdα, p, hpP, hαp, ZFSet.sep_subset⟩, fun h' hh' => ?_⟩
    obtain ⟨_, _, _, _, hh'Two, hp', α', _, hdα', p', _, hα'p', hh'Sub⟩ := ZFSet.mem_sep.mp hh'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hαEq : α' = α := (isFunction_of_isFunc hPickFunc).2 d α' α hdα' hdα
    have hpEq : p' = p := (isFunction_of_isFunc hfFunc).2 α p' p (hαEq ▸ hα'p') hαp
    have hh'Fn := ((TransitiveModel.mem_funsIn hrM h2M).mp hh'Two).2
    ext z; constructor
    · intro hz
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hh'Fn.1 hz)
      exact ZFSet.mem_sep.mpr ⟨hpEq ▸ hh'Sub hz, x, hx, y, hy, rfl⟩
    · intro hz
      obtain ⟨hzp, x, hx, y, _, rfl⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨y', hxy', _⟩ := hh'Fn.2 x hx
      exact (hpFn.2 x y' y (hpEq ▸ hh'Sub hxy') hzp) ▸ hxy'
  obtain ⟨h, hhTwo, hB'M, hB'Unc⟩ := exists_uncountable_fiber hBM hFrM
    hRestrM hRestrFunc hBUnc (isCountableIn_funsIn_two_of_isFiniteIn hrM hrFin)
  let B' := ZFSet.sep (fun d => ZFSet.pair d h ∈ restr) B
  let U := ran (restrict pick B')
  have hUM : U ∈ M := ran_mem (restrict_mem hPickM hB'M)
  have hUSub : U ⊆ aleph1In M := fun α hα => by
    obtain ⟨d, hdα⟩ := mem_ran.mp hα
    exact (ZFSet.pair_mem_prod.mp (hPickFunc.1 (mem_restrict.mp hdα).1)).2
  have hB'InjU : HasInjectionIn M B' U := by
    refine ⟨restrict pick B', restrict_mem hPickM hB'M, ⟨fun z hz => ?_, fun d hd => ?_⟩,
      fun d₁ hd₁ d₂ hd₂ α _ h1 h2 => ?_⟩
    · obtain ⟨_, d, hd, α, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hd, mem_ran.mpr ⟨d, hz⟩⟩
    · obtain ⟨α, hdα, hU⟩ := hPickFunc.2 d (ZFSet.sep_subset hd)
      exact ⟨α, mem_restrict.mpr ⟨hdα, d, hd, α, rfl⟩,
        fun α' hα' => hU α' (mem_restrict.mp hα').1⟩
    · obtain ⟨_, _, _, _, _, hp1, hαd1, _⟩ := ZFSet.mem_sep.mp (mem_restrict.mp h1).1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, hαd2, _⟩ := ZFSet.mem_sep.mp (mem_restrict.mp h2).1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (isFunction_of_isFunc hDomMapFunc).2 α d₁ d₂ hαd1 hαd2
  refine ⟨U, hUM, hUSub,
    fun hUCnt => hB'Unc (isCountableIn_of_hasInjectionIn hB'M hUM hB'InjU hUCnt),
    fun α₁ hα₁ α₂ hα₂ => ?_⟩
  obtain ⟨d₁, hd₁α₁⟩ := mem_ran.mp hα₁
  obtain ⟨d₂, hd₂α₂⟩ := mem_ran.mp hα₂
  obtain ⟨hP1, _, hd₁B', _, hpeq1⟩ := mem_restrict.mp hd₁α₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq1
  obtain ⟨hP2, _, hd₂B', _, hpeq2⟩ := mem_restrict.mp hd₂α₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq2
  obtain ⟨hd₁B, hR1⟩ := ZFSet.mem_sep.mp hd₁B'
  obtain ⟨hd₂B, hR2⟩ := ZFSet.mem_sep.mp hd₂B'
  obtain ⟨_, _, _, _, _, hrp1, α₁', _, hP1', p₁, hp₁P, hα₁p₁, hhSub1⟩ := ZFSet.mem_sep.mp hR1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hrp1
  obtain ⟨_, _, _, _, _, hrp2, α₂', _, hP2', p₂, hp₂P, hα₂p₂, hhSub2⟩ := ZFSet.mem_sep.mp hR2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hrp2
  have hα₁Eq : α₁' = α₁ := (isFunction_of_isFunc hPickFunc).2 d₁ α₁' α₁ hP1' hP1
  have hα₂Eq : α₂' = α₂ := (isFunction_of_isFunc hPickFunc).2 d₂ α₂' α₂ hP2' hP2
  rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) (hα₁Eq ▸ hα₁p₁),
    apply_eq_of_mem (isFunction_of_isFunc hfFunc) (hα₂Eq ▸ hα₂p₂)]
  by_cases hdeq : d₁ = d₂
  · have hαEq : α₁ = α₂ := (isFunction_of_isFunc hPickFunc).2 d₁ α₁ α₂ hP1 (hdeq ▸ hP2)
    have hpEq : p₁ = p₂ :=
      (isFunction_of_isFunc hfFunc).2 α₁ p₁ p₂ (hα₁Eq ▸ hα₁p₁) (hαEq ▸ hα₂Eq ▸ hα₂p₂)
    exact hpEq ▸ ⟨p₁, hp₁P, poset.le_refl p₁ hp₁P, poset.le_refl p₁ hp₁P⟩
  · refine cohenPoset_union_compat hκM hp₁P hp₂P fun x y₁ y₂ hx1 hx2 => ?_
    obtain ⟨_, _, _, _, _, hpp1, hα₁d₁, _⟩ := ZFSet.mem_sep.mp hP1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpp1
    obtain ⟨_, _, _, _, _, hpp2, hα₂d₂, _⟩ := ZFSet.mem_sep.mp hP2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpp2
    have hd1Eq : d₁ = dom p₁ := (hDomSpec α₁ d₁ hα₁d₁).trans
      (by rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) (hα₁Eq ▸ hα₁p₁)])
    have hd2Eq : d₂ = dom p₂ := (hDomSpec α₂ d₂ hα₂d₂).trans
      (by rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) (hα₂Eq ▸ hα₂p₂)])
    have hxr : x ∈ r := by
      rw [← hBRoot d₁ hd₁B d₂ hd₂B hdeq, ZFSet.mem_inter, hd1Eq, hd2Eq]
      exact ⟨mem_dom.mpr ⟨y₁, hx1⟩, mem_dom.mpr ⟨y₂, hx2⟩⟩
    obtain ⟨y, hxyh, _⟩ := ((TransitiveModel.mem_funsIn hrM h2M).mp hhTwo).2.2 x hxr
    have hp₁Fn := ((mem_cohenPoset_P hκM).mp hp₁P).2.2.1
    have hp₂Fn := ((mem_cohenPoset_P hκM).mp hp₂P).2.2.1
    exact (hp₁Fn.2 x y₁ y hx1 (hhSub1 hxyh)).trans (hp₂Fn.2 x y y₂ (hhSub2 hxyh) hx2)

/-- **Precaliber `ℵ₁` for Cohen forcing**: every `ω₁`-indexed family `f : ω₁ → Add(ω, κ)` in `M`
admits an uncountable `U ⊆ ω₁` (`U ∈ M`) whose conditions are pairwise compatible. -/
theorem cohenPoset_precaliber_aleph1 {κ f : ZFSet.{u}} (hκM : κ ∈ M) (hfM : f ∈ M)
    (hfFunc : ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P f) :
    ∃ U ∈ M, U ⊆ aleph1In M ∧ ¬ IsCountableIn M U ∧
      ∀ α ∈ U, ∀ β ∈ U, (cohenPoset M κ hκM).Compat (apply f α) (apply f β) := by
  let poset := cohenPoset M κ hκM
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hκWM := TransitiveModel.prod_mem hκM hW
  have hPκWM := TransitiveModel.powersetIn_mem hκWM
  -- Map each `α ∈ ω₁` to `dom (apply f α) ∈ 𝒫(κ × ω)`.
  let domMap := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M,
      ∃ d ∈ TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega), pr = ZFSet.pair α d ∧
        ∃ p ∈ poset.P, ZFSet.pair α p ∈ f ∧ (∀ x ∈ d, x ∈ dom p) ∧ (∀ x ∈ dom p, x ∈ d))
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega)))
  have hDomMapM : domMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair α d ∧
          ∃ p ∈ ρ 3, ZFSet.pair α p ∈ ρ 4 ∧ (∀ x ∈ d, x ∈ dom p) ∧ (∀ x ∈ dom p, x ∈ d)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
           (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega), poset.P, f]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact hPκWM
        · exact poset.P_mem
        · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M hPκWM)
  have hDomMapFunc : ZFSet.IsFunc (aleph1In M) (ran domMap) domMap := by
    refine ⟨fun z hz => ?_, fun α hα => ?_⟩
    · obtain ⟨α, hα, d, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩
    · obtain ⟨p, hαp, _⟩ := hfFunc.2 α hα
      have hpP : p ∈ poset.P := (ZFSet.pair_mem_prod.mp (hfFunc.1 hαp)).2
      obtain ⟨hpM, hpSub, _, _⟩ := (mem_cohenPoset_P hκM).mp hpP
      have hdP : dom p ∈ TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega) :=
        (TransitiveModel.mem_powersetIn hκWM).mpr ⟨dom_mem hpM, fun x hx =>
          let ⟨y, hxy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpSub hxy)).1⟩
      refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hdP⟩, α, hα, dom p, hdP,
        rfl, p, hpP, hαp, fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, p', _, hαp', h1, h2⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hpEq : p' = p := (isFunction_of_isFunc hfFunc).2 α p' p hαp' hαp
      exact ZFSet.ext fun x => ⟨fun hx => hpEq ▸ h1 x hx, fun hx => h2 x (hpEq.symm ▸ hx)⟩
  let D := ran domMap
  have hDM : D ∈ M := ran_mem hDomMapM
  have hDFin : ∀ d ∈ D, IsFiniteIn M d := by
    intro d hd
    obtain ⟨α, hαd⟩ := mem_ran.mp hd
    obtain ⟨_, _, _, _, _, hp, p, hpP, _, h1, h2⟩ := ZFSet.mem_sep.mp hαd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hdEq : d = dom p := ZFSet.ext fun x => ⟨h1 x, h2 x⟩
    exact hdEq ▸ ((mem_cohenPoset_P hκM).mp hpP).2.2.2
  by_cases hDCnt : IsCountableIn M D
  · -- Countably many domains: pigeonhole onto one domain `d`, then onto one `p ∈ funsIn M d 2`.
    obtain ⟨d, hdD, hWM, hWUnc⟩ := exists_uncountable_fiber h1M hDM hDomMapM hDomMapFunc
      not_isCountableIn_aleph1In hDCnt
    have hdM : d ∈ M := hTrans hDM hdD
    have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
    let W := ZFSet.sep (fun α => ZFSet.pair α d ∈ domMap) (aleph1In M)
    have hWSub : W ⊆ aleph1In M := ZFSet.sep_subset
    have hfWFunc : ZFSet.IsFunc W (TransitiveModel.funsIn M d (zfNat.{u} 2)) (restrict f W) := by
      refine ⟨fun z hz => ?_, fun α hα => ?_⟩
      · obtain ⟨hzf, α, hαW, p, rfl⟩ := mem_restrict.mp hz
        have hαd := (ZFSet.mem_sep.mp hαW).2
        obtain ⟨_, _, _, _, _, hp, p', hp'P, hαp', h1, h2⟩ := ZFSet.mem_sep.mp hαd
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hpEq : p = p' := (isFunction_of_isFunc hfFunc).2 α p p' hzf hαp'
        obtain ⟨hpM, hpSub, hpFn, _⟩ := (mem_cohenPoset_P hκM).mp (hpEq ▸ hp'P)
        have hdomEq : dom p = d := ZFSet.ext fun x => ⟨fun hx => h2 x (hpEq ▸ hx),
          fun hx => hpEq.symm ▸ h1 x hx⟩
        refine ZFSet.pair_mem_prod.mpr ⟨hαW, (TransitiveModel.mem_funsIn hdM h2M).mpr
          ⟨hpM, fun u hu => ?_, fun x hx => ?_⟩⟩
        · obtain ⟨x, y, rfl⟩ := hpFn.1 u hu
          exact ZFSet.pair_mem_prod.mpr
            ⟨hdomEq ▸ mem_dom.mpr ⟨y, hu⟩, (ZFSet.pair_mem_prod.mp (hpSub hu)).2⟩
        · obtain ⟨y, hxy⟩ := mem_dom.mp (hdomEq.symm ▸ hx)
          exact ⟨y, hxy, fun y' hy' => hpFn.2 x y' y hy' hxy⟩
      · obtain ⟨p, hαp, hU⟩ := hfFunc.2 α (hWSub hα)
        exact ⟨p, mem_restrict.mpr ⟨hαp, α, hα, p, rfl⟩,
          fun p' hp' => hU p' (mem_restrict.mp hp').1⟩
    obtain ⟨p, hpTwo, hUM, hUUnc⟩ := exists_uncountable_fiber hWM
      (TransitiveModel.funsIn_mem hdM h2M) (restrict_mem hfM hWM) hfWFunc hWUnc
      (isCountableIn_funsIn_two_of_isFiniteIn hdM (hDFin d hdD))
    refine ⟨ZFSet.sep (fun α => ZFSet.pair α p ∈ restrict f W) W, hUM,
      fun α hα => hWSub (ZFSet.sep_subset hα), hUUnc, fun α hα β hβ => ?_⟩
    have hαf := (mem_restrict.mp (ZFSet.mem_sep.mp hα).2).1
    have hβf := (mem_restrict.mp (ZFSet.mem_sep.mp hβ).2).1
    have hpP : p ∈ poset.P := (ZFSet.pair_mem_prod.mp (hfFunc.1 hαf)).2
    rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαf,
      apply_eq_of_mem (isFunction_of_isFunc hfFunc) hβf]
    exact ⟨p, hpP, poset.le_refl p hpP, poset.le_refl p hpP⟩
  · exact cohenPoset_precaliber_delta_case hκM hfM hfFunc hDomMapM hDomMapFunc (fun α d hαd => by
        obtain ⟨_, _, _, _, _, hp, p, _, hαp, h1, h2⟩ := ZFSet.mem_sep.mp hαd
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαp]
        exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩) hDCnt hDFin

/-- Ground-model choice helper for Cohen preservation of Souslin trees: given `F_ant : (ω₁ × T) →
antichainsIn M poset` and `p₀ ∈ poset.P` such that every `α ∈ ω₁` has some `t ∈ T`,
`q ∈ apply F_ant (α, t)`, and `p ≤ p₀, q`, constructs `f : ω₁ → poset.P` and `h : ω₁ → T` in `M`
picking such `(p, t)` for every `α ∈ ω₁`. -/
private theorem cohenPoset_souslin_pick {κ T F p₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hTM : T ∈ M) (hFM : F ∈ M) (hp₀M : p₀ ∈ M)
    (hFFunc : ZFSet.IsFunc (ZFSet.prod (aleph1In M) T)
      (antichainsIn M (cohenPoset M κ hκM)) F)
    (hEx : ∀ α ∈ aleph1In M, ∃ p ∈ (cohenPoset M κ hκM).P, ∃ t ∈ T,
      ZFSet.pair p p₀ ∈ (cohenPoset M κ hκM).le ∧
      ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ (cohenPoset M κ hκM).le) :
    ∃ f ∈ M, ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P f ∧
    ∃ h ∈ M, ZFSet.IsFunc (aleph1In M) T h ∧
      ∀ α ∈ aleph1In M,
        ZFSet.pair (apply f α) p₀ ∈ (cohenPoset M κ hκM).le ∧
        ∃ q ∈ apply F (ZFSet.pair α (apply h α)),
          ZFSet.pair (apply f α) q ∈ (cohenPoset M κ hκM).le := by
  let poset := cohenPoset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPTM := TransitiveModel.prod_mem poset.P_mem hTM
  obtain ⟨γ, hγM, hγOrd, e, heM, heSurj⟩ := TransitiveModel.choice hPTM
  have hGoodIff : ∀ α ∈ aleph1In M, ∀ p ∈ poset.P, ∀ t ∈ T,
      (ZFSet.pair p p₀ ∈ poset.le ∧ ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le) ↔
      (ZFSet.pair p p₀ ∈ poset.le ∧ ∃ A ∈ ran F,
        (∃ u ∈ ZFSet.prod (aleph1In M) T, u = ZFSet.pair α t ∧ ZFSet.pair u A ∈ F) ∧
        ∃ q ∈ A, ZFSet.pair p q ∈ poset.le) := by
    intro α hα p _ t ht
    have hαt : ZFSet.pair α t ∈ ZFSet.prod (aleph1In M) T := ZFSet.pair_mem_prod.mpr ⟨hα, ht⟩
    have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hαt)
    refine and_congr_right fun _ => ⟨fun ⟨q, hq, hpq⟩ =>
      ⟨apply F (ZFSet.pair α t), mem_ran.mpr ⟨_, hPairF⟩, ⟨_, hαt, rfl, hPairF⟩, q, hq, hpq⟩,
      fun ⟨A, _, ⟨_, _, rfl, huA⟩, q, hq, hpq⟩ =>
        ⟨q, ((isFunction_of_isFunc hFFunc).2 _ A _ huA hPairF) ▸ hq, hpq⟩⟩
  let Good (α p t : ZFSet.{u}) : Prop :=
    ZFSet.pair p p₀ ∈ poset.le ∧ ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le
  -- Pick for each `α ∈ ω₁` the `∈`-least `ξ ∈ γ` with `e(ξ) = (p, t)` satisfying `Good α p t`.
  let sel := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ z ∈ ZFSet.prod poset.P T,
      pr = ZFSet.pair α z ∧ ∃ p ∈ poset.P, ∃ t ∈ T, z = ZFSet.pair p t ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ z ∈ e ∧ Good α p t ∧
        ∀ ξ' ∈ ξ, ∀ z' ∈ ZFSet.prod poset.P T, ZFSet.pair ξ' z' ∈ e →
          ∀ p' ∈ poset.P, ∀ t' ∈ T, z' = ZFSet.pair p' t' → ¬ Good α p' t')
    (ZFSet.prod (aleph1In M) (ZFSet.prod poset.P T))
  have hSelM : sel ∈ M := by
    -- `GoodR α p t` in env with `p0, le, F, W1T` at given offsets:
    let goodRaw (iα ip it ip0 ile iF iW1T : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ ip) (ρ ip0) ∈ ρ ile ∧ ∃ A ∈ ran (ρ iF),
          (∃ u ∈ ρ iW1T, u = ZFSet.pair (ρ iα) (ρ it) ∧ ZFSet.pair u A ∈ ρ iF) ∧
          ∃ q ∈ A, ZFSet.pair (ρ ip) q ∈ ρ ile) :=
      (PureDelta0.pair_mem ip ip0 ile).and (PureDelta0.bex_ran iF
        ((PureDelta0.bex (iW1T + 1) ((PureDelta0.isPair (iα + 2) (it + 2) 0).and
          (PureDelta0.pair_mem 0 1 (iF + 2)))).and
         (PureDelta0.bex 0 (PureDelta0.pair_mem (ip + 2) 0 (ile + 2)))))
    -- Env: `0=pr, 1=ω₁, 2=P×T, 3=P, 4=T, 5=γ, 6=e, 7=p0, 8=le, 9=F, 10=ω₁×T`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair α z ∧ ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, z = ZFSet.pair p t ∧
          ∃ ξ ∈ ρ 5, ZFSet.pair ξ z ∈ ρ 6 ∧
            (ZFSet.pair p (ρ 7) ∈ ρ 8 ∧ ∃ A ∈ ran (ρ 9),
              (∃ u ∈ ρ 10, u = ZFSet.pair α t ∧ ZFSet.pair u A ∈ ρ 9) ∧
              ∃ q ∈ A, ZFSet.pair p q ∈ ρ 8) ∧
            ∀ ξ' ∈ ξ, ∀ z' ∈ ρ 2, ZFSet.pair ξ' z' ∈ ρ 6 →
              ∀ p' ∈ ρ 3, ∀ t' ∈ ρ 4, z' = ZFSet.pair p' t' →
                ¬ (ZFSet.pair p' (ρ 7) ∈ ρ 8 ∧ ∃ A ∈ ran (ρ 9),
                  (∃ u ∈ ρ 10, u = ZFSet.pair α t' ∧ ZFSet.pair u A ∈ ρ 9) ∧
                  ∃ q ∈ A, ZFSet.pair p' q ∈ ρ 8)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 3 11).and
            ((goodRaw 4 2 1 12 13 14 15).and
             (PureDelta0.ball 0 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 13).imp
               (PureDelta0.ball 10 (PureDelta0.ball 12 ((PureDelta0.isPair 1 0 2).imp
                 (goodRaw 8 1 0 16 17 18 19).not))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, ZFSet.prod poset.P T, poset.P, T, γ, e, p₀, poset.le, F,
       ZFSet.prod (aleph1In M) T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hPTM
        · exact poset.P_mem
        · exact hTM
        · exact hγM
        · exact heM
        · exact hp₀M
        · exact poset.le_mem
        · exact hFM
        · exact TransitiveModel.prod_mem h1M hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun hα => exists_congr fun z =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun p =>
        and_congr_right fun hp => exists_congr fun t => and_congr_right fun ht =>
        and_congr_right fun _ => exists_congr fun ξ => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr (hGoodIff α hα p hp t ht).symm
          (forall_congr' fun ξ' => imp_congr_right fun _ => forall_congr' fun z' =>
            imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun p' =>
            imp_congr_right fun hp' => forall_congr' fun t' => imp_congr_right fun ht' =>
            imp_congr_right fun _ => not_congr (hGoodIff α hα p' hp' t' ht').symm))
      (TransitiveModel.prod_mem h1M hPTM)
  have hSelFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod poset.P T) sel := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨p₀', hp₀'P, t₀, ht₀T, hG₀⟩ := hEx α hα
    obtain ⟨ξ₀, hξ₀γ, heξ₀⟩ := heSurj.2 (ZFSet.pair p₀' t₀) (ZFSet.pair_mem_prod.mpr ⟨hp₀'P, ht₀T⟩)
    let S : Set Ordinal.{u} := { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ p ∈ poset.P, ∃ t ∈ T,
      ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧ Good α p t }
    obtain ⟨ξ, hξγ, hξrk, p, hpP, t, htT, heξ, hG⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, p₀', hp₀'P, t₀, ht₀T, heξ₀, hG₀⟩
    have hMin : ∀ ξ' ∈ ξ, ∀ z' ∈ ZFSet.prod poset.P T, ZFSet.pair ξ' z' ∈ e →
        ∀ p' ∈ poset.P, ∀ t' ∈ T, z' = ZFSet.pair p' t' → ¬ Good α p' t' := by
      rintro ξ' hξ' _ _ he' p' hp' t' ht' rfl hG'
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ', hγOrd.isTransitive _ hξγ hξ', rfl, p', hp', t', ht', he', hG'⟩
        (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨ZFSet.pair p t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩⟩, α, hα, ZFSet.pair p t,
      ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, p, hpP, t, htT, rfl, ξ, hξγ, heξ, hG, hMin⟩,
      fun z' hz' => ?_⟩
    obtain ⟨_, _, _, _, hz'PT, hp', p', hp'P, t', ht'T, rfl, ξ', hξ'γ, heξ', hG', hMin'⟩ :=
      ZFSet.mem_sep.mp hz'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with hlt | heq | hgt
    · exact (hMin ξ' hlt _ hz'PT heξ' p' hp'P t' ht'T rfl hG').elim
    · exact (isFunction_of_isFunc heSurj.1).2 ξ _ _ (heq ▸ heξ') heξ
    · exact (hMin' ξ hgt _ (ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩) heξ p hpP t htT rfl hG).elim
  -- Project `sel : ω₁ → P × T` onto `f : ω₁ → P` and `h : ω₁ → T`.
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ p ∈ poset.P, pr = ZFSet.pair α p ∧
      ∃ t ∈ T, ∃ z ∈ ZFSet.prod poset.P T, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ sel)
    (ZFSet.prod (aleph1In M) poset.P)
  let h := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ t ∈ T, pr = ZFSet.pair α t ∧
      ∃ p ∈ poset.P, ∃ z ∈ ZFSet.prod poset.P T, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ sel)
    (ZFSet.prod (aleph1In M) T)
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair α p ∧
          ∃ t ∈ ρ 3, ∃ z ∈ ρ 4, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, T, ZFSet.prod poset.P T, sel]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact hTM
        · exact hPTM
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M poset.P_mem)
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair α t ∧
          ∃ p ∈ ρ 3, ∃ z ∈ ρ 4, z = ZFSet.pair p t ∧ ZFSet.pair α z ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, T, poset.P, ZFSet.prod poset.P T, sel]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hTM
        · exact poset.P_mem
        · exact hPTM
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M hTM)
  have hfFunc : ZFSet.IsFunc (aleph1In M) poset.P f := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨z, hαz, hU⟩ := hSelFunc.2 α hα
    obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαz)).2
    refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hpP⟩, α, hα, p, hpP, rfl,
      t, htT, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩, fun p' hp' => ?_⟩
    obtain ⟨_, _, _, _, _, hpeq, t', _, z', _, rfl, hαz'⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    exact (ZFSet.pair_inj.mp (hU _ hαz')).1
  have hhFunc : ZFSet.IsFunc (aleph1In M) T h := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨z, hαz, hU⟩ := hSelFunc.2 α hα
    obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαz)).2
    refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩, α, hα, t, htT, rfl,
      p, hpP, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, _, hpeq, p', _, z', _, rfl, hαz'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    exact (ZFSet.pair_inj.mp (hU _ hαz')).2
  refine ⟨f, hfM, hfFunc, h, hhM, hhFunc, fun α hα => ?_⟩
  obtain ⟨z, hαz, _⟩ := hSelFunc.2 α hα
  obtain ⟨_, _, _, _, _, hpeq, p, hpP, t, htT, rfl, _, _, _, hG, _⟩ := ZFSet.mem_sep.mp hαz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
  have hαp : ZFSet.pair α p ∈ f := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hpP⟩,
    α, hα, p, hpP, rfl, t, htT, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩
  have hαt : ZFSet.pair α t ∈ h := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩,
    α, hα, t, htT, rfl, p, hpP, ZFSet.pair p t, ZFSet.pair_mem_prod.mpr ⟨hpP, htT⟩, rfl, hαz⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hαp,
    apply_eq_of_mem (isFunction_of_isFunc hhFunc) hαt]
  exact hG

/-- **Cohen Preservation of Binary Souslin Trees**: forcing with `Add(ω, κ)` (`κ ∈ M`) preserves
every ground-model normal binary Souslin tree `T ∈ M`. -/
theorem cohenPoset_preserves_binarySouslinTree (M : CTM.{u}) {κ T : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hTM : T ∈ M.carrier) (hST : IsBinarySouslinTreeIn M.carrier T) :
    let MG := (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
    IsBinarySouslinTreeIn MG T := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  obtain ⟨hLevels, hNe, hInit, hSplit, hNorm, hNoUnc⟩ := hST
  refine ⟨h1Eq.symm ▸ hLevels, hNe, hInit, hSplit, h1Eq.symm ▸ hNorm, ?_⟩
  intro A hAMG hAT hAnti
  by_contra hAUnc
  -- Get an injection `g : ω₁^{MG} ↪ A` in `MG` and a `poset`-name `σ ∈ M` for `g`.
  obtain ⟨g, hgMG, hgInj⟩ :=
    hasInjectionIn_aleph1_of_not_isCountableIn (M := MG) hAMG hAUnc
  obtain ⟨σ, hσM, hσName, rfl⟩ := hgMG
  -- Build the `ZFFormula` `φInj` for `(0 = ω₁, 1 = T, 2 = σ)` saying `σ` maps every `α ∈ ω₁` to
  -- some `t ∈ T` and maps distinct `α, β ∈ ω₁` to `⊆`-incomparable nodes of `T`.
  let φInj : ZFFormula :=
    (ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.bex 4 (ZFFormula.isPair 2 1 0)))).and
    (ZFFormula.ball 0 (ZFFormula.ball 1 (ZFFormula.ball 3 (ZFFormula.ball 4
      ((ZFFormula.bex 6 (ZFFormula.isPair 4 2 0)).imp
        ((ZFFormula.bex 6 (ZFFormula.isPair 3 1 0)).imp
          ((ZFFormula.eq 3 2).not.imp (ZFFormula.subset 1 0).not)))))))
  let ρ : ℕ → ZFSet.{u} := envCons (check poset.one (aleph1In M.carrier))
    (envCons (check poset.one T) (envCons σ (fun _ => ∅)))
  have hρM : ∀ i, ρ i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem aleph1In_mem
      | 1 => check_mem poset.one_mem hTM
      | 2 => hσM
      | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => isName_check poset.one_mem_P _
    | 2 => hσName | _ + 3 => isName_empty poset.P
  have hReal : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φInj (val H ∘ ρ) ↔
        (∀ α ∈ aleph1In M.carrier, ∃ t ∈ T, ZFSet.pair α t ∈ val H σ) ∧
        (∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ t₁ ∈ T, ∀ t₂ ∈ T,
          ZFSet.pair α t₁ ∈ val H σ → ZFSet.pair β t₂ ∈ val H σ → α ≠ β → ¬ (t₁ ⊆ t₂))) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have h1H : aleph1In M.carrier ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem (aleph1In_mem (M := M.carrier))
    have hTH : T ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem hTM
    have hσH : val H σ ∈ genericExtension M.carrier poset.P H := ⟨σ, hσM, hσName, rfl⟩
    dsimp only [φInj]
    rw [realize_and,
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using h1H),
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using h1H)]
    simp only [Function.comp_apply, ρ, envCons_zero, val_check hH.one_mem]
    refine and_congr (forall_congr' fun α => imp_congr_right fun hα => ?_)
      (forall_congr' fun α => imp_congr_right fun hα => ?_)
    · rw [realize_bex_of_transitive hTransH (by simpa [val_check hH.one_mem] using hTH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine exists_congr fun t => and_congr_right fun ht => ?_
      rw [realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      exact ⟨fun ⟨pr, hpr, hp⟩ => by
          have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
          simpa [envCons_zero, envCons_succ] using this ▸ hpr,
        fun hmem => ⟨ZFSet.pair α t, hmem,
          (ZFFormula.realize_isPair hTransH (hTransH hσH hmem)).mpr (by simp)⟩⟩
    · rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using h1H)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun β => imp_congr_right fun hβ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hTH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun t₁ => imp_congr_right fun ht₁ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hTH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun t₂ => imp_congr_right fun ht₂ => ?_
      rw [realize_imp, realize_imp, realize_imp, realize_not, realize_not, realize_eq,
        ZFFormula.realize_subset hTransH (hTransH hTH ht₁),
        realize_bex_of_transitive hTransH (by simpa using hσH),
        realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      have hPair1 : (∃ pr ∈ val H σ,
            Realize (genericExtension M.carrier poset.P H) (ZFFormula.isPair 4 2 0)
              (envCons pr (envCons t₂ (envCons t₁ (envCons β (envCons α
                (val H ∘ envCons (check poset.one (aleph1In M.carrier))
                  (envCons (check poset.one T) (envCons σ fun x => ∅))))))))) ↔
          ZFSet.pair α t₁ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa [envCons_zero, envCons_succ] using this ▸ hpr,
         fun hm => ⟨ZFSet.pair α t₁, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      have hPair2 : (∃ pr ∈ val H σ,
            Realize (genericExtension M.carrier poset.P H) (ZFFormula.isPair 3 1 0)
              (envCons pr (envCons t₂ (envCons t₁ (envCons β (envCons α
                (val H ∘ envCons (check poset.one (aleph1In M.carrier))
                  (envCons (check poset.one T) (envCons σ fun x => ∅))))))))) ↔
          ZFSet.pair β t₂ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa [envCons_zero, envCons_succ] using this ▸ hpr,
         fun hm => ⟨ZFSet.pair β t₂, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      simp only [hPair1, hPair2]
  have hRealG : Realize MG φInj (val G ∘ ρ) := (hReal G hG).mpr ⟨fun α hα => by
      obtain ⟨t, hαt, _⟩ := hgInj.1.2 α (h1Eq.symm ▸ hα)
      exact ⟨t, hAT (ZFSet.pair_mem_prod.mp (hgInj.1.1 hαt)).2, hαt⟩,
    fun α hα β hβ t₁ _ t₂ _ h1 h2 hne => by
      have ht₁A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h1)).2
      have ht₂A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h2)).2
      have htne : t₁ ≠ t₂ := fun h => hne (hgInj.2 α (h1Eq.symm ▸ hα) β (h1Eq.symm ▸ hβ) t₁
        ht₁A h1 (h ▸ h2))
      exact hAnti t₁ ht₁A t₂ ht₂A htne⟩
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φInj hρM hρN).mp hRealG
  -- Now work entirely in `M.carrier`!
  have : TransitiveModel M.carrier := M.model
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h1TM : ZFSet.prod (aleph1In M.carrier) T ∈ M.carrier :=
    TransitiveModel.prod_mem aleph1In_mem hTM
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset h1TM hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1TM (antichainsIn_mem poset)).mp hFFuns
  have hExPick : ∀ α ∈ aleph1In M.carrier, ∃ p ∈ poset.P, ∃ t ∈ T,
      ZFSet.pair p p₀ ∈ poset.le ∧
      ∃ q ∈ apply F (ZFSet.pair α t), ZFSet.pair p q ∈ poset.le := by
    intro α hα
    obtain ⟨H, hH, hp₀H⟩ := exists_generic M poset hp₀P
    have hRH := (hReal H hH).mp ((truth_lemma hH φInj hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨t, htT, hαtH⟩ := hRH.1 α hα
    obtain ⟨q, hqF, hqH⟩ :=
      (hFIff (ZFSet.pair α t) (ZFSet.pair_mem_prod.mpr ⟨hα, htT⟩) H hH).mp hαtH
    obtain ⟨p, hpH, hpp₀, hpq⟩ := hH.directed hp₀H hqH
    exact ⟨p, hH.subset hpH, t, htT, hpp₀, q, hqF, hpq⟩
  obtain ⟨f, hfM, hfFunc, h, hhM, hhFunc, hPickSpec⟩ :=
    cohenPoset_souslin_pick hκM hTM hFM hp₀M hFFunc hExPick
  obtain ⟨U, hUM, hUSub, hUUnc, hUCompat⟩ := cohenPoset_precaliber_aleph1 hκM hfM hfFunc
  let B := ran (restrict h U)
  have hBM : B ∈ M.carrier := ran_mem (restrict_mem hhM hUM)
  have hBSub : B ⊆ T := fun t ht => by
    obtain ⟨α, hαt⟩ := mem_ran.mp ht
    exact (ZFSet.pair_mem_prod.mp (hhFunc.1 (mem_restrict.mp hαt).1)).2
  -- Distinct `α, β ∈ U` have compatible `f(α), f(β) ≤ p₀`, forcing `¬ (h(α) ⊆ h(β))`!
  have hIncomp : ∀ α ∈ U, ∀ β ∈ U, α ≠ β → ¬ (apply h α ⊆ apply h β) := by
    intro α hαU β hβU hne
    obtain ⟨hαp₀, qα, hqαF, hαqα⟩ := hPickSpec α (hUSub hαU)
    obtain ⟨hβp₀, qβ, hqβF, hβqβ⟩ := hPickSpec β (hUSub hβU)
    obtain ⟨w, hwP, hwα, hwβ⟩ := hUCompat α hαU β hβU
    obtain ⟨H, hH, hwH⟩ := exists_generic M poset hwP
    have hfαH := hH.upward hwH (apply_mem_codomain hfFunc (hUSub hαU)) hwα
    have hfβH := hH.upward hwH (apply_mem_codomain hfFunc (hUSub hβU)) hwβ
    have hp₀H := hH.upward hfαH hp₀P hαp₀
    have hqαP : qα ∈ poset.P :=
      ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
        (ZFSet.pair_mem_prod.mpr ⟨hUSub hαU, apply_mem_codomain hhFunc (hUSub hαU)⟩))).2.1 hqαF
    have hqβP : qβ ∈ poset.P :=
      ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
        (ZFSet.pair_mem_prod.mpr ⟨hUSub hβU, apply_mem_codomain hhFunc (hUSub hβU)⟩))).2.1 hqβF
    have hqαH := hH.upward hfαH hqαP hαqα
    have hqβH := hH.upward hfβH hqβP hβqβ
    have hαtH := (hFIff _ (ZFSet.pair_mem_prod.mpr
      ⟨hUSub hαU, apply_mem_codomain hhFunc (hUSub hαU)⟩) H hH).mpr ⟨qα, hqαF, hqαH⟩
    have hβtH := (hFIff _ (ZFSet.pair_mem_prod.mpr
      ⟨hUSub hβU, apply_mem_codomain hhFunc (hUSub hβU)⟩) H hH).mpr ⟨qβ, hqβF, hqβH⟩
    exact ((hReal H hH).mp ((truth_lemma hH φInj hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)).2
      α (hUSub hαU) β (hUSub hβU) (apply h α) (apply_mem_codomain hhFunc (hUSub hαU))
      (apply h β) (apply_mem_codomain hhFunc (hUSub hβU)) hαtH hβtH hne
  have hBAnti : ∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ (s ⊆ t) := by
    intro s hs t ht hne
    obtain ⟨α, hαs⟩ := mem_ran.mp hs
    obtain ⟨β, hβt⟩ := mem_ran.mp ht
    obtain ⟨hs1, _, hαU, _, hp1⟩ := mem_restrict.mp hαs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨ht1, _, hβU, _, hp2⟩ := mem_restrict.mp hβt
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hsEq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) hs1
    have htEq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) ht1
    rw [← hsEq, ← htEq]
    exact hIncomp α hαU β hβU (fun hEq => hne (hsEq.symm.trans (hEq ▸ htEq)))
  have hUInjB : HasInjectionIn M.carrier U B := by
    refine ⟨restrict h U, restrict_mem hhM hUM, ⟨fun z hz => ?_, fun α hα => ?_⟩,
      fun α₁ hα₁ α₂ hα₂ t _ h1 h2 => ?_⟩
    · obtain ⟨_, α, hαU, t, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hαU, mem_ran.mpr ⟨α, hz⟩⟩
    · obtain ⟨t, hαt, hU⟩ := hhFunc.2 α (hUSub hα)
      exact ⟨t, mem_restrict.mpr ⟨hαt, α, hα, t, rfl⟩,
        fun t' ht' => hU t' (mem_restrict.mp ht').1⟩
    · by_contra hne
      have ht1 := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (mem_restrict.mp h1).1
      have ht2 := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (mem_restrict.mp h2).1
      exact hIncomp α₁ hα₁ α₂ hα₂ hne (by rw [ht1, ht2])
  exact hUUnc (isCountableIn_of_hasInjectionIn hUM hBM hUInjB (hNoUnc B hBM hBSub hBAnti))

/-- Coordinate support of a nice-name map `F : ω × ω → antichainsIn M (Add(ω, κ))` is countable. -/
private theorem cohenPoset_nice_support_prod_countable {κ F : ZFSet.{u}} (hκM : κ ∈ M)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun α => ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      ∃ p ∈ apply F pr, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
    I ∈ M ∧ IsCountableIn M I := by
  let poset := cohenPoset M κ hκM
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hWW (antichainsIn_mem poset)).mp hFFuns
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hRanCnt : IsCountableIn M (ran F) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hFM) hWW ⟨F, hFM, ⟨fun z hz => by
        obtain ⟨x, hx, A, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, hFFunc.2⟩,
      fun A hA => let ⟨x, hxA⟩ := mem_ran.mp hA
        ⟨x, (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).1, hxA⟩⟩ hasInjectionIn_omega_prod_omega
  have hUCnt : IsCountableIn M U := isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanCnt
    fun A hA => by
      obtain ⟨x, hxA⟩ := mem_ran.mp hA
      have hAP := (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2
      obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAP
      exact cohenPoset_hasCCC hκM A hAM hAnti
  have hUSubP : U ⊆ poset.P := fun p hp => by
    obtain ⟨A, hA, hpA⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨x, hxA⟩ := mem_ran.mp hA
    exact ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2).2.1 hpA
  -- `D = ⋃_{p ∈ U} dom p` is a countable union of finite sets, hence countable; `I` is a
  -- surjective image of `D` (projection onto first coordinate).
  let D := ZFSet.sep (fun u => ∃ p ∈ U, u ∈ dom p) (ZFSet.prod κ ZFSet.omega)
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ρ 0 ∈ dom p) :=
      PureDelta0.bex 1 (PureDelta0.mem_dom 1 0)
    have hD1 := hRaw.toDefinable1 (M := M) [U] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hUM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hκM hW)
  let domF := ZFSet.sep (fun pr => ∃ p ∈ U, ∃ d ∈ TransitiveModel.powersetIn M D,
      pr = ZFSet.pair p d ∧ (∀ u ∈ d, u ∈ dom p) ∧ (∀ u ∈ dom p, u ∈ d))
    (ZFSet.prod U (TransitiveModel.powersetIn M D))
  have hDomFM : domF ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair p d ∧
          (∀ u ∈ d, u ∈ dom p) ∧ (∀ u ∈ dom p, u ∈ d)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
         (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, TransitiveModel.powersetIn M D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hUM
      · exact TransitiveModel.powersetIn_mem hDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hUM (TransitiveModel.powersetIn_mem hDM))
  have hDomFFunc : ZFSet.IsFunc U (ran domF) domF := by
    refine ⟨fun z hz => ?_, fun p hp => ?_⟩
    · obtain ⟨p, hp, d, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩
    · obtain ⟨hpM, hpSub, _, _⟩ := (mem_cohenPoset_P hκM).mp (hUSubP hp)
      have hdP : dom p ∈ TransitiveModel.powersetIn M D :=
        (TransitiveModel.mem_powersetIn hDM).mpr ⟨dom_mem hpM, fun u hu =>
          let ⟨y, huy⟩ := mem_dom.mp hu
          ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hpSub huy)).1, p, hp, hu⟩⟩
      refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdP⟩, p, hp, dom p, hdP,
        rfl, fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', h1, h2⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact ZFSet.ext fun u => ⟨h1 u, h2 u⟩
  have hDCnt : IsCountableIn M D := by
    have hDEq : D = ZFSet.sUnion (ran domF) := by
      ext u; rw [ZFSet.mem_sUnion]; constructor
      · intro hu
        obtain ⟨_, p, hp, hup⟩ := ZFSet.mem_sep.mp hu
        obtain ⟨d, hpd, _⟩ := hDomFFunc.2 p hp
        obtain ⟨_, _, _, _, _, hp', _, h2⟩ := ZFSet.mem_sep.mp hpd
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact ⟨d, mem_ran.mpr ⟨p, hpd⟩, h2 u hup⟩
      · rintro ⟨d, hd, hud⟩
        obtain ⟨p, hpd⟩ := mem_ran.mp hd
        have hdP := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hpd).1).2
        exact ((TransitiveModel.mem_powersetIn hDM).mp hdP).2 hud
    rw [hDEq]
    have hRanDomCnt : IsCountableIn M (ran domF) :=
      isCountableIn_of_hasSurjectionIn (ran_mem hDomFM) hUM ⟨domF, hDomFM, hDomFFunc, fun d hd =>
        let ⟨p, hpd⟩ := mem_ran.mp hd
        ⟨p, (ZFSet.pair_mem_prod.mp (hDomFFunc.1 hpd)).1, hpd⟩⟩ hUCnt
    exact isCountableIn_sUnion_of_isCountableIn (ran_mem hDomFM) hRanDomCnt fun d hd => by
      obtain ⟨p, hpd⟩ := mem_ran.mp hd
      obtain ⟨_, _, hpU, _, _, hp', h1, h2⟩ := ZFSet.mem_sep.mp hpd
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      have hdEq : d = dom p := ZFSet.ext fun u => ⟨h1 u, h2 u⟩
      exact hdEq ▸ isCountableIn_of_isFiniteIn (dom_mem (hTrans hUM hpU))
        ((mem_cohenPoset_P hκM).mp (hUSubP hpU)).2.2.2
  let I := ZFSet.sep (fun α => ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ p ∈ apply F pr, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  have hIEq : I = ZFSet.sep (fun α => ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair α m ∈ D) κ := by
    ext α; simp only [I, ZFSet.mem_sep]
    refine and_congr_right fun hακ => ⟨?_, ?_⟩
    · rintro ⟨pr, hpr, p, hpF, m, hmW, b, _, hmem⟩
      have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hpr)
      exact ⟨m, hmW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hακ, hmW⟩, p,
        ZFSet.mem_sUnion.mpr ⟨apply F pr, mem_ran.mpr ⟨pr, hPairF⟩, hpF⟩, mem_dom.mpr ⟨b, hmem⟩⟩⟩
    · rintro ⟨m, hmW, huD⟩
      obtain ⟨_, p, hpU, hup⟩ := ZFSet.mem_sep.mp huD
      obtain ⟨b, hbmem⟩ := mem_dom.mp hup
      have hb2 := (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hκM).mp (hUSubP hpU)).2.1 hbmem)).2
      obtain ⟨A, hA, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨pr, hprA⟩ := mem_ran.mp hA
      have hpr := (ZFSet.pair_mem_prod.mp (hFFunc.1 hprA)).1
      have hAEq : apply F pr = A := apply_eq_of_mem (isFunction_of_isFunc hFFunc) hprA
      exact ⟨pr, hpr, p, hAEq.symm ▸ hpA, m, hmW, b, hb2, hbmem⟩
  have hIM : I ∈ M := by
    rw [hIEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ m ∈ ρ 1, ZFSet.pair (ρ 0) m ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hκM
  -- Project `D ↠ I` via `(α, m) ↦ α`.
  let proj := ZFSet.sep (fun z => ∃ u ∈ D, ∃ α ∈ I, z = ZFSet.pair u α ∧
      ∃ m ∈ ZFSet.omega.{u}, u = ZFSet.pair α m) (ZFSet.prod D I)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair u α ∧ ∃ m ∈ ρ 3, u = ZFSet.pair α m) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [D, I, ZFSet.omega] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDM hIM)
  have hSurj : HasSurjectionIn M D I := by
    refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun α hα => ?_⟩
    · obtain ⟨α, hακ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hu).1
      have hαI : α ∈ I := by rw [hIEq]; exact ZFSet.mem_sep.mpr ⟨hακ, m, hmW, hu⟩
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hαI⟩,
        ZFSet.pair α m, hu, α, hαI, rfl, m, hmW, rfl⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, m', _, hpeq⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (ZFSet.pair_inj.mp hpeq).1.symm
    · rw [hIEq] at hα
      obtain ⟨_, m, hmW, huD⟩ := ZFSet.mem_sep.mp hα
      exact ⟨ZFSet.pair α m, huD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hIEq.symm ▸ hα⟩,
        ZFSet.pair α m, huD, α, hIEq.symm ▸ hα, rfl, m, hmW, rfl⟩⟩
  exact ⟨hIM, isCountableIn_of_hasSurjectionIn hIM hDM hSurj hDCnt⟩

/-- Diagonalization over a grid `h : (ω × ω) → ω` in `M`: produces `f ∈ omegaFunsIn M` such that
`apply h (m, n) ∈ apply f n` whenever `m ⊆ n`. -/
private theorem exists_diag_above_grid {h : ZFSet.{u}} (hhM : h ∈ M)
    (hhFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} h) :
    ∃ f ∈ omegaFunsIn M, ∀ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n →
      apply h (ZFSet.pair m n) ∈ apply f n := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
      pr = ZFSet.pair n y ∧
      (∀ m ∈ ZFSet.omega.{u}, m ⊆ n →
        ∀ k ∈ ZFSet.omega.{u}, (∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mn = ZFSet.pair m n ∧ ZFSet.pair mn k ∈ h) → k ∈ y) ∧
      (∀ y' ∈ y, ∃ m ∈ ZFSet.omega.{u}, m ⊆ n ∧
        ∃ k ∈ ZFSet.omega.{u}, (∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mn = ZFSet.pair m n ∧ ZFSet.pair mn k ∈ h) ∧ y' ⊆ k))
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ y ∈ ρ 1, ρ 0 = ZFSet.pair n y ∧
          (∀ m ∈ ρ 1, m ⊆ n → ∀ k ∈ ρ 1,
            (∃ mn ∈ ρ 2, mn = ZFSet.pair m n ∧ ZFSet.pair mn k ∈ ρ 3) → k ∈ y) ∧
          (∀ y' ∈ y, ∃ m ∈ ρ 1, m ⊆ n ∧ ∃ k ∈ ρ 1,
            (∃ mn ∈ ρ 2, mn = ZFSet.pair m n ∧ ZFSet.pair mn k ∈ ρ 3) ∧ y' ⊆ k)) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 3 ((PureDelta0.subset 0 2).imp (PureDelta0.ball 4
          ((PureDelta0.bex 6 ((PureDelta0.isPair 2 4 0).and (PureDelta0.pair_mem 0 1 8))).imp
            (PureDelta0.mem 0 2))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 4 ((PureDelta0.subset 0 3).and (PureDelta0.bex 5
          ((PureDelta0.bex 7 ((PureDelta0.isPair 2 5 0).and (PureDelta0.pair_mem 0 1 9))).and
            (PureDelta0.subset 2 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, ZFSet.prod ZFSet.omega ZFSet.omega, h]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hWW
  have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hn
    have hMax : ∀ j : ℕ, ∃ mStar : ℕ, mStar ≤ j ∧ ∀ m : ℕ, m ≤ j →
        apply h (ZFSet.pair (zfNat m) (zfNat N)) ⊆
        apply h (ZFSet.pair (zfNat mStar) (zfNat N)) := by
      intro j; induction j with
      | zero => exact ⟨0, le_rfl, fun m hm => by rw [Nat.le_zero.mp hm]⟩
      | succ j ih =>
        obtain ⟨ms, hms, hAll⟩ := ih
        have h1 : apply h (ZFSet.pair (zfNat ms) (zfNat N)) ∈ ZFSet.omega :=
          apply_mem_codomain hhFunc
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ms, zfNat_mem_omega N⟩)
        have h2 : apply h (ZFSet.pair (zfNat (j + 1)) (zfNat N)) ∈ ZFSet.omega :=
          apply_mem_codomain hhFunc
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega (j + 1), zfNat_mem_omega N⟩)
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem h1)
            (isOrdinal_omega.mem h2) with hlt | heq | hgt
        · refine ⟨j + 1, le_rfl, fun m hm => ?_⟩
          rcases Nat.lt_or_eq_of_le hm with hltm | rfl
          · exact fun z hz => (isOrdinal_omega.mem h2).isTransitive _ hlt (hAll m (by omega) hz)
          · exact fun _ hz => hz
        · refine ⟨ms, by omega, fun m hm => ?_⟩
          rcases Nat.lt_or_eq_of_le hm with hltm | rfl
          · exact hAll m (by omega)
          · exact fun _ hz => heq ▸ hz
        · refine ⟨ms, by omega, fun m hm => ?_⟩
          rcases Nat.lt_or_eq_of_le hm with hltm | rfl
          · exact hAll m (by omega)
          · exact fun z hz => (isOrdinal_omega.mem h1).isTransitive _ hgt hz
    obtain ⟨ms, hms, hmsMax⟩ := hMax N
    let kStar := apply h (ZFSet.pair (zfNat ms) (zfNat N))
    have hkStarW : kStar ∈ ZFSet.omega :=
      apply_mem_codomain hhFunc (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ms, zfNat_mem_omega N⟩)
    let y := insert kStar kStar
    have hyW : y ∈ ZFSet.omega := ZFSet.omega_succ hkStarW
    have hmsSub : zfNat.{u} ms ⊆ zfNat.{u} N := fun z hz => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega ms) hz)
      exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hz) hms)
    have hPairStar := pair_apply_mem (isFunction_of_isFunc hhFunc)
      ((dom_eq_of_isFunc hhFunc).symm ▸
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ms, zfNat_mem_omega N⟩)
    have hyCond1 : ∀ m ∈ ZFSet.omega.{u}, m ⊆ zfNat N → ∀ k ∈ ZFSet.omega.{u},
        (∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mn = ZFSet.pair m (zfNat N) ∧ ZFSet.pair mn k ∈ h) → k ∈ y := by
      rintro m hmW hmsub k hkW ⟨_, _, rfl, hmk⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hmW
      have hjle : j ≤ N := by
        by_contra hgt
        exact ZFSet.mem_irrefl _ (hmsub (zfNat_mem_iff.mpr (by omega : N < j)))
      have hkEq : k = apply h (ZFSet.pair (zfNat j) (zfNat N)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hhFunc) hmk).symm
      have hsub : k ⊆ kStar := hkEq ▸ hmsMax j hjle
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hkW)
          (isOrdinal_omega.mem hkStarW) with hlt | rfl | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact ZFSet.mem_insert _ _
      · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
    have hyCond2 : ∀ y' ∈ y, ∃ m ∈ ZFSet.omega.{u}, m ⊆ zfNat N ∧ ∃ k ∈ ZFSet.omega.{u},
        (∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mn = ZFSet.pair m (zfNat N) ∧ ZFSet.pair mn k ∈ h) ∧ y' ⊆ k := by
      intro y' hy'
      refine ⟨zfNat ms, zfNat_mem_omega ms, hmsSub, kStar, hkStarW,
        ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ms, zfNat_mem_omega N⟩, rfl, hPairStar⟩, ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy' with rfl | hlt
      · exact fun _ h => h
      · exact (isOrdinal_omega.mem hkStarW).isTransitive _ hlt
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega N, hyW⟩,
      zfNat N, zfNat_mem_omega N, y, hyW, rfl, hyCond1, hyCond2⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, _, hy'W, hp, hc1, hc2⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hy'W)
        (isOrdinal_omega.mem hyW) with hlt | heq | hgt
    · obtain ⟨m, hmW, hmsub, k, hkW, hmk, hsub⟩ := hyCond2 y' hlt
      exact (ZFSet.mem_irrefl _ (hsub (hc1 m hmW hmsub k hkW hmk))).elim
    · exact heq
    · obtain ⟨m, hmW, hmsub, k, hkW, hmk, hsub⟩ := hc2 y hgt
      exact (ZFSet.mem_irrefl _ (hsub (hyCond1 m hmW hmsub k hkW hmk))).elim
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hfM, hfFunc⟩, fun m hmW n hnW hmn => ?_⟩
  obtain ⟨y, hny, _⟩ := hfFunc.2 n hnW
  obtain ⟨_, _, _, _, _, hpf, hc1, _⟩ := ZFSet.mem_sep.mp hny
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpf
  rw [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hny]
  have hPairh := pair_apply_mem (isFunction_of_isFunc hhFunc)
    ((dom_eq_of_isFunc hhFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hmW, hnW⟩)
  exact hc1 m hmW hmn _ (apply_mem_codomain hhFunc (ZFSet.pair_mem_prod.mpr ⟨hmW, hnW⟩))
    ⟨_, ZFSet.pair_mem_prod.mpr ⟨hmW, hnW⟩, rfl, hPairh⟩

/-- Ground-model diagonal function `f ∈ omegaFunsIn M` for Cohen preservation of `𝔟 = ℵ₁`:
given countable `I ⊆ κ` and `F : (ω × ω) → antichainsIn M (Add(ω, κ))`, there exists
`f ∈ omegaFunsIn M` such that for every `r ∈ (Add(ω, I)).P` there is `m₀ ∈ ω` such that for all
`n ∈ ω` with `m₀ ⊆ n`, if `∃ k ∈ ω, ∃ u ∈ apply F (n, k), Compat r u`, then there is
`k ∈ apply f n` and `u ∈ apply F (n, k)` with `Compat r u`. -/
private theorem cohenPoset_bounding_diag_exists {κ I F : ZFSet.{u}}
    (hκM : κ ∈ M) (hIM : I ∈ M) (hICnt : IsCountableIn M I)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (cohenPoset M κ hκM))) :
    ∃ f ∈ omegaFunsIn M, ∀ r ∈ (cohenPoset M I hIM).P, ∃ m₀ ∈ ZFSet.omega.{u},
      ∀ n ∈ ZFSet.omega.{u}, m₀ ⊆ n →
        (∃ k ∈ ZFSet.omega.{u}, ∃ u ∈ apply F (ZFSet.pair n k),
          (cohenPoset M κ hκM).Compat r u) →
        ∃ k ∈ apply f n, ∃ u ∈ apply F (ZFSet.pair n k),
          (cohenPoset M κ hκM).Compat r u := by
  let poset := cohenPoset M κ hκM
  let posI := cohenPoset M I hIM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hWW (antichainsIn_mem poset)).mp hFFuns
  have hPICnt : IsCountableIn M posI.P := isCountableIn_cohenPoset_of_isCountableIn hIM hICnt
  obtain ⟨e, heFuns, heRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn posI.P_mem posI.P_mem (fun _ h => h) hPICnt posI.one_mem_P
  obtain ⟨heM, heFunc⟩ := (TransitiveModel.mem_funsIn hW posI.P_mem).mp heFuns
  -- `Hit m n k` means `∃ u ∈ apply F (n, k), poset.Compat (apply e m) u`.
  let Hit (m n k : ZFSet.{u}) : Prop :=
    ∃ u ∈ apply F (ZFSet.pair n k), poset.Compat (apply e m) u
  have hHitIff : ∀ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      Hit m n k ↔ ∃ r ∈ posI.P, ZFSet.pair m r ∈ e ∧
        ∃ A ∈ ran F, (∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          pr = ZFSet.pair n k ∧ ZFSet.pair pr A ∈ F) ∧
        ∃ u ∈ A, ∃ w ∈ poset.P, ZFSet.pair w r ∈ poset.le ∧ ZFSet.pair w u ∈ poset.le := by
    intro m hm n hn k hk
    have hme := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hm)
    have hnk : ZFSet.pair n k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
    have hnkF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hnk)
    constructor
    · rintro ⟨u, hu, w, hwP, hwr, hwu⟩
      exact ⟨apply e m, apply_mem_codomain heFunc hm, hme,
        apply F (ZFSet.pair n k), mem_ran.mpr ⟨_, hnkF⟩,
        ⟨_, hnk, rfl, hnkF⟩, u, hu, w, hwP, hwr, hwu⟩
    · rintro ⟨r, _, hmr, A, _, ⟨_, _, rfl, hprA⟩, u, hu, w, hwP, hwr, hwu⟩
      have hrEq : r = apply e m := (apply_eq_of_mem (isFunction_of_isFunc heFunc) hmr).symm
      have hAEq : A = apply F (ZFSet.pair n k) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hprA).symm
      exact ⟨u, hAEq ▸ hu, w, hwP, hrEq ▸ hwr, hwu⟩
  -- `h(m, n)` = least `k ∈ ω` with `Hit m n k`, or `0` if none exists.
  let h := ZFSet.sep (fun pr => ∃ mn ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, pr = ZFSet.pair mn k ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
        mn = ZFSet.pair m n ∧
        ((Hit m n k ∧ ∀ k' ∈ k, ¬ Hit m n k') ∨ (k = ∅ ∧ ∀ k' ∈ ZFSet.omega.{u}, ¬ Hit m n k')))
    (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u})
  have hhM : h ∈ M := by
    let hitRaw (im in_ ik iPI ie iF iWW iP ile : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ r ∈ ρ iPI, ZFSet.pair (ρ im) r ∈ ρ ie ∧ ∃ A ∈ ran (ρ iF),
          (∃ pr ∈ ρ iWW, pr = ZFSet.pair (ρ in_) (ρ ik) ∧ ZFSet.pair pr A ∈ ρ iF) ∧
          ∃ u ∈ A, ∃ w ∈ ρ iP, ZFSet.pair w r ∈ ρ ile ∧ ZFSet.pair w u ∈ ρ ile) :=
      PureDelta0.bex iPI ((PureDelta0.pair_mem (im + 1) 0 (ie + 1)).and
        (PureDelta0.bex_ran (iF + 1)
          ((PureDelta0.bex (iWW + 2) ((PureDelta0.isPair (in_ + 3) (ik + 3) 0).and
            (PureDelta0.pair_mem 0 1 (iF + 3)))).and
           (PureDelta0.bex 0 (PureDelta0.bex (iP + 3)
             ((PureDelta0.pair_mem 0 3 (ile + 4)).and (PureDelta0.pair_mem 0 1 (ile + 4))))))))
    -- Env: `0=pr, 1=ω×ω, 2=ω, 3=posI.P, 4=e, 5=F, 6=poset.P, 7=poset.le`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ mn ∈ ρ 1, ∃ k ∈ ρ 2, ρ 0 = ZFSet.pair mn k ∧ ∃ m ∈ ρ 2, ∃ n ∈ ρ 2,
          mn = ZFSet.pair m n ∧
          (((∃ r ∈ ρ 3, ZFSet.pair m r ∈ ρ 4 ∧ ∃ A ∈ ran (ρ 5),
              (∃ pr ∈ ρ 1, pr = ZFSet.pair n k ∧ ZFSet.pair pr A ∈ ρ 5) ∧
              ∃ u ∈ A, ∃ w ∈ ρ 6, ZFSet.pair w r ∈ ρ 7 ∧ ZFSet.pair w u ∈ ρ 7) ∧
            ∀ k' ∈ k, ¬ (∃ r ∈ ρ 3, ZFSet.pair m r ∈ ρ 4 ∧ ∃ A ∈ ran (ρ 5),
              (∃ pr ∈ ρ 1, pr = ZFSet.pair n k' ∧ ZFSet.pair pr A ∈ ρ 5) ∧
              ∃ u ∈ A, ∃ w ∈ ρ 6, ZFSet.pair w r ∈ ρ 7 ∧ ZFSet.pair w u ∈ ρ 7)) ∨
           (k = ∅ ∧ ∀ k' ∈ ρ 2, ¬ (∃ r ∈ ρ 3, ZFSet.pair m r ∈ ρ 4 ∧ ∃ A ∈ ran (ρ 5),
              (∃ pr ∈ ρ 1, pr = ZFSet.pair n k' ∧ ZFSet.pair pr A ∈ ρ 5) ∧
              ∃ u ∈ A, ∃ w ∈ ρ 6, ZFSet.pair w r ∈ ρ 7 ∧ ZFSet.pair w u ∈ ρ 7)))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (((hitRaw 1 0 2 7 8 9 5 10 11).and
            (PureDelta0.ball 2 (hitRaw 2 1 0 8 9 10 6 11 12).not)).or
           ((PureDelta0.isEmpty 2).and
            (PureDelta0.ball 6 (hitRaw 2 1 0 8 9 10 6 11 12).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod ZFSet.omega ZFSet.omega, ZFSet.omega, posI.P, e, F, poset.P, poset.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hWW
        · exact hW
        · exact posI.P_mem
        · exact heM
        · exact hFM
        · exact poset.P_mem
        · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun mn => and_congr_right fun _ => exists_congr fun k =>
        and_congr_right fun hk => and_congr_right fun _ => exists_congr fun m =>
        and_congr_right fun hm => exists_congr fun n => and_congr_right fun hn =>
        and_congr_right fun _ => or_congr
          (and_congr (hHitIff m hm n hn k hk).symm (forall_congr' fun k' =>
            imp_congr_right fun hk' => not_congr
              (hHitIff m hm n hn k' (isOrdinal_omega.isTransitive _ hk hk')).symm))
          (and_congr_right fun _ => forall_congr' fun k' =>
            imp_congr_right fun hk' => not_congr (hHitIff m hm n hn k' hk').symm))
      (TransitiveModel.prod_mem hWW hW)
  have hhFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} h := by
    refine ⟨ZFSet.sep_subset, fun mn hmn => ?_⟩
    obtain ⟨m, hm, n, hn, rfl⟩ := ZFSet.mem_prod.mp hmn
    by_cases hex : ∃ k ∈ ZFSet.omega.{u}, Hit m n k
    · obtain ⟨k₀, hk₀, hHit₀⟩ := hex
      let S : Set Ordinal.{u} := { rk | ∃ k ∈ ZFSet.omega.{u}, rk = k.rank ∧ Hit m n k }
      obtain ⟨k, hk, hkrk, hHit⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨k₀.rank, k₀, hk₀, rfl, hHit₀⟩
      have hMin : ∀ k' ∈ k, ¬ Hit m n k' := fun k' hk' hHit' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨k', isOrdinal_omega.isTransitive _ hk hk', rfl, hHit'⟩
          (hkrk ▸ ZFSet.rank_lt_of_mem hk')
      refine ⟨k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmn, hk⟩, ZFSet.pair m n, hmn, k, hk,
        rfl, m, hm, n, hn, rfl, Or.inl ⟨hHit, hMin⟩⟩, fun k' hk' => ?_⟩
      obtain ⟨_, _, _, _, hk'W, hp, _, _, _, _, hp2, hdisj⟩ := ZFSet.mem_sep.mp hk'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases hdisj with ⟨hHit', hMin'⟩ | ⟨_, hNo⟩
      · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk'W)
            (isOrdinal_omega.mem hk) with hlt | heq | hgt
        · exact (hMin k' hlt hHit').elim
        · exact heq
        · exact (hMin' k hgt hHit).elim
      · exact (hNo k hk hHit).elim
    · push Not at hex
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmn, ZFSet.omega_zero⟩,
        ZFSet.pair m n, hmn, ∅, ZFSet.omega_zero, rfl, m, hm, n, hn, rfl, Or.inr ⟨rfl, hex⟩⟩,
        fun k' hk' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, _, _, _, _, hp2, hdisj⟩ := ZFSet.mem_sep.mp hk'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases hdisj with ⟨hHit', _⟩ | ⟨rfl, _⟩
      · exact (hex k' (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hk').1).2 hHit').elim
      · rfl
  obtain ⟨f, hfIn, hfAbove⟩ := exists_diag_above_grid hhM hhFunc
  refine ⟨f, hfIn, fun r hrP => ?_⟩
  obtain ⟨m₀, hm₀r⟩ := mem_ran.mp (heRan.symm ▸ hrP)
  have hm₀W : m₀ ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (heFunc.1 hm₀r)).1
  refine ⟨m₀, hm₀W, fun n hnW hm₀n ⟨k₀, hk₀W, u₀, hu₀, hComp₀⟩ => ?_⟩
  have hHit₀ : Hit m₀ n k₀ := by
    dsimp only [Hit]
    rw [apply_eq_of_mem (isFunction_of_isFunc heFunc) hm₀r]; exact ⟨u₀, hu₀, hComp₀⟩
  obtain ⟨k, hmnk, _⟩ := hhFunc.2 (ZFSet.pair m₀ n) (ZFSet.pair_mem_prod.mpr ⟨hm₀W, hnW⟩)
  obtain ⟨_, _, _, _, _, hp, _, _, _, _, hp2, hdisj⟩ := ZFSet.mem_sep.mp hmnk
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  rcases hdisj with ⟨hHitk, _⟩ | ⟨_, hNo⟩
  · have hkf : k ∈ apply f n := by
      rw [← apply_eq_of_mem (isFunction_of_isFunc hhFunc) hmnk]
      exact hfAbove m₀ hm₀W n hnW hm₀n
    dsimp only [Hit] at hHitk
    rw [apply_eq_of_mem (isFunction_of_isFunc heFunc) hm₀r] at hHitk
    exact ⟨k, hkf, hHitk⟩
  · exact (hNo k₀ hk₀W hHit₀).elim

/-- Restricting a condition `q ∈ (Add(ω, κ)).P` to coordinates `I ⊆ κ` yields a condition in both
`(Add(ω, I)).P` and `(Add(ω, κ)).P`. -/
private theorem cohenPoset_restrict_coord_mem {κ I q : ZFSet.{u}}
    (hκM : κ ∈ M) (hIM : I ∈ M) (hqP : q ∈ (cohenPoset M κ hκM).P) :
    let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair α' m) b) q
    r ∈ (cohenPoset M I hIM).P ∧ r ∈ (cohenPoset M κ hκM).P := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_cohenPoset_P hκM).mp hqP
  let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    z = ZFSet.pair (ZFSet.pair α' m) b) q
  have hrM : r ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α' ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair α' m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hqM
  have hrFn : IsFunction r := ⟨fun z hz => hqFn.1 z (ZFSet.sep_subset hz),
    fun x y₁ y₂ h1 h2 => hqFn.2 x y₁ y₂ (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩
  have hrFin : IsFiniteIn M (dom r) := isFiniteIn_of_subset (dom_mem hrM) (dom_mem hqM)
    (fun x hx => let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, ZFSet.sep_subset hxy⟩) hqFin
  exact ⟨(mem_cohenPoset_P hIM).mpr ⟨hrM, fun z hz => by
      obtain ⟨_, α', hα', m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα', hm⟩, hb⟩, hrFn, hrFin⟩,
    (mem_cohenPoset_P hκM).mpr ⟨hrM, fun z hz => hqSub (ZFSet.sep_subset hz), hrFn, hrFin⟩⟩

/-- **Cohen Preservation of `𝔟 = ℵ₁`**: over any `M ⊨ CH`, forcing with `Add(ω, κ)` (`κ ∈ M`)
preserves `omegaFunsIn M` as an unbounded family of size `ℵ₁`, so `BoundingNumberEqAleph1In MG`. -/
theorem cohenPoset_preserves_boundingNumberEqAleph1 (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    BoundingNumberEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  -- In `M.carrier`, `omegaFunsIn M.carrier ↪ 𝒫^M(ω × ω) ↪ 𝒫^M(ω) ↪ ω₁^M`.
  obtain ⟨eF, heFM, heFInj, hOFM⟩ :
      ∃ eF ∈ M.carrier, IsInjection (omegaFunsIn M.carrier) (aleph1In M.carrier) eF ∧
        omegaFunsIn M.carrier ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have hWW := TransitiveModel.prod_mem hW hW
    have hSub : omegaFunsIn M.carrier ⊆
        TransitiveModel.powersetIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) := fun f hf =>
      let ⟨hfM, hfF⟩ := mem_omegaFunsIn.mp hf
      (TransitiveModel.mem_powersetIn hWW).mpr ⟨hfM, hfF.1⟩
    obtain ⟨eF, heFM, heFInj⟩ := hasInjectionIn_trans omegaFunsIn_mem
      (TransitiveModel.powersetIn_mem hWW) aleph1In_mem
      (hasInjectionIn_of_subset omegaFunsIn_mem hSub)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hWW)
        (TransitiveModel.powersetIn_mem hW) aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega) hCH)
    exact ⟨eF, heFM, heFInj, omegaFunsIn_mem⟩
  have hOFSubMG : omegaFunsIn M.carrier ⊆ omegaFunsIn MG := fun f hf => by
    have : TransitiveModel M.carrier := M.model
    have : TransitiveModel MG := (M.extend poset hG).model
    obtain ⟨hfM, hfF⟩ := mem_omegaFunsIn.mp hf
    exact mem_omegaFunsIn.mpr ⟨subset_genericExtension poset hG.one_mem hfM, hfF⟩
  refine ⟨omegaFunsIn M.carrier, subset_genericExtension poset hG.one_mem hOFM,
    ⟨eF, subset_genericExtension poset hG.one_mem heFM, by rw [h1Eq]; exact heFInj⟩,
    hOFSubMG, fun g hg => ?_⟩
  -- For any `g ∈ omegaFunsIn MG`, find a name `τ`, nice-name map `F`, countable support `I`, and
  -- diagonal function `f ∈ omegaFunsIn M` with `¬ EventuallyLe f g`!
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact (mem_omegaFunsIn.mp hg).2
  have hgMG : g ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact (mem_omegaFunsIn.mp hg).1
  obtain ⟨τ, hτM, hτName, rfl⟩ := hgMG
  let φFunc : ZFFormula := ZFFormula.isFunc 0 0 1
  let ρFunc : ℕ → ZFSet.{u} := envCons (check poset.one ZFSet.omega.{u}) (envCons τ (fun _ => ∅))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem TransitiveModel.omega_mem
      | 1 => hτM
      | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealFunc : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φFunc (val H ∘ ρFunc) ↔
        ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} (val H τ)) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hWH : ZFSet.omega.{u} ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem (TransitiveModel.omega_mem (M := M.carrier))
    have hτH : val H τ ∈ genericExtension M.carrier poset.P H := ⟨τ, hτM, hτName, rfl⟩
    dsimp only [φFunc]
    rw [ZFFormula.realize_isFunc hTransH (by simpa [ρFunc, val_check hH.one_mem] using hWH)
      (by simpa [ρFunc, val_check hH.one_mem] using hWH) (by simpa [ρFunc] using hτH)]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hH.one_mem]
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φFunc hρM hρN).mp ((hRealFunc G hG).mpr hgFunc)
  -- Switch to `M.carrier` to build `F`, `I`, and `f ∈ omegaFunsIn M.carrier`.
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h2M : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset hWW hτM hτName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hWW (antichainsIn_mem poset)).mp hFFuns
  let I := ZFSet.sep (fun α => ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ p ∈ apply F pr, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  obtain ⟨hIM, hICnt⟩ := cohenPoset_nice_support_prod_countable (M := M.carrier) hκM hFFuns
  obtain ⟨f, hfIn, hfDiag⟩ := cohenPoset_bounding_diag_exists (M := M.carrier) hκM hIM hICnt hFFuns
  obtain ⟨hfM, hfFunc⟩ := mem_omegaFunsIn.mp hfIn
  refine ⟨f, hfIn, fun ⟨N, hNW, hLe⟩ => ?_⟩
  -- Show `D_N = { w ∈ poset.P | ∃ n ≥ N, ∃ k ∈ f(n), ∃ u ∈ F(n, k), w ≤ u }` is dense below `p₀`!
  let Q (w : ZFSet.{u}) : Prop :=
    ∃ n ∈ ZFSet.omega.{u}, N ⊆ n ∧ ∃ y ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ f ∧
      ∃ k ∈ y, ∃ A ∈ ran F, (∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        pr = ZFSet.pair n k ∧ ZFSet.pair pr A ∈ F) ∧ ∃ u ∈ A, ZFSet.pair w u ∈ poset.le
  have hQDef : Definable1 M.carrier Q := by
    -- Env: `0=w, 1=ω, 2=N, 3=f, 4=F, 5=ω×ω, 6=le`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 2 ⊆ n ∧ ∃ y ∈ ρ 1, ZFSet.pair n y ∈ ρ 3 ∧
          ∃ k ∈ y, ∃ A ∈ ran (ρ 4), (∃ pr ∈ ρ 5, pr = ZFSet.pair n k ∧ ZFSet.pair pr A ∈ ρ 4) ∧
          ∃ u ∈ A, ZFSet.pair (ρ 0) u ∈ ρ 6) :=
      PureDelta0.bex 1 ((PureDelta0.subset 3 0).and (PureDelta0.bex 2
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex 0 (PureDelta0.bex_ran 7 ((PureDelta0.bex 9
          ((PureDelta0.isPair 4 2 0).and (PureDelta0.pair_mem 0 1 9))).and
          (PureDelta0.bex 0 (PureDelta0.pair_mem 5 0 11))))))))
    have hNM : N ∈ M.carrier := TransitiveModel.trans hW hNW
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.omega, N, f, F, ZFSet.prod ZFSet.omega ZFSet.omega, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact hNM
        · exact hfM
        · exact hFM
        · exact hWW
        · exact poset.le_mem)
    exact hD1.of_iff fun _ _ => by
      simp only [Q, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
  have hQDense : ∀ q ∈ poset.P, ZFSet.pair q p₀ ∈ poset.le →
      ∃ w ∈ poset.P, ZFSet.pair w q ∈ poset.le ∧ Q w := by
    intro q hqP hqp₀
    obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_cohenPoset_P hκM).mp hqP
    let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair α' m) b) q
    obtain ⟨hrP, hrP'⟩ := cohenPoset_restrict_coord_mem hκM hIM hqP
    obtain ⟨m₀, hm₀W, hm₀Spec⟩ := hfDiag r hrP
    -- Take `n = max(m₀, N) ∈ ω`.
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hm₀W
    obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hNW
    let n : ZFSet.{u} := zfNat (max k₁ k₂)
    have hnW : n ∈ ZFSet.omega := zfNat_mem_omega _
    have hm₀n : zfNat.{u} k₁ ⊆ n := fun z hz => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₁) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (le_max_left _ _))
    have hNn : zfNat.{u} k₂ ⊆ n := fun z hz => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₂) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (le_max_right _ _))
    -- Pick a generic `H ∋ q` to show `∃ k ∈ ω, ∃ u ∈ F(n, k), Compat r u`.
    have hExHit : ∃ k ∈ ZFSet.omega.{u}, ∃ u ∈ apply F (ZFSet.pair n k), poset.Compat r u := by
      obtain ⟨H, hH, hqH⟩ := exists_generic M poset hqP
      have hp₀H := hH.upward hqH (hG.subset hp₀G) hqp₀
      have hHFunc := (hRealFunc H hH).mp ((truth_lemma hH φFunc hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
      obtain ⟨k, hnkH, _⟩ := hHFunc.2 n hnW
      have hkW := (ZFSet.pair_mem_prod.mp (hHFunc.1 hnkH)).2
      obtain ⟨u, huF, huH⟩ :=
        (hFIff (ZFSet.pair n k) (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩) H hH).mp hnkH
      obtain ⟨w', hw'H, hw'q, hw'u⟩ := hH.directed hqH huH
      have hw'P := hH.subset hw'H
      exact ⟨k, hkW, u, huF, w', hw'P,
        (cohenPoset_le_iff hκM).mpr ⟨hw'P, hrP', fun z hz =>
          ((cohenPoset_le_iff hκM).mp hw'q).2.2 (ZFSet.sep_subset hz)⟩, hw'u⟩
    obtain ⟨k, hkfn, u, huF, w₀, hw₀P, hw₀r, hw₀u⟩ := hm₀Spec n hnW hm₀n hExHit
    have hkW : k ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive _ (apply_mem_codomain hfFunc hnW) hkfn
    have huP : u ∈ poset.P := ((mem_antichainsIn poset).mp
      (apply_mem_codomain hFFunc (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩))).2.1 huF
    have hquCompat : poset.Compat q u := by
      refine cohenPoset_union_compat hκM hqP huP fun x y₁ y₂ h1 h2 => ?_
      have huSub := ((mem_cohenPoset_P hκM).mp huP).2.1
      obtain ⟨α', hα'κ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (huSub h2)).1
      have hy₂2 := (ZFSet.pair_mem_prod.mp (huSub h2)).2
      have hα'I : α' ∈ I := ZFSet.mem_sep.mpr ⟨hα'κ, ZFSet.pair n k,
        ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩, u, huF, m, hmW, y₂, hy₂2, h2⟩
      have h1r : ZFSet.pair (ZFSet.pair α' m) y₁ ∈ r :=
        ZFSet.mem_sep.mpr ⟨h1, α', hα'I, m, hmW, y₁, (ZFSet.pair_mem_prod.mp (hqSub h1)).2, rfl⟩
      have hw₀Fn := ((mem_cohenPoset_P hκM).mp hw₀P).2.2.1
      exact hw₀Fn.2 _ y₁ y₂ (((cohenPoset_le_iff hκM).mp hw₀r).2.2 h1r)
        (((cohenPoset_le_iff hκM).mp hw₀u).2.2 h2)
    obtain ⟨w, hwP, hwq, hwu⟩ := hquCompat
    have hPairf := pair_apply_mem (isFunction_of_isFunc hfFunc)
      ((dom_eq_of_isFunc hfFunc).symm ▸ hnW)
    have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
    exact ⟨w, hwP, hwq, n, hnW, hNn, apply f n, apply_mem_codomain hfFunc hnW, hPairf,
      k, hkfn, apply F (ZFSet.pair n k), mem_ran.mpr ⟨_, hPairF⟩,
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩, rfl, hPairF⟩, u, huF, hwu⟩
  obtain ⟨w, hwG, ⟨n, hnW, hNn, y, _, hny, k, hky, A, _, ⟨_, _, rfl, hprA⟩, u, huA, hwu⟩, _⟩ :=
    hG.meets_definable_denseBelow hp₀G hQDef hQDense
  have hAEq : A = apply F (ZFSet.pair n k) :=
    (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hprA).symm
  have huF : u ∈ apply F (ZFSet.pair n k) := hAEq ▸ huA
  have hkW : k ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (ZFSet.pair_mem_prod.mp (hfFunc.1 hny)).2 hky
  have huP : u ∈ poset.P := ((mem_antichainsIn poset).mp
    (apply_mem_codomain hFFunc (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩))).2.1 huF
  have huG : u ∈ G := hG.upward hwG huP hwu
  have hnkG : ZFSet.pair n k ∈ val G τ :=
    (hFIff (ZFSet.pair n k) (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩) G hG).mpr ⟨u, huF, huG⟩
  have hgn : apply (val G τ) n = k := apply_eq_of_mem (isFunction_of_isFunc hgFunc) hnkG
  have hfn : apply f n = y := apply_eq_of_mem (isFunction_of_isFunc hfFunc) hny
  have hSub := hLe n hnW hNn
  rw [hfn, hgn] at hSub
  exact ZFSet.mem_irrefl k (hSub hky)

end CohenPreservation

/-! ### Section 3: Tower Cofinality and `MA(ℵ₁) → ¬ ♣*` -/

section TowerCofinality

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper for `tower_no_countable_cofinal`: given `c : ω → κ` and a tower `T` of length `κ`,
for any `n, B ∈ ω` there exists `x ∈ ω` above `B` belonging to `apply T (apply c j)` for all
`j ∈ insert n n`. -/
private theorem tower_cofinal_step_bound {κ T c : ZFSet.{u}}
    (hT : IsTowerIn M κ T) (hcFunc : ZFSet.IsFunc ZFSet.omega.{u} κ c)
    {n B : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hB : B ∈ ZFSet.omega.{u}) :
    ∃ x ∈ ZFSet.omega.{u}, B ∈ x ∧ ∀ j ∈ insert n n, x ∈ apply T (apply c j) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  -- Find `jStar ≤ k` maximizing `apply c j` over `j ≤ k`.
  have hMax : ∀ m : ℕ, ∃ js : ℕ, js ≤ m ∧ ∀ j : ℕ, j ≤ m →
      apply c (zfNat j) = apply c (zfNat js) ∨ apply c (zfNat j) ∈ apply c (zfNat js) := by
    intro m; induction m with
    | zero => exact ⟨0, le_rfl, fun j hj => Or.inl (by rw [Nat.le_zero.mp hj])⟩
    | succ m ih =>
      obtain ⟨js, hjs, hAll⟩ := ih
      have h1 : apply c (zfNat js) ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega js)
      have h2 : apply c (zfNat (m + 1)) ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega (m + 1))
      rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem h1) (hT.1.mem h2) with hlt | heq | hgt
      · refine ⟨m + 1, le_rfl, fun j hj => ?_⟩
        rcases Nat.lt_or_eq_of_le hj with hltj | rfl
        · rcases hAll j (by omega) with hEq | hMem
          · exact Or.inr (hEq ▸ hlt)
          · exact Or.inr ((hT.1.mem h2).isTransitive.mem_trans hMem hlt)
        · exact Or.inl rfl
      · refine ⟨js, by omega, fun j hj => ?_⟩
        rcases Nat.lt_or_eq_of_le hj with hltj | rfl
        · exact hAll j (by omega)
        · exact Or.inl heq.symm
      · refine ⟨js, by omega, fun j hj => ?_⟩
        rcases Nat.lt_or_eq_of_le hj with hltj | rfl
        · exact hAll j (by omega)
        · exact Or.inr hgt
  obtain ⟨js, hjs, hMaxSpec⟩ := hMax k
  let α₀ := apply c (zfNat js)
  have hα₀ : α₀ ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega js)
  -- Find `N ∈ ω` above `B` such that `∀ j ≤ k, ∀ x ∈ T(α₀), N ∈ x → x ∈ T(c(j))`.
  have hThresh : ∀ m : ℕ, m ≤ k → ∃ N ∈ ZFSet.omega.{u}, B ⊆ N ∧
      ∀ j : ℕ, j ≤ m → ∀ x ∈ apply T α₀, N ∈ x → x ∈ apply T (apply c (zfNat j)) := by
    intro m hmk; induction m with
    | zero =>
      have h0 : apply c (zfNat 0) ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega 0)
      rcases hMaxSpec 0 (Nat.zero_le k) with hEq | hLt
      · exact ⟨B, hB, fun _ h => h, fun j hj x hx _ => by
          rw [Nat.le_zero.mp hj, hEq]; exact hx⟩
      · obtain ⟨N₀, hN₀, hAS⟩ := (hT.2.2.2.1 _ h0 α₀ hα₀ hLt).1
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hB
        obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hN₀
        refine ⟨zfNat (max b n₀), zfNat_mem_omega _, fun z hz => ?_, fun j hj x hx hNx => ?_⟩
        · obtain ⟨r, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega b) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (le_max_left _ _))
        · rw [Nat.le_zero.mp hj]
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₀ hα₀).1 hx)
          exact hAS _ hx
            (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_right _ _) (zfNat_mem_iff.mp hNx)))
    | succ m ih =>
      obtain ⟨N₁, hN₁, hBN₁, h1⟩ := ih (by omega)
      have hm1 : apply c (zfNat (m + 1)) ∈ κ := apply_mem_codomain hcFunc (zfNat_mem_omega (m + 1))
      have hN2 : ∃ N₂ ∈ ZFSet.omega.{u},
          ∀ x ∈ apply T α₀, N₂ ∈ x → x ∈ apply T (apply c (zfNat (m + 1))) := by
        rcases hMaxSpec (m + 1) hmk with hEq | hLt
        · exact ⟨∅, ZFSet.omega_zero, fun _ hx _ => hEq ▸ hx⟩
        · exact (hT.2.2.2.1 _ hm1 α₀ hα₀ hLt).1
      obtain ⟨N₂, hN₂, h2⟩ := hN2
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂
      refine ⟨zfNat (max n₁ n₂), zfNat_mem_omega _, fun z hz => ?_, fun j hj x hx hNx => ?_⟩
      · have hz1 := hBN₁ hz
        obtain ⟨r, rfl⟩ :=
          mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₁) hz1)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz1) (le_max_left _ _))
      · obtain ⟨r, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₀ hα₀).1 hx)
        have hrgt := zfNat_mem_iff.mp hNx
        rcases Nat.lt_or_eq_of_le hj with hltj | rfl
        · exact h1 j (by omega) _ hx (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_left _ _) hrgt))
        · exact h2 _ hx (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_right _ _) hrgt))
  obtain ⟨N, hNW, hBN, hNSpec⟩ := hThresh k le_rfl
  obtain ⟨x, hxT, hNx⟩ := (hT.2.2.1 α₀ hα₀).2 N hNW
  have hxW : x ∈ ZFSet.omega := (hT.2.2.1 α₀ hα₀).1 hxT
  refine ⟨x, hxW, ?_, fun j hj => ?_⟩
  · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hB) (isOrdinal_omega.mem hNW) with
      hlt | rfl | hgt
    · exact (isOrdinal_omega.mem hxW).isTransitive.mem_trans hlt hNx
    · exact hNx
    · exact (ZFSet.mem_irrefl _ (hBN hgt)).elim
  · obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hj)
    have hrle : r ≤ k := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)
    exact hNSpec r hrle x hxT hNx

/-- Definability of the `wfRec` step picking the `∈`-least ordinal in `α` satisfying a
`PureDelta0` predicate `P(x, n, r, params)`. -/
private theorem definable3_leastOrd_wfStep {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α)
    {params : List ZFSet.{u}} (hParams : ∀ z ∈ params, z ∈ M)
    {Praw : (ℕ → ZFSet.{u}) → Prop} (hPraw : PureDelta0 Praw)
    {Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hGoodIff : ∀ n r x, Good n r x ↔
      x ∈ α ∧ Praw (envCons x (envCons n (envCons r (envOfList params))))) :
    ∃ step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u},
      (∀ n r, (∃ x ∈ α, Good n r x) → Good n r (step n r) ∧ ∀ x' ∈ step n r, ¬ Good n r x') ∧
      (∀ n ∈ M, ∀ r ∈ M, step n r ∈ M) ∧
      Definable3 M (fun n r y => y = step n r) := by
  let step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if h : ∃ x ∈ α, Good n r x then
      let R : Set Ordinal.{u} := { rk | ∃ x ∈ α, rk = x.rank ∧ Good n r x }
      have hRne : R.Nonempty := let ⟨x, hx, hG⟩ := h; ⟨x.rank, x, hx, rfl, hG⟩
      (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    else ∅
  have hSpec : ∀ n r, (∃ x ∈ α, Good n r x) →
      Good n r (step n r) ∧ ∀ x' ∈ step n r, ¬ Good n r x' := by
    intro n r hex
    let R : Set Ordinal.{u} := { rk | ∃ x ∈ α, rk = x.rank ∧ Good n r x }
    have hRne : R.Nonempty := let ⟨x, hx, hG⟩ := hex; ⟨x.rank, x, hx, rfl, hG⟩
    obtain ⟨x₀, hx₀, hx₀r, hx₀G⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hEq : step n r = x₀ := by
      dsimp only [step]; split_ifs
      rw [hx₀r, (hαOrd.mem hx₀).toZFSet_rank_eq]
    rw [hEq]
    exact ⟨hx₀G, fun x' hx' hG' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
      ⟨x', (hGoodIff n r x').mp hG' |>.1, rfl, hG'⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hx')⟩
  have hMem : ∀ n ∈ M, ∀ r ∈ M, step n r ∈ M := fun n _ r _ => by
    by_cases hex : ∃ x ∈ α, Good n r x
    · exact TransitiveModel.trans hαM ((hGoodIff n r _).mp (hSpec n r hex).1).1
    · dsimp only [step]; split_ifs; exact TransitiveModel.empty_mem M
  have hDef : Definable3 M (fun n r y => y = step n r) := by
    let shY : ℕ → ℕ | 0 => 2 | 1 => 0 | 2 => 1 | k => k + 1
    let shZ : ℕ → ℕ | 0 => 0 | 1 => 1 | 2 => 2 | k => k + 2
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((ρ 2 ∈ ρ 3 ∧ Praw (ρ ∘ shY)) ∧ ∀ z ∈ ρ 2, ¬ (z ∈ ρ 3 ∧ Praw (envCons z ρ ∘ shZ))) ∨
        ((∀ z ∈ ρ 3, ¬ (z ∈ ρ 3 ∧ Praw (envCons z ρ ∘ shZ))) ∧ ρ 2 = ∅)) :=
      (((PureDelta0.mem 2 3).and (hPraw.reindex shY)).and
        (PureDelta0.ball 2 ((PureDelta0.mem 0 4).and (hPraw.reindex shZ)).not)).or
       ((PureDelta0.ball 3 ((PureDelta0.mem 0 4).and (hPraw.reindex shZ)).not).and
        (PureDelta0.isEmpty 2))
    have hD3 := hRaw.toDefinable3 (M := M) (α :: params) (fun z hz => by
      rcases List.mem_cons.mp hz with rfl | hz'
      · exact hαM
      · exact hParams z hz')
    have hEnvY : ∀ (n r y : ZFSet.{u}),
        (envCons n (envCons r (envCons y (envOfList (α :: params)))) ∘ shY) =
        envCons y (envCons n (envCons r (envOfList params))) := by
      intro n r y; funext k; rcases k with _ | _ | _ | k <;> rfl
    have hEnvZ : ∀ (z n r y : ZFSet.{u}),
        (envCons z (envCons n (envCons r (envCons y (envOfList (α :: params))))) ∘ shZ) =
        envCons z (envCons n (envCons r (envOfList params))) := by
      intro z n r y; funext k; rcases k with _ | _ | _ | k <;> rfl
    refine hD3.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, hEnvY, hEnvZ]
    simp only [← hGoodIff]
    by_cases hex : ∃ x ∈ α, Good (ρ 0) (ρ 1) x
    · obtain ⟨hSG, hSMin⟩ := hSpec (ρ 0) (ρ 1) hex
      have hSG1 : step (ρ 0) (ρ 1) ∈ α := ((hGoodIff _ _ _).mp hSG).1
      constructor
      · rintro (⟨hG2, hMin2⟩ | ⟨hNo, _⟩)
        · rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem ((hGoodIff _ _ _).mp hG2).1)
              (hαOrd.mem hSG1) with hlt | heq | hgt
          · exact (hSMin (ρ 2) hlt hG2).elim
          · exact heq
          · exact (hMin2 _ hgt hSG).elim
        · exact (hNo _ hSG1 hSG).elim
      · intro hEq; rw [hEq]; exact Or.inl ⟨hSG, hSMin⟩
    · have h0 : step (ρ 0) (ρ 1) = ∅ := by dsimp only [step]; split_ifs; rfl
      rw [h0]
      exact ⟨fun h => h.elim (fun ⟨hG, _⟩ => (hex ⟨ρ 2, ((hGoodIff _ _ _).mp hG).1, hG⟩).elim)
          (fun ⟨_, h⟩ => h),
        fun h => Or.inr ⟨fun z hz hG => hex ⟨z, hz, hG⟩, h⟩⟩
  exact ⟨step, hSpec, hMem, hDef⟩

/-- No countable subset `C ∈ M` of `κ` can be cofinal in the length `κ` of a tower `T ∈ M`. -/
theorem tower_no_countable_cofinal {κ T C : ZFSet.{u}}
    (hκM : κ ∈ M) (hTM : T ∈ M) (hT : IsTowerIn M κ T)
    (hCM : C ∈ M) (hCSub : C ⊆ κ) (hCCnt : IsCountableIn M C) :
    ∃ β ∈ κ, ∀ γ ∈ C, γ ∈ β := by
  by_contra hCof; push Not at hCof
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCNe : ∃ γ₀, γ₀ ∈ C := by
    by_contra hEmpty; push Not at hEmpty
    have hκ0 : κ = ∅ := ZFSet.ext fun β =>
      ⟨fun hβ => let ⟨γ, hγC, _⟩ := hCof β hβ; (hEmpty γ hγC).elim,
       fun h => (ZFSet.notMem_empty _ h).elim⟩
    exact not_isCountableIn_of_isTowerIn hκM hTM hT (hκ0 ▸ isCountableIn_empty)
  obtain ⟨γ₀, hγ₀C⟩ := hCNe
  obtain ⟨c, hcFuns, hcRan⟩ := exists_funsIn_ran_eq_of_isCountableIn hCM hκM hCSub hCCnt hγ₀C
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hW hκM).mp hcFuns
  have hPraw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ y ∈ ran (ρ 2), y ∈ ρ 0) ∧
        ∀ j ∈ ρ 3, j ⊆ ρ 1 → ∀ γ ∈ ρ 4, ZFSet.pair j γ ∈ ρ 5 →
          ∀ a ∈ ρ 6, ZFSet.pair γ a ∈ ρ 7 → ρ 0 ∈ a) :=
    (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and
      (PureDelta0.ball 3 ((PureDelta0.subset 0 2).imp (PureDelta0.ball 5
        ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.ball 8
          ((PureDelta0.pair_mem 1 0 10).imp (PureDelta0.mem 3 0)))))))
  let params := [ZFSet.omega.{u}, κ, c, TransitiveModel.powersetIn M ZFSet.omega.{u}, T]
  have hParams : ∀ z ∈ params, z ∈ M := fun z hz => by
    simp only [params, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact hW
    · exact hκM
    · exact hcM
    · exact TransitiveModel.powersetIn_mem hW
    · exact hTM
  let Good (n r x : ZFSet.{u}) : Prop :=
    x ∈ ZFSet.omega.{u} ∧ (∀ y ∈ ran r, y ∈ x) ∧
      ∀ j ∈ ZFSet.omega.{u}, j ⊆ n → ∀ γ ∈ κ, ZFSet.pair j γ ∈ c →
        ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega.{u}, ZFSet.pair γ a ∈ T → x ∈ a
  obtain ⟨step, hStepSpec, hStepMem, hStepDef⟩ :=
    definable3_leastOrd_wfStep hW isOrdinal_omega hParams hPraw (Good := Good) (fun n r x => by
      simp only [Good, params, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
  obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hStepMem hStepDef hW
  let s := restrict f ZFSet.omega
  have hsM : s ∈ M := restrict_mem hfM hW
  have hs_app : ∀ n ∈ ZFSet.omega.{u}, apply s n = step n (restrict s n) := by
    intro n hnW
    have hndom : n ∈ dom f := haf.2.1.mem_trans hnW hdom
    have hEq1 : apply s n = apply f n := apply_eq_of_mem (isFunction_restrict haf.1)
      (mem_restrict.mpr ⟨pair_apply_mem haf.1 hndom, n, hnW, apply f n, rfl⟩)
    have hEq2 : restrict s n = restrict f n := by
      ext z; rw [mem_restrict, mem_restrict, mem_restrict]
      exact ⟨fun ⟨⟨hzf, _⟩, a, ha, b, h⟩ => ⟨hzf, a, ha, b, h⟩,
        fun ⟨hzf, a, ha, b, h⟩ => ⟨⟨hzf, a, isOrdinal_omega.isTransitive _ hnW ha, b, h⟩,
          a, ha, b, h⟩⟩
    rw [hEq1, hEq2, haf.2.2 n hndom]
  have hsProps : ∀ k : ℕ, apply s (zfNat k) ∈ ZFSet.omega.{u} ∧
      (∀ j : ℕ, j < k → apply s (zfNat j) ∈ apply s (zfNat k)) ∧
      (∀ j : ℕ, j ≤ k → apply s (zfNat k) ∈ apply T (apply c (zfNat j))) := by
    intro k; induction k using Nat.strong_induction_on with
    | ind k ih =>
      have hB : ∃ B ∈ ZFSet.omega.{u}, ∀ y ∈ ran (restrict s (zfNat k)), y ∈ insert B B := by
        cases k with
        | zero =>
          exact ⟨∅, ZFSet.omega_zero, fun y hy => by
            obtain ⟨a, ha⟩ := mem_ran.mp hy
            obtain ⟨_, _, ha0, _, hp⟩ := mem_restrict.mp ha
            exact (ZFSet.notMem_empty _ ((ZFSet.pair_inj.mp hp).1 ▸ ha0)).elim⟩
        | succ k =>
          refine ⟨apply s (zfNat k), (ih k (Nat.lt_succ_self k)).1, fun y hy => ?_⟩
          obtain ⟨a, ha⟩ := mem_ran.mp hy
          obtain ⟨has, _, hak, _, hp⟩ := mem_restrict.mp ha
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hak)
          have hjk : j ≤ k := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hak)
          have hyEq : y = apply s (zfNat j) :=
            (apply_eq_of_mem (isFunction_restrict haf.1) has).symm
          rw [hyEq]
          rcases Nat.lt_or_eq_of_le hjk with hlt | rfl
          · exact ZFSet.mem_insert_of_mem _ ((ih k (Nat.lt_succ_self k)).2.1 j hlt)
          · exact ZFSet.mem_insert _ _
      obtain ⟨B, hBW, hBAll⟩ := hB
      obtain ⟨x, hxW, hBx, hxT⟩ := tower_cofinal_step_bound hT hcFunc (zfNat_mem_omega k) hBW
      have hGoodX : Good (zfNat k) (restrict s (zfNat k)) x := by
        refine ⟨hxW, fun y hy => ?_, fun j hjW hjk γ _ hjγ a _ hγa => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp (hBAll y hy) with rfl | hlt
          · exact hBx
          · exact (isOrdinal_omega.mem hxW).isTransitive.mem_trans hlt hBx
        · obtain ⟨r, rfl⟩ := mem_omega_iff.mp hjW
          have hrle : r ≤ k := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hjk (zfNat_mem_iff.mpr (by omega : k < r)))
          have hγEq : γ = apply c (zfNat r) :=
            (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hjγ).symm
          have haEq : a = apply T (apply c (zfNat r)) :=
            (apply_eq_of_mem (isFunction_of_isFunc hT.2.1) (hγEq ▸ hγa)).symm
          exact haEq ▸ hxT (zfNat r) (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hrle))
      have hG := (hStepSpec (zfNat k) (restrict s (zfNat k)) ⟨x, hxW, hGoodX⟩).1
      rw [hs_app (zfNat k) (zfNat_mem_omega k)]
      refine ⟨hG.1, fun j hjk => ?_, fun j hjk => ?_⟩
      · have hjIn : apply s (zfNat j) ∈ ran (restrict s (zfNat k)) := by
          have hjdom : zfNat.{u} j ∈ dom f :=
            haf.2.1.mem_trans (zfNat_mem_omega j) hdom
          have hjp : ZFSet.pair (zfNat j) (apply s (zfNat j)) ∈ s := by
            have hEq : apply s (zfNat j) = apply f (zfNat j) := apply_eq_of_mem
              (isFunction_restrict haf.1) (mem_restrict.mpr
                ⟨pair_apply_mem haf.1 hjdom, zfNat j, zfNat_mem_omega j, apply f (zfNat j), rfl⟩)
            exact hEq ▸ mem_restrict.mpr
              ⟨pair_apply_mem haf.1 hjdom, zfNat j, zfNat_mem_omega j, apply f (zfNat j), rfl⟩
          exact mem_ran.mpr ⟨zfNat j, mem_restrict.mpr
            ⟨hjp, zfNat j, zfNat_mem_iff.mpr hjk, apply s (zfNat j), rfl⟩⟩
        exact hG.2.1 _ hjIn
      · have hSub : zfNat.{u} j ⊆ zfNat.{u} k := fun z hz => by
          obtain ⟨r, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hjk)
        have hjc := pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega j)
        have hcγ := apply_mem_codomain hcFunc (zfNat_mem_omega j)
        have hγT := pair_apply_mem (isFunction_of_isFunc hT.2.1)
          ((dom_eq_of_isFunc hT.2.1).symm ▸ hcγ)
        exact hG.2.2 (zfNat j) (zfNat_mem_omega j) hSub _ hcγ hjc _
          (apply_mem_codomain hT.2.1 hcγ) hγT
  -- `S = ran s` is an infinite subset of `ω` in `M` almost contained in every `T(β)` (`β ∈ κ`).
  let S := ran s
  have hSM : S ∈ M := ran_mem hsM
  have hSSub : S ⊆ ZFSet.omega.{u} := fun z hz => by
    obtain ⟨n, hns⟩ := mem_ran.mp hz
    obtain ⟨_, _, hnW, _, hp⟩ := mem_restrict.mp hns
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    rw [← apply_eq_of_mem (isFunction_restrict haf.1) hns]
    exact (hsProps k).1
  have hSInf : IsInfiniteSubOmega S := by
    refine ⟨hSSub, fun N hNW => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
    -- By induction on `j`, `zfNat j ⊆ apply s (zfNat j)`, so `zfNat k ∈ apply s (zfNat (k + 1))`.
    have hGe : ∀ j : ℕ, zfNat.{u} j ⊆ apply s (zfNat j) := by
      intro j; induction j with
      | zero => exact ZFSet.empty_subset _
      | succ j ih =>
        have hlt := (hsProps (j + 1)).2.1 j (Nat.lt_succ_self j)
        intro z hz
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega j))
              (isOrdinal_omega.mem (hsProps j).1) with h1 | heq | h2
          · exact (isOrdinal_omega.mem (hsProps (j + 1)).1).isTransitive.mem_trans h1 hlt
          · rw [heq]; exact hlt
          · exact (ZFSet.mem_irrefl _ (ih h2)).elim
        · exact (isOrdinal_omega.mem (hsProps (j + 1)).1).isTransitive.mem_trans (ih hz') hlt
    have hk1dom : zfNat.{u} (k + 1) ∈ dom f := haf.2.1.mem_trans (zfNat_mem_omega (k + 1)) hdom
    have hk1S : apply s (zfNat (k + 1)) ∈ S := by
      have hEq : apply s (zfNat (k + 1)) = apply f (zfNat (k + 1)) := apply_eq_of_mem
        (isFunction_restrict haf.1) (mem_restrict.mpr
          ⟨pair_apply_mem haf.1 hk1dom, zfNat (k + 1), zfNat_mem_omega (k + 1),
           apply f (zfNat (k + 1)), rfl⟩)
      exact mem_ran.mpr ⟨zfNat (k + 1), hEq ▸ mem_restrict.mpr
        ⟨pair_apply_mem haf.1 hk1dom, zfNat (k + 1), zfNat_mem_omega (k + 1),
         apply f (zfNat (k + 1)), rfl⟩⟩
    exact ⟨apply s (zfNat (k + 1)), hk1S, hGe (k + 1) (ZFSet.mem_insert _ _)⟩
  obtain ⟨β, hβκ, hNotAS⟩ :=
    hT.2.2.2.2 S ((TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, hSSub⟩) hSInf
  obtain ⟨γ, hγC, hNotMem⟩ := hCof β hβκ
  obtain ⟨jW, hjγ⟩ := mem_ran.mp (hcRan.symm ▸ hγC)
  have hjWMem : jW ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hcFunc.1 hjγ)).1
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjWMem
  have hγEq : γ = apply c (zfNat j) := (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hjγ).symm
  -- `S ⊆* T(γ)` (above `s(j)`), and `T(γ) ⊆* T(β)` (since `β = γ` or `β ∈ γ`).
  have hS_AS_γ : AlmostSubset S (apply T γ) := by
    refine ⟨apply s (zfNat j), (hsProps j).1, fun x hxS hgt => ?_⟩
    obtain ⟨nW, hnx⟩ := mem_ran.mp hxS
    obtain ⟨_, _, hnW, _, hp⟩ := mem_restrict.mp hnx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    have hxEq : x = apply s (zfNat n) := (apply_eq_of_mem (isFunction_restrict haf.1) hnx).symm
    have hjn : j ≤ n := by
      by_contra hlt; push Not at hlt
      exact ZFSet.mem_asymm (hxEq ▸ hgt) ((hsProps j).2.1 n hlt)
    exact hxEq ▸ hγEq ▸ (hsProps n).2.2 j hjn
  apply hNotAS
  rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem (hCSub hγC)) (hT.1.mem hβκ) with hlt | heq | hgt
  · exact (hNotMem hlt).elim
  · exact heq ▸ hS_AS_γ
  · obtain ⟨N₁, hN₁, hAS1⟩ := hS_AS_γ
    obtain ⟨N₂, hN₂, hAS2⟩ := (hT.2.2.2.1 β hβκ γ (hCSub hγC) hgt).1
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁
    obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂
    refine ⟨zfNat (max n₁ n₂), zfNat_mem_omega _, fun x hxS hNx => ?_⟩
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (hSSub hxS)
    have hr := zfNat_mem_iff.mp hNx
    exact hAS2 _ (hAS1 _ hxS (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_left _ _) hr)))
      (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_right _ _) hr))

/-- **Pure ZFC Tower Cofinality Reduction**: if `κ ∈ M` is an ordinal with `κ ↪ ω₁^M` and there
exists a tower of length `κ` in `M`, then there exists a tower of length `ω₁^M` in `M`
(`TowerNumberEqAleph1In M`). -/
theorem exists_omega1_tower_of_tower_le_aleph1 {κ T : ZFSet.{u}}
    (hκM : κ ∈ M) (hTM : T ∈ M) (hT : IsTowerIn M κ T)
    (hκInj : HasInjectionIn M κ (aleph1In M)) :
    TowerNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨e, heM, heInj⟩ := hκInj
  have hPraw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ y ∈ ran (ρ 2), y ∈ ρ 0) ∧ ∀ γ ∈ ρ 3, ∀ η ∈ ρ 1, ZFSet.pair γ η ∈ ρ 4 → γ ∈ ρ 0) :=
    (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and
      (PureDelta0.ball 3 (PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem 1 2))))
  have hParams : ∀ z ∈ [κ, e], z ∈ M := fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption
  let Above (α r β : ZFSet.{u}) : Prop :=
    β ∈ κ ∧ (∀ y ∈ ran r, y ∈ β) ∧ ∀ γ ∈ κ, ∀ η ∈ α, ZFSet.pair γ η ∈ e → γ ∈ β
  obtain ⟨gStep, hgSpec, hgMem, hgDef⟩ :=
    definable3_leastOrd_wfStep hκM hT.1 hParams hPraw (Good := Above) (fun α r β => by
      simp only [Above, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
  obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hgMem hgDef h1M
  let g := restrict f (aleph1In M)
  have hgM : g ∈ M := restrict_mem hfM h1M
  have hg_app : ∀ α ∈ aleph1In M, apply g α = gStep α (restrict g α) := by
    intro α hα1
    have hαdom : α ∈ dom f := haf.2.1.mem_trans hα1 hdom
    have hEq1 : apply g α = apply f α := apply_eq_of_mem (isFunction_restrict haf.1)
      (mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩)
    have hEq2 : restrict g α = restrict f α := by
      ext z; rw [mem_restrict, mem_restrict, mem_restrict]
      exact ⟨fun ⟨⟨hzf, _⟩, a, ha, b, h⟩ => ⟨hzf, a, ha, b, h⟩,
        fun ⟨hzf, a, ha, b, h⟩ => ⟨⟨hzf, a, isOrdinal_aleph1In.isTransitive _ hα1 ha, b, h⟩,
          a, ha, b, h⟩⟩
    rw [hEq1, hEq2, haf.2.2 α hαdom]
  -- By `∈`-induction on `α ∈ ω₁`, `g(α) ∈ κ`, `g` increases, and `e(γ) ∈ α → γ ∈ g(α)`.
  have hgProps : ∀ α ∈ aleph1In M, Above α (restrict g α) (apply g α) := by
    intro α
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα1
      have hαM : α ∈ M := hTrans h1M hα1
      have hαCnt : IsCountableIn M α := isCountableIn_of_mem_aleph1In hα1
      let C₁ := ran (restrict g α)
      have hC₁M : C₁ ∈ M := ran_mem (restrict_mem hgM hαM)
      have hC₁Sub : C₁ ⊆ κ := fun y hy => by
        obtain ⟨ξ, hξy⟩ := mem_ran.mp hy
        obtain ⟨hξg, _, hξα, _, hp⟩ := mem_restrict.mp hξy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [← apply_eq_of_mem (isFunction_restrict haf.1) hξg]
        exact (ih ξ hξα (isOrdinal_aleph1In.isTransitive _ hα1 hξα)).1
      have hC₁Cnt : IsCountableIn M C₁ := by
        refine isCountableIn_of_hasSurjectionIn hC₁M hαM ⟨restrict g α, restrict_mem hgM hαM,
          ⟨fun z hz => ?_, fun ξ hξα => ?_⟩, fun y hy => ?_⟩ hαCnt
        · obtain ⟨_, ξ, hξα, y, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hξα, mem_ran.mpr ⟨ξ, hz⟩⟩
        · have hξdom : ξ ∈ dom f :=
            haf.2.1.mem_trans (isOrdinal_aleph1In.isTransitive _ hα1 hξα) hdom
          have hξg : ZFSet.pair ξ (apply f ξ) ∈ g := mem_restrict.mpr
            ⟨pair_apply_mem haf.1 hξdom, ξ, isOrdinal_aleph1In.isTransitive _ hα1 hξα,
             apply f ξ, rfl⟩
          exact ⟨apply f ξ, mem_restrict.mpr ⟨hξg, ξ, hξα, apply f ξ, rfl⟩,
            fun y' hy' => (isFunction_restrict haf.1).2 ξ y' _ (mem_restrict.mp hy').1 hξg⟩
        · obtain ⟨ξ, hξy⟩ := mem_ran.mp hy
          obtain ⟨_, ξ', hξ'α, _, hp⟩ := mem_restrict.mp hξy
          exact ⟨ξ, (ZFSet.pair_inj.mp hp).1 ▸ hξ'α, hξy⟩
      let C₂ := ZFSet.sep (fun γ => ∃ η ∈ α, ZFSet.pair γ η ∈ e) κ
      have hC₂M : C₂ ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ η ∈ ρ 1, ZFSet.pair (ρ 0) η ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
        have hD1 := hRaw.toDefinable1 (M := M) [α, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hκM
      have hC₂Cnt : IsCountableIn M C₂ := by
        refine isCountableIn_of_hasInjectionIn hC₂M hαM ⟨restrict e C₂, restrict_mem heM hC₂M,
          ⟨fun z hz => ?_, fun γ hγ => ?_⟩, fun γ₁ hγ₁ γ₂ hγ₂ η _ h1 h2 =>
            heInj.2 γ₁ (ZFSet.sep_subset hγ₁) γ₂ (ZFSet.sep_subset hγ₂) η
              (ZFSet.pair_mem_prod.mp (heInj.1.1 (mem_restrict.mp h1).1)).2
              (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩ hαCnt
        · obtain ⟨hze, γ, hγC₂, η, rfl⟩ := mem_restrict.mp hz
          obtain ⟨_, η', hη'α, hγη'⟩ := ZFSet.mem_sep.mp hγC₂
          have hηEq : η = η' := (isFunction_of_isFunc heInj.1).2 γ η η' hze hγη'
          exact ZFSet.pair_mem_prod.mpr ⟨hγC₂, hηEq ▸ hη'α⟩
        · obtain ⟨_, η, _, hγη⟩ := ZFSet.mem_sep.mp hγ
          exact ⟨η, mem_restrict.mpr ⟨hγη, γ, hγ, η, rfl⟩,
            fun η' hη' => (isFunction_of_isFunc heInj.1).2 γ η' η (mem_restrict.mp hη').1 hγη⟩
      obtain ⟨β, hβκ, hβAbove⟩ := tower_no_countable_cofinal hκM hTM hT
        (TransitiveModel.union_mem hC₁M hC₂M)
        (fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hC₁Sub h) (fun h => ZFSet.sep_subset h))
        (isCountableIn_union hC₁M hC₂M hC₁Cnt hC₂Cnt)
      have hAbβ : Above α (restrict g α) β := ⟨hβκ,
        fun y hy => hβAbove y (ZFSet.mem_union.mpr (Or.inl hy)),
        fun γ hγκ η hηα hγη => hβAbove γ (ZFSet.mem_union.mpr (Or.inr
          (ZFSet.mem_sep.mpr ⟨hγκ, η, hηα, hγη⟩)))⟩
      rw [hg_app α hα1]
      exact (hgSpec α (restrict g α) ⟨β, hβκ, hAbβ⟩).1
  -- Compose `T' = T ∘ g : ω₁ → 𝒫^M(ω)`!
  let T' := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M,
      ∃ a ∈ TransitiveModel.powersetIn M ZFSet.omega.{u}, pr = ZFSet.pair α a ∧
        ∃ β ∈ κ, ZFSet.pair α β ∈ g ∧ ZFSet.pair β a ∈ T)
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega.{u}))
  have hT'M : T' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair α a ∧
          ∃ β ∈ ρ 3, ZFSet.pair α β ∈ ρ 4 ∧ ZFSet.pair β a ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M ZFSet.omega, κ, g, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact TransitiveModel.powersetIn_mem hW
        · exact hκM
        · exact hgM
        · exact hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M (TransitiveModel.powersetIn_mem hW))
  have hT'Func : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega.{u}) T' := by
    refine ⟨ZFSet.sep_subset, fun α hα1 => ?_⟩
    have hαdom : α ∈ dom f := haf.2.1.mem_trans hα1 hdom
    have hαg : ZFSet.pair α (apply g α) ∈ g := by
      have hEq : apply g α = apply f α := apply_eq_of_mem (isFunction_restrict haf.1)
        (mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩)
      exact hEq ▸ mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩
    have hgακ : apply g α ∈ κ := (hgProps α hα1).1
    obtain ⟨a, hga, hU⟩ := hT.2.1.2 (apply g α) hgακ
    have haP := (ZFSet.pair_mem_prod.mp (hT.2.1.1 hga)).2
    refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, haP⟩, α, hα1, a, haP, rfl,
      apply g α, hgακ, hαg, hga⟩, fun a' ha' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, β', _, hαβ', hβa'⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hβEq : β' = apply g α := (isFunction_restrict haf.1).2 α β' _ hαβ' hαg
    exact hU a' (hβEq ▸ hβa')
  have hT'App : ∀ α ∈ aleph1In M, apply T' α = apply T (apply g α) := by
    intro α hα1
    have hαdom : α ∈ dom f := haf.2.1.mem_trans hα1 hdom
    have hαg : ZFSet.pair α (apply g α) ∈ g := by
      have hEq : apply g α = apply f α := apply_eq_of_mem (isFunction_restrict haf.1)
        (mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩)
      exact hEq ▸ mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩
    have hgακ : apply g α ∈ κ := (hgProps α hα1).1
    have hPairT := pair_apply_mem (isFunction_of_isFunc hT.2.1)
      ((dom_eq_of_isFunc hT.2.1).symm ▸ hgακ)
    exact apply_eq_of_mem (isFunction_of_isFunc hT'Func) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, apply_mem_codomain hT.2.1 hgακ⟩, α, hα1,
       apply T (apply g α), apply_mem_codomain hT.2.1 hgακ, rfl, apply g α, hgακ, hαg, hPairT⟩)
  have hgMono : ∀ α ∈ aleph1In M, ∀ β ∈ aleph1In M, α ∈ β → apply g α ∈ apply g β := by
    intro α hα1 β hβ1 hαβ
    have hαdom : α ∈ dom f := haf.2.1.mem_trans hα1 hdom
    have hαg : ZFSet.pair α (apply g α) ∈ g := by
      have hEq : apply g α = apply f α := apply_eq_of_mem (isFunction_restrict haf.1)
        (mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩)
      exact hEq ▸ mem_restrict.mpr ⟨pair_apply_mem haf.1 hαdom, α, hα1, apply f α, rfl⟩
    exact (hgProps β hβ1).2.1 (apply g α) (mem_ran.mpr ⟨α, mem_restrict.mpr
      ⟨hαg, α, hαβ, apply g α, rfl⟩⟩)
  refine ⟨T', hT'M, isOrdinal_aleph1In, hT'Func,
    fun α hα1 => hT'App α hα1 ▸ hT.2.2.1 (apply g α) (hgProps α hα1).1,
    fun α hα1 β hβ1 hαβ => by
      rw [hT'App α hα1, hT'App β hβ1]
      exact hT.2.2.2.1 (apply g α) (hgProps α hα1).1 (apply g β) (hgProps β hβ1).1
        (hgMono α hα1 β hβ1 hαβ),
    fun S hSP hSInf => ?_⟩
  obtain ⟨γ, hγκ, hNotAS⟩ := hT.2.2.2.2 S hSP hSInf
  obtain ⟨η, hγη, _⟩ := heInj.1.2 γ hγκ
  have hη1 : η ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (heInj.1.1 hγη)).2
  let α := insert η η
  have hα1 : α ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 η hη1
  have hγLt : γ ∈ apply g α := (hgProps α hα1).2.2 γ hγκ η (ZFSet.mem_insert _ _) hγη
  refine ⟨α, hα1, fun hAS => hNotAS ?_⟩
  rw [hT'App α hα1] at hAS
  obtain ⟨N₁, hN₁, h1⟩ := hAS
  obtain ⟨N₂, hN₂, h2⟩ := (hT.2.2.2.1 γ hγκ (apply g α) (hgProps α hα1).1 hγLt).1
  obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁
  obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂
  refine ⟨zfNat (max n₁ n₂), zfNat_mem_omega _, fun x hxS hNx => ?_⟩
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp (hSInf.1 hxS)
  have hr := zfNat_mem_iff.mp hNx
  exact h2 _ (h1 _ hxS (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_left _ _) hr)))
    (zfNat_mem_iff.mpr (lt_of_le_of_lt (le_max_right _ _) hr))

/-- **Pure ZFC Consequence**: `¬ (𝔱 = ℵ₁)` together with `𝔠 ≤ ℵ₂` implies `𝔱 = 𝔠`. -/
theorem towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2
    (hNotT1 : ¬ TowerNumberEqAleph1In M)
    (hCLe2 : HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph2In M)) :
    TowerNumberEqContinuumIn M := by
  intro κ hκM hκOrd ⟨T, hTM, hT⟩
  have hNotLe1 : ¬ HasInjectionIn M κ (aleph1In M) := fun hInj =>
    hNotT1 (exists_omega1_tower_of_tower_le_aleph1 hκM hTM hT hInj)
  have h2Toκ : HasInjectionIn M (aleph2In M) κ :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hκM aleph1In_mem hNotLe1
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph2In_mem hκM hCLe2 h2Toκ

end TowerCofinality

/-! ### Section 3b: `MA(ℵ₁) → ¬ ♣*` via Ladder-Avoiding Forcing -/

section MAClubGuessing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of finite subsets of `A` inside `M`. -/
private def finSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => IsFiniteIn M s) (TransitiveModel.powersetIn M A)

private theorem mem_finSubsetsIn {A s : ZFSet.{u}} (hAM : A ∈ M) :
    s ∈ finSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold finSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hAM]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

private theorem finSubsetsIn_mem {A : ZFSet.{u}} (hAM : A ∈ M) : finSubsetsIn M A ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hDef : Definable1 M (fun s => IsFiniteIn M s) := by
    have hD := DefinablePred.bex_const hTrans hW
      (DefinablePred.ex (Delta0Pred.isBijection hTrans hNe 1 2 0).toDefinable)
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, IsFiniteIn, HasBijectionIn]
    constructor
    · rintro ⟨n, hn, f, hfM, hfBij⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨k, f, hfM, hfBij⟩
    · rintro ⟨k, f, hfM, hfBij⟩
      exact ⟨zfNat k, zfNat_mem_omega k, f, hfM, hfBij⟩
  exact TransitiveModel.sep_mem_of_definable hDef (TransitiveModel.powersetIn_mem hAM)

/-- If `A ∈ M` injects into `ω₁^M`, then `finSubsetsIn M A` injects into `ω₁^M` (embedding
`s ↦ { ((x, 0), 1) | x ∈ s } ∈ (Add(ω, A)).P`). -/
private theorem hasInjectionIn_finSubsetsIn_aleph1 {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAInj : HasInjectionIn M A (aleph1In M)) :
    HasInjectionIn M (finSubsetsIn M A) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hFsM := finSubsetsIn_mem hAM
  let posA := cohenPoset M A hAM
  have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
    (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
  have hPM (a b c s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ s) :=
    (PureDelta0.bex s (hPP (a + 1) (b + 1) (c + 1) 0)).of_iff fun ρ =>
      ⟨fun ⟨z, hz, heq⟩ => by simpa [envCons_zero, envCons_succ] using heq ▸ hz,
       fun h => ⟨_, h, rfl⟩⟩
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ finSubsetsIn M A, ∃ p ∈ posA.P, pr = ZFSet.pair s p ∧
      (∀ x ∈ s, ZFSet.pair (ZFSet.pair x ∅) (zfNat.{u} 1) ∈ p) ∧
      (∀ z ∈ p, ∃ x ∈ s, z = ZFSet.pair (ZFSet.pair x ∅) (zfNat.{u} 1)))
    (ZFSet.prod (finSubsetsIn M A) posA.P)
  have hΦM : Φ ∈ M := by
    -- Env: `0=pr, 1=finSub, 2=posA.P, 3=∅, 4=1`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair s p ∧
          (∀ x ∈ s, ZFSet.pair (ZFSet.pair x (ρ 3)) (ρ 4) ∈ p) ∧
          (∀ z ∈ p, ∃ x ∈ s, z = ZFSet.pair (ZFSet.pair x (ρ 3)) (ρ 4))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 1 (hPM 0 6 7 1)).and
         (PureDelta0.ball 0 (PureDelta0.bex 2 (hPP 0 7 8 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSubsetsIn M A, posA.P, ∅, zfNat.{u} 1]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hFsM
        · exact posA.P_mem
        · exact h0M
        · exact h1M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFsM posA.P_mem)
  have hFsToPosA : HasInjectionIn M (finSubsetsIn M A) posA.P := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun s₁ hs₁ s₂ hs₂ p _ h1 h2 => ?_⟩
    · obtain ⟨hsM, hsSub, hsFin⟩ := (mem_finSubsetsIn hAM).mp hs
      let p := ZFSet.sep (fun z => ∃ x ∈ s, z = ZFSet.pair (ZFSet.pair x ∅) (zfNat.{u} 1))
        (ZFSet.prod (ZFSet.prod A ZFSet.omega.{u}) (zfNat.{u} 2))
      have hpM : p ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ρ 0 = ZFSet.pair (ZFSet.pair x (ρ 2)) (ρ 3)) :=
          PureDelta0.bex 1 (hPP 0 3 4 1)
        have hD1 := hRaw.toDefinable1 (M := M) [s, ∅, zfNat.{u} 1] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem hAM hW) h2M)
      have hpFn : IsFunction p := ⟨fun z hz => by
          obtain ⟨_, x, _, rfl⟩ := ZFSet.mem_sep.mp hz; exact ⟨ZFSet.pair x ∅, zfNat 1, rfl⟩,
        fun u b₁ b₂ hb1 hb2 => by
          obtain ⟨_, _, _, h1⟩ := ZFSet.mem_sep.mp hb1
          obtain ⟨_, _, _, h2⟩ := ZFSet.mem_sep.mp hb2
          exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm⟩
      have hpFin : IsFiniteIn M (dom p) := by
        obtain ⟨k, g, hgM, hgInj, hgSurj⟩ := hsFin
        let g' := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ u ∈ dom p, pr = ZFSet.pair i u ∧
            ∃ x ∈ s, ZFSet.pair i x ∈ g ∧ u = ZFSet.pair x ∅)
          (ZFSet.prod (zfNat.{u} k) (dom p))
        have hg'M : g' ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ i ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair i u ∧ ∃ x ∈ ρ 3,
                ZFSet.pair i x ∈ ρ 4 ∧ u = ZFSet.pair x (ρ 5)) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.isPair 0 8 1)))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k, dom p, s, g, ∅] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega k)
            · exact dom_mem hpM
            · exact hsM
            · exact hgM
            · exact h0M)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ])
            (TransitiveModel.prod_mem (TransitiveModel.trans hW (zfNat_mem_omega k)) (dom_mem hpM))
        have hg'Func : ZFSet.IsFunc (zfNat.{u} k) (dom p) g' := by
          refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
          obtain ⟨x, hix, _⟩ := hgInj.1.2 i hi
          have hxs : x ∈ s := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hix)).2
          have huP : ZFSet.pair x ∅ ∈ dom p := mem_dom.mpr ⟨zfNat 1, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsSub hxs, ZFSet.omega_zero⟩,
              zfNat_mem_iff.mpr (by omega)⟩, x, hxs, rfl⟩⟩
          refine ⟨ZFSet.pair x ∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, huP⟩,
            i, hi, ZFSet.pair x ∅, huP, rfl, x, hxs, hix, rfl⟩, fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, _, hp', x', _, hix', rfl⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [(isFunction_of_isFunc hgInj.1).2 i x' x hix' hix]
        refine ⟨k, g', hg'M, ⟨hg'Func, fun i₁ hi₁ i₂ hi₂ u _ h1 h2 => ?_⟩,
          ⟨hg'Func, fun u hu => ?_⟩⟩
        · obtain ⟨_, _, _, _, _, hp1, x₁, _, hg1, hu1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
          obtain ⟨_, _, _, _, _, hp2, x₂, _, hg2, hu2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
          exact hgInj.2 i₁ hi₁ i₂ hi₂ x₁ (ZFSet.pair_mem_prod.mp (hgInj.1.1 hg1)).2 hg1 hg2
        · obtain ⟨b, hub⟩ := mem_dom.mp hu
          obtain ⟨_, x, hxs, hpeq⟩ := ZFSet.mem_sep.mp hub
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
          obtain ⟨i, hi, hix⟩ := hgSurj.2 x hxs
          exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hu⟩,
            i, hi, ZFSet.pair x ∅, hu, rfl, x, hxs, hix, rfl⟩⟩
      have hpP : p ∈ posA.P := (mem_cohenPoset_P hAM).mpr ⟨hpM, ZFSet.sep_subset, hpFn, hpFin⟩
      refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hpP⟩, s, hs, p, hpP, rfl,
        fun x hx => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hsSub hx, ZFSet.omega_zero⟩, zfNat_mem_iff.mpr (by omega)⟩,
          x, hx, rfl⟩,
        fun z hz => (ZFSet.mem_sep.mp hz).2⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpEq, h1, h2⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      ext z; rw [ZFSet.mem_sep]; constructor
      · intro hz; exact ⟨((mem_cohenPoset_P hAM).mp hp'P).2.1 hz, h2 z hz⟩
      · rintro ⟨_, x, hx, rfl⟩; exact h1 x hx
    · obtain ⟨_, _, _, _, _, hp1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      ext x; constructor
      · intro hx
        obtain ⟨x', hx', hEq⟩ := h2b _ (h1a x hx)
        obtain ⟨h1', _⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp h1').1 ▸ hx'
      · intro hx
        obtain ⟨x', hx', hEq⟩ := h1b _ (h2a x hx)
        obtain ⟨h1', _⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp h1').1 ▸ hx'
  exact hasInjectionIn_trans hFsM posA.P_mem aleph1In_mem hFsToPosA
    (hasInjectionIn_trans posA.P_mem (cohenPoset M (aleph1In M) aleph1In_mem).P_mem aleph1In_mem
      (hasInjectionIn_cohenPoset_of_hasInjectionIn hAM aleph1In_mem hAInj)
      (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)))

/-- The set of limit ordinals below `ω₁^M`. -/
private def limAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep IsLimitOrdinal (aleph1In M)

private theorem limAleph1In_mem : limAleph1In M ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ≠ ∅ ∧ ∀ β ∈ ρ 0, ∃ γ ∈ ρ 0, γ = insert β β) :=
    (PureDelta0.isEmpty 0).not.and (PureDelta0.ball 0 (PureDelta0.bex 1 (PureDelta0.isSucc 1 0)))
  have hD1 := hRaw.toDefinable1 (M := M) [] (fun _ h => by simp at h)
  have hEq : limAleph1In M = ZFSet.sep (fun α => α ≠ ∅ ∧ ∀ β ∈ α, ∃ γ ∈ α, γ = insert β β)
      (aleph1In M) := by
    ext α; simp only [limAleph1In, ZFSet.mem_sep, IsLimitOrdinal]
    refine and_congr_right fun hα => ⟨fun ⟨_, hne, hsucc⟩ =>
      ⟨hne, fun β hβ => ⟨insert β β, hsucc β hβ, rfl⟩⟩,
      fun ⟨hne, hsucc⟩ => ⟨isOrdinal_aleph1In.mem hα, hne,
        fun β hβ => let ⟨γ, hγ, heq⟩ := hsucc β hβ; heq ▸ hγ⟩⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero]) aleph1In_mem

/-- Normalize any `L ∈ M` witnessing `ClubGuessingStarIn M` to a genuine function
`L' : limAleph1In M → funsIn M ω ω₁^M` with `apply L' α = apply L α` on `limAleph1In M`. -/
private theorem normalize_ladder_system {L : ZFSet.{u}} (hLM : L ∈ M)
    (hL : ∀ α ∈ aleph1In M, IsLimitOrdinal α → IsLadder α (apply L α)) :
    ∃ L' ∈ M, ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L' ∧
      ∀ α ∈ limAleph1In M, apply L' α = apply L α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFW1M := TransitiveModel.funsIn_mem hW h1M
  let L' := ZFSet.sep (fun pr => ∃ α ∈ limAleph1In M,
      ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M), pr = ZFSet.pair α f ∧
        (∀ z ∈ f, ∃ y ∈ ran L, ZFSet.pair α y ∈ L ∧ z ∈ y) ∧
        (∀ y ∈ ran L, ZFSet.pair α y ∈ L → ∀ z ∈ y, z ∈ f))
    (ZFSet.prod (limAleph1In M) (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)))
  have hL'M : L' ∈ M := by
    -- Env: `0=pr, 1=Lim1, 2=FW1, 3=L`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair α f ∧
          (∀ z ∈ f, ∃ y ∈ ran (ρ 3), ZFSet.pair α y ∈ ρ 3 ∧ z ∈ y) ∧
          (∀ y ∈ ran (ρ 3), ZFSet.pair α y ∈ ρ 3 → ∀ z ∈ y, z ∈ f)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 3 0 7).and
          (PureDelta0.mem 1 0)))).and
         (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 2 0 6).imp
          (PureDelta0.ball 0 (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [limAleph1In M, TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M), L] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact limAleph1In_mem
        · exact hFW1M
        · exact hLM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem limAleph1In_mem hFW1M)
  have hAppIff : ∀ α f, ((∀ z ∈ f, ∃ y ∈ ran L, ZFSet.pair α y ∈ L ∧ z ∈ y) ∧
      (∀ y ∈ ran L, ZFSet.pair α y ∈ L → ∀ z ∈ y, z ∈ f)) ↔ f = apply L α := fun α f => by
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [apply, ZFSet.mem_sUnion]; constructor
      · intro hz; obtain ⟨y, hyr, hαy, hzy⟩ := h1 z hz
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hαy⟩, hzy⟩
      · rintro ⟨y, hysep, hzy⟩; obtain ⟨hyr, hαy⟩ := ZFSet.mem_sep.mp hysep
        exact h2 y hyr hαy z hzy
    · rintro rfl; refine ⟨fun z hz => ?_, fun y hyr hαy z hzy => ?_⟩
      · obtain ⟨y, hysep, hzy⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨hyr, hαy⟩ := ZFSet.mem_sep.mp hysep; exact ⟨y, hyr, hαy, hzy⟩
      · exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hαy⟩, hzy⟩
  have hL'Func : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L' := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨hα1, hαLim⟩ := ZFSet.mem_sep.mp hα
    have hLad := hL α hα1 hαLim
    have hfIn : apply L α ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M) :=
      (TransitiveModel.mem_funsIn hW h1M).mpr
        ⟨apply_mem hLM (TransitiveModel.trans h1M hα1),
         fun z hz => by
           obtain ⟨n, hn, β, hβ, rfl⟩ := ZFSet.mem_prod.mp (hLad.2.1.1 hz)
           exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hα1 hβ⟩,
         hLad.2.1.2⟩
    refine ⟨apply L α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hfIn⟩,
      α, hα, apply L α, hfIn, rfl, (hAppIff α (apply L α)).mpr rfl⟩, fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (hAppIff α f').mp ⟨h1, h2⟩
  refine ⟨L', hL'M, hL'Func, fun α hα => ?_⟩
  obtain ⟨f, hαf, _⟩ := hL'Func.2 α hα
  obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hαf
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact (apply_eq_of_mem (isFunction_of_isFunc hL'Func) hαf).trans ((hAppIff α f).mp ⟨h1, h2⟩)

/-- The ladder-avoiding forcing poset `P(L)` for a normalized ladder system
`L : limAleph1In M → funsIn M ω ω₁^M`. Conditions are `(a, F) ∈ [ω₁]^{<ω} × [Lim(ω₁)]^{<ω}`, ordered
by `(a', F') ≤ (a, F)` iff `a ⊆ a'`, `F ⊆ F'`, and no element of `a' \ a` lies in `ran (L(α))` for
any `α ∈ F`. -/
private def ladderAvoidPoset (M : Set ZFSet.{u}) [TransitiveModel M] {L : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L) : ForcingPoset M where
  P := ZFSet.prod (finSubsetsIn M (aleph1In M)) (finSubsetsIn M (limAleph1In M))
  le := ZFSet.sep (fun pr =>
      ∃ a' ∈ finSubsetsIn M (aleph1In M), ∃ F' ∈ finSubsetsIn M (limAleph1In M),
      ∃ a ∈ finSubsetsIn M (aleph1In M), ∃ F ∈ finSubsetsIn M (limAleph1In M),
        pr = ZFSet.pair (ZFSet.pair a' F') (ZFSet.pair a F) ∧
        a ⊆ a' ∧ F ⊆ F' ∧
        ∀ ξ ∈ a', ξ ∉ a → ∀ α ∈ F, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair n ξ ∉ apply L α)
    (ZFSet.prod (ZFSet.prod (finSubsetsIn M (aleph1In M)) (finSubsetsIn M (limAleph1In M)))
      (ZFSet.prod (finSubsetsIn M (aleph1In M)) (finSubsetsIn M (limAleph1In M))))
  one := ZFSet.pair ∅ ∅
  P_mem := TransitiveModel.prod_mem (finSubsetsIn_mem aleph1In_mem)
    (finSubsetsIn_mem limAleph1In_mem)
  le_mem := by
    have hF1 := finSubsetsIn_mem (M := M) aleph1In_mem
    have hFL := finSubsetsIn_mem (M := M) limAleph1In_mem
    have hPM := TransitiveModel.prod_mem hF1 hFL
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    -- Env: `0=pr, 1=F1, 2=FL, 3=L, 4=P, 5=ω`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p' ∈ ρ 4, ∃ p ∈ ρ 4, ρ 0 = ZFSet.pair p' p ∧
          ∃ a' ∈ ρ 1, ∃ F' ∈ ρ 2, p' = ZFSet.pair a' F' ∧
          ∃ a ∈ ρ 1, ∃ F ∈ ρ 2, p = ZFSet.pair a F ∧
          (∀ ξ ∈ a, ξ ∈ a') ∧ (∀ α ∈ F, α ∈ F') ∧
          ∀ ξ ∈ a', ξ ∉ a → ∀ α ∈ F, ∀ f ∈ ran (ρ 3), ZFSet.pair α f ∈ ρ 3 →
            ∀ n ∈ ρ 5, ZFSet.pair n ξ ∉ f) :=
      PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
             ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
              (PureDelta0.ball 3 ((PureDelta0.mem 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.ball_ran 11 ((PureDelta0.pair_mem 1 0 12).imp
                  (PureDelta0.ball 14 (PureDelta0.pair_mem 0 3 1).not))))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [finSubsetsIn M (aleph1In M), finSubsetsIn M (limAleph1In M), L,
       ZFSet.prod (finSubsetsIn M (aleph1In M)) (finSubsetsIn M (limAleph1In M)), ZFSet.omega]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hF1
        · exact hFL
        · exact hLM
        · exact hPM
        · exact hW)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨p', _, p, _, hpr, a', ha', F', hF', hp', a, ha, F, hF, hp, haa, hFF, hAv⟩
        refine ⟨a', ha', F', hF', a, ha, F, hF, hp' ▸ hp ▸ hpr, haa, hFF,
          fun ξ hξa' hξa α hαF n hnW => ?_⟩
        have hαLim := ((mem_finSubsetsIn limAleph1In_mem).mp hF).2.1 hαF
        have hPairL := pair_apply_mem (isFunction_of_isFunc hLFunc)
          ((dom_eq_of_isFunc hLFunc).symm ▸ hαLim)
        exact hAv ξ hξa' hξa α hαF (apply L α) (mem_ran.mpr ⟨α, hPairL⟩) hPairL n hnW
      · rintro ⟨a', ha', F', hF', a, ha, F, hF, hpr, haa, hFF, hAv⟩
        refine ⟨ZFSet.pair a' F', ZFSet.pair_mem_prod.mpr ⟨ha', hF'⟩,
          ZFSet.pair a F, ZFSet.pair_mem_prod.mpr ⟨ha, hF⟩, hpr,
          a', ha', F', hF', rfl, a, ha, F, hF, rfl, haa, hFF,
          fun ξ hξa' hξa α hαF f _ hαf n hnW => ?_⟩
        rw [← apply_eq_of_mem (isFunction_of_isFunc hLFunc) hαf]
        exact hAv ξ hξa' hξa α hαF n hnW)
      (TransitiveModel.prod_mem hPM hPM)
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := ZFSet.pair_mem_prod.mpr
    ⟨(mem_finSubsetsIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩,
     (mem_finSubsetsIn limAleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩⟩
  le_refl p hp := by
    obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, a, ha, F, hF, a, ha, F, hF, rfl,
      fun _ h => h, fun _ h => h, fun _ h hnot => (hnot h).elim⟩
  le_trans p q r hpq hqr := by
    obtain ⟨_, a'', ha'', F'', hF'', a', ha', F', hF', h1, haa1, hFF1, hAv1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨_, a'2, _, F'2, _, a, ha, F, hF, h2, haa2, hFF2, hAv2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, h1r⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h2l, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h1r.symm.trans h2l)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha'', hF''⟩, ZFSet.pair_mem_prod.mpr ⟨ha, hF⟩⟩,
      a'', ha'', F'', hF'', a, ha, F, hF, rfl,
      fun ξ hξ => haa1 (haa2 hξ), fun α hα => hFF1 (hFF2 hα), fun ξ hξa'' hξa α hαF n hnW => ?_⟩
    by_cases hξa' : ξ ∈ a'
    · exact hAv2 ξ hξa' hξa α hαF n hnW
    · exact hAv1 ξ hξa'' hξa' α (hFF2 hαF) n hnW
  le_one p hp := by
    obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    have h01 : (∅ : ZFSet.{u}) ∈ finSubsetsIn M (aleph1In M) :=
      (mem_finSubsetsIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    have h0L : (∅ : ZFSet.{u}) ∈ finSubsetsIn M (limAleph1In M) :=
      (mem_finSubsetsIn limAleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h01, h0L⟩⟩,
      a, ha, F, hF, ∅, h01, ∅, h0L, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ _ _ α hα => (ZFSet.notMem_empty _ hα).elim⟩

private theorem ladderAvoidPoset_le_iff {L a' F' a F : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (ha' : a' ∈ finSubsetsIn M (aleph1In M)) (hF' : F' ∈ finSubsetsIn M (limAleph1In M))
    (ha : a ∈ finSubsetsIn M (aleph1In M)) (hF : F ∈ finSubsetsIn M (limAleph1In M)) :
    (ladderAvoidPoset M hLM hLFunc).Le (ZFSet.pair a' F') (ZFSet.pair a F) ↔
      a ⊆ a' ∧ F ⊆ F' ∧
        ∀ ξ ∈ a', ξ ∉ a → ∀ α ∈ F, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair n ξ ∉ apply L α := by
  rw [ForcingPoset.Le]; simp only [ladderAvoidPoset]
  constructor
  · intro hle
    obtain ⟨_, a'1, _, F'1, _, a1, _, F1, _, hEq, haa, hFF, hAv⟩ := ZFSet.mem_sep.mp hle
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨haa, hFF, hAv⟩
  · rintro ⟨haa, hFF, hAv⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha', hF'⟩, ZFSet.pair_mem_prod.mpr ⟨ha, hF⟩⟩,
      a', ha', F', hF', a, ha, F, hF, rfl, haa, hFF, hAv⟩

/-- `|ladderAvoidPoset| ≤ ℵ₁` inside `M`. -/
private theorem ladderAvoidPoset_P_inj {L : ZFSet.{u}} (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L) :
    HasInjectionIn M (ladderAvoidPoset M hLM hLFunc).P (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hF1M := finSubsetsIn_mem (M := M) h1M
  have hFLM := finSubsetsIn_mem (M := M) limAleph1In_mem
  exact hasInjectionIn_trans (TransitiveModel.prod_mem hF1M hFLM)
    (TransitiveModel.prod_mem h1M h1M) h1M
    (hasInjectionIn_prod_map hF1M hFLM h1M h1M
      (hasInjectionIn_finSubsetsIn_aleph1 h1M (hasInjectionIn_refl h1M))
      (hasInjectionIn_finSubsetsIn_aleph1 limAleph1In_mem
        (hasInjectionIn_of_subset limAleph1In_mem ZFSet.sep_subset)))
    (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))

/-- Helper: given an uncountable `W ∈ M` with pairwise disjoint petals `a \ r` (`a ⊆ ω₁`), the
subset of `W` whose petal hits a countable ordinal `δ ∈ ω₁` is countable, so `W` minus that
subset remains uncountable. -/
private theorem ladderAvoid_thin_above_ord {W r δ : ZFSet.{u}}
    (hWM : W ∈ M) (hrM : r ∈ M) (hδ1 : δ ∈ aleph1In M) (hWUnc : ¬ IsCountableIn M W)
    (hDisj : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W → ZFSet.pair a₂ F₂ ∈ W →
      ZFSet.pair a₁ F₁ ≠ ZFSet.pair a₂ F₂ → ∀ ξ ∈ a₁, ξ ∉ r → ξ ∈ a₂ → False) :
    let W' := ZFSet.sep (fun p => ∀ a F, p = ZFSet.pair a F → ∀ ξ ∈ a, ξ ∉ r → ξ ∉ δ) W
    W' ∈ M ∧ ¬ IsCountableIn M W' := by
  have hδM : δ ∈ M := TransitiveModel.trans aleph1In_mem hδ1
  let Hit := ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ ∃ ξ ∈ a, ξ ∉ r ∧ ξ ∈ δ) W
  have hHitM : Hit ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a F, ρ 0 = ZFSet.pair a F ∧ ∃ ξ ∈ a, ξ ∉ ρ 1 ∧ ξ ∈ ρ 2) :=
      PureDelta0.bex_pair 0 (PureDelta0.bex 1 ((PureDelta0.mem 0 4).not.and (PureDelta0.mem 0 5)))
    have hD1 := hRaw.toDefinable1 (M := M) [r, δ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hWM
  -- Map each `p = (a, F) ∈ Hit` to the `∈`-least `ξ ∈ (a \ r) ∩ δ`: injective into countable `δ`!
  let m := ZFSet.sep (fun pr => ∃ p ∈ Hit, ∃ ξ ∈ δ, pr = ZFSet.pair p ξ ∧
      ∃ a F, p = ZFSet.pair a F ∧ ξ ∈ a ∧ ξ ∉ r ∧ ∀ ξ' ∈ ξ, ξ' ∈ a → ξ' ∈ r)
    (ZFSet.prod Hit δ)
  have hmM : m ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair p ξ ∧
          ∃ a F, p = ZFSet.pair a F ∧ ξ ∈ a ∧ ξ ∉ ρ 3 ∧ ∀ ξ' ∈ ξ, ξ' ∈ a → ξ' ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_pair 1 ((PureDelta0.mem 2 1).and ((PureDelta0.mem 2 7).not.and
          (PureDelta0.ball 2 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 8))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Hit, δ, r] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hHitM hδM)
  have hHitCnt : IsCountableIn M Hit := by
    refine isCountableIn_of_hasInjectionIn hHitM hδM ⟨m, hmM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩,
      fun p₁ hp₁ p₂ hp₂ ξ _ h1 h2 => ?_⟩ (isCountableIn_of_mem_aleph1In hδ1)
    · obtain ⟨_, a, F, rfl, ξ₀, hξ₀a, hξ₀r, hξ₀δ⟩ := ZFSet.mem_sep.mp hp
      let S : Set Ordinal.{u} := { rk | ∃ ξ ∈ δ, rk = ξ.rank ∧ ξ ∈ a ∧ ξ ∉ r }
      obtain ⟨ξ, hξδ, hξrk, hξa, hξr⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀δ, rfl, hξ₀a, hξ₀r⟩
      have hMin : ∀ ξ' ∈ ξ, ξ' ∈ a → ξ' ∈ r := fun ξ' hξ' hξ'a => by
        by_contra hξ'r
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ', (isOrdinal_aleph1In.mem hδ1).isTransitive _ hξδ hξ', rfl, hξ'a, hξ'r⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hξδ⟩, ZFSet.pair a F, hp,
        ξ, hξδ, rfl, a, F, rfl, hξa, hξr, hMin⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, hξ'δ, hpeq, a', F', hpeq', hξ'a, hξ'r, hMin'⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq'
      rcases ZFSet.IsOrdinal.mem_trichotomous ((isOrdinal_aleph1In.mem hδ1).mem hξ'δ)
          ((isOrdinal_aleph1In.mem hδ1).mem hξδ) with hlt | heq | hgt
      · exact (hξ'r (hMin ξ' hlt hξ'a)).elim
      · exact heq
      · exact (hξr (hMin' ξ hgt hξa)).elim
    · obtain ⟨_, _, _, _, _, hp1, a₁, F₁, rfl, hξa₁, hξr, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, a₂, F₂, rfl, hξa₂, _, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      by_contra hne
      exact hDisj a₁ F₁ a₂ F₂ (ZFSet.sep_subset hp₁) (ZFSet.sep_subset hp₂) hne ξ hξa₁ hξr hξa₂
  let W' := ZFSet.sep (fun p => ∀ a F, p = ZFSet.pair a F → ∀ ξ ∈ a, ξ ∉ r → ξ ∉ δ) W
  have hW'Eq : W' = W \ Hit := by
    ext p; simp only [W', Hit, ZFSet.mem_sep, ZFSet.mem_sdiff]
    refine and_congr_right fun hp => ⟨fun h ⟨_, a, F, heq, ξ, hξa, hξr, hξδ⟩ =>
      h a F heq ξ hξa hξr hξδ, fun h a F heq ξ hξa hξr hξδ => h ⟨hp, a, F, heq, ξ, hξa, hξr, hξδ⟩⟩
  have hW'M : W' ∈ M := hW'Eq ▸ TransitiveModel.sdiff_mem hWM hHitM
  refine ⟨hW'M, fun hW'Cnt => hWUnc ?_⟩
  have hWEq : W = W' ∪ Hit := by
    rw [hW'Eq]; ext p; simp only [ZFSet.mem_union, ZFSet.mem_sdiff]
    refine ⟨fun hp => ?_, fun h => h.elim (fun h1 => h1.1) (fun h2 => ZFSet.sep_subset h2)⟩
    by_cases h : p ∈ Hit
    · exact Or.inr h
    · exact Or.inl ⟨hp, h⟩
  exact hWEq ▸ isCountableIn_union hW'M hHitM hW'Cnt hHitCnt

/-- Step 1–2 of `ladderAvoid_ccc_delta_step`: bound `FStar` by `δ₀ ∈ ω₁`, thin `W₂` to an
uncountable `W₃' ⊆ W₂` whose petals `a \ aStar` are nonempty and avoid `δ₀`, pick an injection
`h : ω₁ ↪ W₃'`, and bound `⋃_{n ∈ ω} (a_n ∪ F_n)` by `δ ∈ ω₁`. -/
private theorem ladderAvoid_delta_thin_and_bound {L W₂ aStar FStar : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hW₂M : W₂ ∈ M) (hW₂Sub : W₂ ⊆ (ladderAvoidPoset M hLM hLFunc).P)
    (hW₂Unc : ¬ IsCountableIn M W₂) (haStarM : aStar ∈ M) (hFStarM : FStar ∈ M)
    (hFStarSub : FStar ⊆ aleph1In M) (hFStarFin : IsFiniteIn M FStar)
    (hDelta : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₂ → ZFSet.pair a₂ F₂ ∈ W₂ →
      ZFSet.pair a₁ F₁ ≠ ZFSet.pair a₂ F₂ → a₁ ≠ a₂ ∧ a₁ ∩ a₂ = aStar ∧ F₁ ∩ F₂ = FStar) :
    ∃ δ₀ W₃' h δ : ZFSet.{u},
      δ₀ ∈ aleph1In M ∧ (∀ α ∈ FStar, α ∈ δ₀) ∧
      W₃' ∈ M ∧ ¬ IsCountableIn M W₃' ∧ W₃' ⊆ W₂ ∧
      (∀ a F, ZFSet.pair a F ∈ W₃' → ∀ ξ ∈ a, ξ ∉ aStar → ξ ∉ δ₀) ∧
      (∀ F, ZFSet.pair aStar F ∉ W₃') ∧
      h ∈ M ∧ IsInjection (aleph1In M) W₃' h ∧
      δ ∈ aleph1In M ∧
      (∀ n ∈ ZFSet.omega.{u}, ∀ a F, ZFSet.pair n (ZFSet.pair a F) ∈ h →
        ∀ x, (x ∈ a ∨ x ∈ F) → x ∈ δ) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨δ₀, hδ₀1, hδ₀Bound⟩ := exists_bound_of_isCountableIn_aleph1 hFStarM hFStarSub
    (isCountableIn_of_isFiniteIn hFStarM hFStarFin)
  obtain ⟨hW₃M, hW₃Unc⟩ := ladderAvoid_thin_above_ord hW₂M haStarM hδ₀1 hW₂Unc
    (fun a₁ F₁ a₂ F₂ h1 h2 hne ξ hξ1 hξr hξ2 => hξr ((hDelta a₁ F₁ a₂ F₂ h1 h2 hne).2.1 ▸
      ZFSet.mem_inter.mpr ⟨hξ1, hξ2⟩))
  let W₃ := ZFSet.sep (fun p => ∀ a F, p = ZFSet.pair a F → ∀ ξ ∈ a, ξ ∉ aStar → ξ ∉ δ₀) W₂
  change W₃ ∈ M at hW₃M
  change ¬ IsCountableIn M W₃ at hW₃Unc
  let Bad0 := ZFSet.sep (fun p => ∃ F, p = ZFSet.pair aStar F) W₃
  have hBad0M : Bad0 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ a F, ρ 0 = ZFSet.pair a F ∧ a = ρ 1) :=
      PureDelta0.bex_pair 0 (PureDelta0.eq 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [aStar] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ haStarM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨a, F, hp, ha⟩ => ⟨F, ha ▸ hp⟩, fun ⟨F, hp⟩ => ⟨aStar, F, hp, rfl⟩⟩) hW₃M
  have hBad0Cnt : IsCountableIn M Bad0 := by
    rcases ZFSet.eq_empty_or_nonempty Bad0 with h0 | ⟨p₀, hp₀⟩
    · exact h0 ▸ isCountableIn_empty
    · have hEq : Bad0 = {p₀} := by
        ext p; rw [ZFSet.mem_singleton]; constructor
        · intro hp
          obtain ⟨hpW₃, F, rfl⟩ := ZFSet.mem_sep.mp hp
          obtain ⟨hp₀W₃, F₀, hp₀Eq⟩ := ZFSet.mem_sep.mp hp₀
          by_contra hne
          exact (hDelta aStar F aStar F₀ (ZFSet.sep_subset hpW₃)
            (hp₀Eq ▸ ZFSet.sep_subset hp₀W₃) (hp₀Eq ▸ hne)).1 rfl
        · rintro rfl; exact hp₀
      exact hEq ▸ isCountableIn_singleton (TransitiveModel.trans hBad0M hp₀)
  let W₃' := W₃ \ Bad0
  have hW₃'M : W₃' ∈ M := TransitiveModel.sdiff_mem hW₃M hBad0M
  have hW₃'SubW₃ : W₃' ⊆ W₃ := fun _ h => (ZFSet.mem_sdiff.mp h).1
  have hW₃'SubW₂ : W₃' ⊆ W₂ := fun _ h => ZFSet.sep_subset (hW₃'SubW₃ h)
  have hW₃'Unc : ¬ IsCountableIn M W₃' := fun hCnt => hW₃Unc (by
    have hEq : W₃ = W₃' ∪ Bad0 := by
      ext p; simp only [W₃', ZFSet.mem_union, ZFSet.mem_sdiff]
      refine ⟨fun hp => ?_, fun h => h.elim (fun h1 => h1.1) (fun h2 => ZFSet.sep_subset h2)⟩
      by_cases h : p ∈ Bad0
      · exact Or.inr h
      · exact Or.inl ⟨hp, h⟩
    exact hEq ▸ isCountableIn_union hW₃'M hBad0M hCnt hBad0Cnt)
  obtain ⟨h, hhM, hhInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hW₃'M hW₃'Unc
  let γ := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u}, ∃ a F, ZFSet.pair n (ZFSet.pair a F) ∈ h ∧
      (x ∈ a ∨ x ∈ F)) (aleph1In M)
  have hγM : γ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ p ∈ ran (ρ 2), ZFSet.pair n p ∈ ρ 2 ∧
          ∃ a F, p = ZFSet.pair a F ∧ (ρ 0 ∈ a ∨ ρ 0 ∈ F)) :=
      PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex_pair 0 ((PureDelta0.mem 4 1).or (PureDelta0.mem 4 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, h] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨n, hn, p, _, hnp, a, F, hp, hor⟩ => ⟨n, hn, a, F, hp ▸ hnp, hor⟩,
        fun ⟨n, hn, a, F, hnp, hor⟩ => ⟨n, hn, ZFSet.pair a F, mem_ran.mpr ⟨n, hnp⟩, hnp, a, F,
          rfl, hor⟩⟩) h1M
  have hγCnt : IsCountableIn M γ := by
    let fib := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ S ∈ TransitiveModel.powersetIn M γ,
        pr = ZFSet.pair n S ∧ ∃ p ∈ ran h, ZFSet.pair n p ∈ h ∧ ∃ a F, p = ZFSet.pair a F ∧
          (∀ x ∈ S, x ∈ a ∨ x ∈ F) ∧ (∀ x ∈ a, x ∈ S) ∧ (∀ x ∈ F, x ∈ S))
      (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M γ))
    have hFibM : fib ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair n S ∧ ∃ p ∈ ran (ρ 3), ZFSet.pair n p ∈ ρ 3 ∧
            ∃ a F, p = ZFSet.pair a F ∧
              (∀ x ∈ S, x ∈ a ∨ x ∈ F) ∧ (∀ x ∈ a, x ∈ S) ∧ (∀ x ∈ F, x ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
            (PureDelta0.bex_pair 0
              ((PureDelta0.ball 3 ((PureDelta0.mem 0 2).or (PureDelta0.mem 0 1))).and
               ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
                (PureDelta0.ball 0 (PureDelta0.mem 0 4)))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, TransitiveModel.powersetIn M γ, h]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hW
          · exact TransitiveModel.powersetIn_mem hγM
          · exact hhM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hW (TransitiveModel.powersetIn_mem hγM))
    have hFibFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran fib) fib := by
      refine ⟨fun z hz => ?_, fun n hn => ?_⟩
      · obtain ⟨n, hn, S, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩
      · obtain ⟨p, hnp, _⟩ := hhInj.1.2 n (omega_subset_aleph1In hn)
        have hpW := hW₃'SubW₂ (ZFSet.pair_mem_prod.mp (hhInj.1.1 hnp)).2
        obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hW₂Sub hpW)
        obtain ⟨haM, ha1, _⟩ := (mem_finSubsetsIn h1M).mp ha
        obtain ⟨hFM, hFL, _⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF
        have hSP : a ∪ F ∈ TransitiveModel.powersetIn M γ :=
          (TransitiveModel.mem_powersetIn hγM).mpr
            ⟨TransitiveModel.union_mem haM hFM, fun x hx => ZFSet.mem_sep.mpr
              ⟨(ZFSet.mem_union.mp hx).elim (fun h1 => ha1 h1)
                (fun h2 => ZFSet.sep_subset (hFL h2)),
               n, hn, a, F, hnp, ZFSet.mem_union.mp hx⟩⟩
        refine ⟨a ∪ F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hSP⟩, n, hn, a ∪ F, hSP,
          rfl, ZFSet.pair a F, mem_ran.mpr ⟨n, hnp⟩, hnp, a, F, rfl,
          fun x hx => ZFSet.mem_union.mp hx, fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
          fun x hx => ZFSet.mem_union.mpr (Or.inr hx)⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', p', _, hnp', a', F', rfl, h1, h2, h3⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hhInj.1).2 n _ _ hnp' hnp)
        ext x; rw [ZFSet.mem_union]; exact ⟨h1 x, fun h => h.elim (h2 x) (h3 x)⟩
    have hγEq : γ = ZFSet.sUnion (ran fib) := by
      ext x; rw [ZFSet.mem_sUnion]; constructor
      · intro hx
        obtain ⟨_, n, hn, a, F, hnp, hor⟩ := ZFSet.mem_sep.mp hx
        obtain ⟨S, hnS, _⟩ := hFibFunc.2 n hn
        obtain ⟨_, _, _, _, _, hp', p', _, hnp', a', F', rfl, _, h2, h3⟩ := ZFSet.mem_sep.mp hnS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hhInj.1).2 n _ _ hnp' hnp)
        exact ⟨S, mem_ran.mpr ⟨n, hnS⟩, hor.elim (h2 x) (h3 x)⟩
      · rintro ⟨S, hS, hxS⟩
        obtain ⟨n, hnS⟩ := mem_ran.mp hS
        have hSP := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hnS).1).2
        exact ((TransitiveModel.mem_powersetIn hγM).mp hSP).2 hxS
    rw [hγEq]
    have hRanCnt : IsCountableIn M (ran fib) :=
      isCountableIn_of_hasSurjectionIn (ran_mem hFibM) hW ⟨fib, hFibM, hFibFunc, fun S hS =>
        let ⟨n, hnS⟩ := mem_ran.mp hS
        ⟨n, (ZFSet.pair_mem_prod.mp (hFibFunc.1 hnS)).1, hnS⟩⟩ (hasInjectionIn_refl hW)
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hFibM) hRanCnt fun S hS => ?_
    obtain ⟨n, hnS⟩ := mem_ran.mp hS
    obtain ⟨_, _, _, _, hSP, hp', p, _, hnp, a, F, rfl, h1, h2, h3⟩ := ZFSet.mem_sep.mp hnS
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hSEq : S = a ∪ F := ZFSet.ext fun x => by
      rw [ZFSet.mem_union]; exact ⟨h1 x, fun h => h.elim (h2 x) (h3 x)⟩
    have hpW := hW₃'SubW₂ (ZFSet.pair_mem_prod.mp (hhInj.1.1 hnp)).2
    obtain ⟨ha, hF⟩ := ZFSet.pair_mem_prod.mp (hW₂Sub hpW)
    obtain ⟨haM, _, haFin⟩ := (mem_finSubsetsIn h1M).mp ha
    obtain ⟨hFM, _, hFFin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF
    rw [hSEq]
    exact isCountableIn_union haM hFM (isCountableIn_of_isFiniteIn haM haFin)
      (isCountableIn_of_isFiniteIn hFM hFFin)
  obtain ⟨δ, hδ1, hδBound⟩ := exists_bound_of_isCountableIn_aleph1 hγM ZFSet.sep_subset hγCnt
  refine ⟨δ₀, W₃', h, δ, hδ₀1, hδ₀Bound, hW₃'M, hW₃'Unc, hW₃'SubW₂,
    fun a F hp => (ZFSet.mem_sep.mp (hW₃'SubW₃ hp)).2 a F rfl,
    fun F hp => (ZFSet.mem_sdiff.mp hp).2 (ZFSet.mem_sep.mpr ⟨hW₃'SubW₃ hp, F, rfl⟩),
    hhM, hhInj, hδ1, fun n hn a F hnp x hx => hδBound x (ZFSet.mem_sep.mpr ⟨?_, n, hn, a, F, hnp,
      hx⟩)⟩
  obtain ⟨ha, hF⟩ := ZFSet.pair_mem_prod.mp (hW₂Sub (hW₃'SubW₂
    (ZFSet.pair_mem_prod.mp (hhInj.1.1 hnp)).2))
  exact hx.elim (fun h1 => ((mem_finSubsetsIn h1M).mp ha).2.1 h1)
    (fun h2 => ZFSet.sep_subset (((mem_finSubsetsIn limAleph1In_mem).mp hF).2.1 h2))

/-- Step 3 of `ladderAvoid_ccc_delta_step`: pick `(aη, Fη) ∈ W₃'` whose petals `aη \ aStar` and
`Fη \ FStar` both avoid a given countable ordinal `δ' ∈ ω₁`. -/
private theorem ladderAvoid_delta_pick_above {L W₃' aStar FStar δ' : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hW₃'M : W₃' ∈ M) (hW₃'Sub : W₃' ⊆ (ladderAvoidPoset M hLM hLFunc).P)
    (hW₃'Unc : ¬ IsCountableIn M W₃') (haStarM : aStar ∈ M) (hFStarM : FStar ∈ M)
    (hδ'1 : δ' ∈ aleph1In M)
    (hDelta : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₃' → ZFSet.pair a₂ F₂ ∈ W₃' →
      ZFSet.pair a₁ F₁ ≠ ZFSet.pair a₂ F₂ → a₁ ∩ a₂ = aStar ∧ F₁ ∩ F₂ = FStar) :
    ∃ aη Fη : ZFSet.{u}, ZFSet.pair aη Fη ∈ W₃' ∧
      (∀ ξ ∈ aη, ξ ∉ aStar → ξ ∉ δ') ∧ (∀ β ∈ Fη, β ∉ FStar → β ∉ δ') := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hW₄M, hW₄Unc⟩ := ladderAvoid_thin_above_ord hW₃'M haStarM hδ'1 hW₃'Unc
    (fun a₁ F₁ a₂ F₂ h1 h2 hne ξ hξ1 hξr hξ2 =>
      hξr ((hDelta a₁ F₁ a₂ F₂ h1 h2 hne).1 ▸ ZFSet.mem_inter.mpr ⟨hξ1, hξ2⟩))
  let W₄ := ZFSet.sep (fun p => ∀ a F, p = ZFSet.pair a F → ∀ ξ ∈ a, ξ ∉ aStar → ξ ∉ δ') W₃'
  change W₄ ∈ M at hW₄M
  change ¬ IsCountableIn M W₄ at hW₄Unc
  let HitF := ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ ∃ β ∈ F, β ∉ FStar ∧ β ∈ δ') W₄
  have hHitFM : HitF ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a F, ρ 0 = ZFSet.pair a F ∧ ∃ β ∈ F, β ∉ ρ 1 ∧ β ∈ ρ 2) :=
      PureDelta0.bex_pair 0 (PureDelta0.bex 0 ((PureDelta0.mem 0 4).not.and (PureDelta0.mem 0 5)))
    have hD1 := hRaw.toDefinable1 (M := M) [FStar, δ'] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hFStarM
      · exact TransitiveModel.trans h1M hδ'1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hW₄M
  have hHitFCnt : IsCountableIn M HitF := by
    have hδ'M : δ' ∈ M := TransitiveModel.trans h1M hδ'1
    let mF := ZFSet.sep (fun pr => ∃ p ∈ HitF, ∃ β ∈ δ', pr = ZFSet.pair p β ∧
        ∃ a F, p = ZFSet.pair a F ∧ β ∈ F ∧ β ∉ FStar ∧ ∀ β' ∈ β, β' ∈ F → β' ∈ FStar)
      (ZFSet.prod HitF δ')
    have hmFM : mF ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ β ∈ ρ 2, ρ 0 = ZFSet.pair p β ∧
            ∃ a F, p = ZFSet.pair a F ∧ β ∈ F ∧ β ∉ ρ 3 ∧ ∀ β' ∈ β, β' ∈ F → β' ∈ ρ 3) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_pair 1 ((PureDelta0.mem 2 0).and ((PureDelta0.mem 2 7).not.and
            (PureDelta0.ball 2 ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 8))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [HitF, δ', FStar] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hHitFM hδ'M)
    refine isCountableIn_of_hasInjectionIn hHitFM hδ'M
      ⟨mF, hmFM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ β _ h1 h2 => ?_⟩
      (isCountableIn_of_mem_aleph1In hδ'1)
    · obtain ⟨_, a, F, rfl, β₀, hβ₀F, hβ₀r, hβ₀δ⟩ := ZFSet.mem_sep.mp hp
      let S : Set Ordinal.{u} := { rk | ∃ β ∈ δ', rk = β.rank ∧ β ∈ F ∧ β ∉ FStar }
      obtain ⟨β, hβδ, hβrk, hβF, hβr⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β₀.rank, β₀, hβ₀δ, rfl, hβ₀F, hβ₀r⟩
      have hMin : ∀ β' ∈ β, β' ∈ F → β' ∈ FStar := fun β' hβ' hβ'F => by
        by_contra hβ'r
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β', (isOrdinal_aleph1In.mem hδ'1).isTransitive _ hβδ hβ', rfl, hβ'F, hβ'r⟩
          (hβrk ▸ ZFSet.rank_lt_of_mem hβ')
      refine ⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hβδ⟩, ZFSet.pair a F, hp,
        β, hβδ, rfl, a, F, rfl, hβF, hβr, hMin⟩, fun β' hβ' => ?_⟩
      obtain ⟨_, _, _, _, hβ'δ, hpeq, a', F', hpeq', hβ'F, hβ'r, hMin'⟩ := ZFSet.mem_sep.mp hβ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq'
      rcases ZFSet.IsOrdinal.mem_trichotomous ((isOrdinal_aleph1In.mem hδ'1).mem hβ'δ)
          ((isOrdinal_aleph1In.mem hδ'1).mem hβδ) with hlt | heq | hgt
      · exact (hβ'r (hMin β' hlt hβ'F)).elim
      · exact heq
      · exact (hβr (hMin' β hgt hβF)).elim
    · obtain ⟨_, _, _, _, _, hp1, a₁, F₁, rfl, hβF₁, hβr, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, a₂, F₂, rfl, hβF₂, _, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      by_contra hne
      have h1W := ZFSet.sep_subset (ZFSet.sep_subset hp₁)
      have h2W := ZFSet.sep_subset (ZFSet.sep_subset hp₂)
      exact hβr ((hDelta a₁ F₁ a₂ F₂ h1W h2W hne).2 ▸ ZFSet.mem_inter.mpr ⟨hβF₁, hβF₂⟩)
  have hExEta : ∃ pη ∈ W₄, pη ∉ HitF := by
    by_contra hAll; push Not at hAll
    exact hW₄Unc (isCountableIn_of_hasInjectionIn hW₄M hHitFM
      (hasInjectionIn_of_subset hW₄M hAll) hHitFCnt)
  obtain ⟨pη, hpηW₄, hpηNotHitF⟩ := hExEta
  have hpηW₃' := ZFSet.sep_subset hpηW₄
  obtain ⟨aη, _, Fη, _, rfl⟩ := ZFSet.mem_prod.mp (hW₃'Sub hpηW₃')
  exact ⟨aη, Fη, hpηW₃', (ZFSet.mem_sep.mp hpηW₄).2 aη Fη rfl,
    fun β hβFη hβNot hβδ' => hpηNotHitF (ZFSet.mem_sep.mpr
      ⟨hpηW₄, aη, Fη, rfl, β, hβFη, hβNot, hβδ'⟩)⟩

/-- Unified `Δ`-system step for `ladderAvoidPoset_hasCCC`: given an uncountable `W₂ ⊆ P(L)` whose
first coordinates form a `Δ`-system with root `aStar` (all distinct) and whose second coordinates
satisfy `F₁ ∩ F₂ = FStar` for distinct elements (covering both constant `F = FStar` and a
`Δ`-system of `F`'s), produces two distinct compatible conditions in `W₂`. -/
private theorem ladderAvoid_ccc_delta_step {L W₂ aStar FStar : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hLad : ∀ α ∈ limAleph1In M, IsLadder α (apply L α))
    (hW₂M : W₂ ∈ M) (hW₂Sub : W₂ ⊆ (ladderAvoidPoset M hLM hLFunc).P)
    (hW₂Unc : ¬ IsCountableIn M W₂) (haStarM : aStar ∈ M) (hFStarM : FStar ∈ M)
    (hFStarSub : FStar ⊆ aleph1In M) (hFStarFin : IsFiniteIn M FStar)
    (hDelta : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₂ → ZFSet.pair a₂ F₂ ∈ W₂ →
      ZFSet.pair a₁ F₁ ≠ ZFSet.pair a₂ F₂ → a₁ ≠ a₂ ∧ a₁ ∩ a₂ = aStar ∧ F₁ ∩ F₂ = FStar) :
    ∃ p₁ ∈ W₂, ∃ p₂ ∈ W₂, p₁ ≠ p₂ ∧ (ladderAvoidPoset M hLM hLFunc).Compat p₁ p₂ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨δ₀, W₃', h, δ, hδ₀1, hδ₀Bound, hW₃'M, hW₃'Unc, hW₃'SubW₂, hW₃'Above, hW₃'NeRoot,
    _, hhInj, hδ1, hδBound⟩ := ladderAvoid_delta_thin_and_bound hLM hLFunc hW₂M hW₂Sub hW₂Unc
      haStarM hFStarM hFStarSub hFStarFin hDelta
  let δ' := insert δ δ
  have hδ'1 : δ' ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 δ hδ1
  obtain ⟨aη, Fη, hpηW₃', haηAbove, hFηAbove⟩ := ladderAvoid_delta_pick_above hLM hLFunc hW₃'M
    (fun p hp => hW₂Sub (hW₃'SubW₂ hp)) hW₃'Unc haStarM hFStarM hδ'1
    (fun a₁ F₁ a₂ F₂ h1 h2 hne => (hDelta a₁ F₁ a₂ F₂ (hW₃'SubW₂ h1) (hW₃'SubW₂ h2) hne).2)
  have hpηW₂ : ZFSet.pair aη Fη ∈ W₂ := hW₃'SubW₂ hpηW₃'
  obtain ⟨haη, hFη⟩ := ZFSet.pair_mem_prod.mp (hW₂Sub hpηW₂)
  obtain ⟨haηM, haη1, haηFin⟩ := (mem_finSubsetsIn h1M).mp haη
  obtain ⟨hFηM, hFηL, hFηFin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hFη
  have hFηDiffFin : IsFiniteIn M (Fη \ FStar) := isFiniteIn_of_subset
    (TransitiveModel.sdiff_mem hFηM hFStarM) hFηM (fun _ h => (ZFSet.mem_sdiff.mp h).1) hFηFin
  obtain ⟨m, gF, _, hgFInj, hgFSurj⟩ := hFηDiffFin
  -- Meta-level `Fin (K + 1)` pigeonhole on the initial segments `L(β_i) ↾ k_i` below `δ`.
  let βOf : Fin m → ZFSet.{u} := fun i => apply gF (zfNat i.val)
  have hβMem : ∀ i : Fin m, βOf i ∈ Fη \ FStar := fun i =>
    apply_mem_codomain hgFInj.1 (zfNat_mem_iff.mpr i.isLt)
  have hδLtβ : ∀ i : Fin m, δ ∈ βOf i := by
    intro i
    obtain ⟨hβFη, hβNotStar⟩ := ZFSet.mem_sdiff.mp (hβMem i)
    have hβ1 : βOf i ∈ aleph1In M := ZFSet.sep_subset (hFηL hβFη)
    have hNotInδ' : βOf i ∉ δ' := hFηAbove (βOf i) hβFη hβNotStar
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hδ1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | heq | hgt
    · exact hlt
    · exact (hNotInδ' (heq ▸ ZFSet.mem_insert _ _)).elim
    · exact (hNotInδ' (ZFSet.mem_insert_of_mem _ hgt)).elim
  have hExK : ∀ i : Fin m, ∃ k : ℕ, δ ∈ apply (apply L (βOf i)) (zfNat k) := by
    intro i
    have hβLim : βOf i ∈ limAleph1In M := hFηL (ZFSet.mem_sdiff.mp (hβMem i)).1
    obtain ⟨nW, hnW, hδn⟩ := (hLad (βOf i) hβLim).2.2.2 δ (hδLtβ i)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    exact ⟨k, hδn⟩
  let kOf : Fin m → ℕ := fun i => Classical.choose (hExK i)
  have hkOfSpec : ∀ i : Fin m, δ ∈ apply (apply L (βOf i)) (zfNat (kOf i)) :=
    fun i => Classical.choose_spec (hExK i)
  let K : ℕ := Finset.univ.sum kOf
  have hUnpack : ∀ n : ℕ, ∃ a F, ZFSet.pair (zfNat n) (ZFSet.pair a F) ∈ h ∧
      ZFSet.pair a F ∈ W₃' := by
    intro n
    obtain ⟨p, hnp, _⟩ := hhInj.1.2 (zfNat n) (omega_subset_aleph1In (zfNat_mem_omega n))
    have hpW₃' := (ZFSet.pair_mem_prod.mp (hhInj.1.1 hnp)).2
    obtain ⟨a, _, F, _, rfl⟩ := ZFSet.mem_prod.mp (hW₂Sub (hW₃'SubW₂ hpW₃'))
    exact ⟨a, F, hnp, hpW₃'⟩
  let aOf : ℕ → ZFSet.{u} := fun n => Classical.choose (hUnpack n)
  let FOf : ℕ → ZFSet.{u} := fun n => Classical.choose (Classical.choose_spec (hUnpack n))
  have hOfSpec : ∀ n : ℕ, ZFSet.pair (zfNat n) (ZFSet.pair (aOf n) (FOf n)) ∈ h ∧
      ZFSet.pair (aOf n) (FOf n) ∈ W₃' :=
    fun n => Classical.choose_spec (Classical.choose_spec (hUnpack n))
  have hExGoodN : ∃ n : Fin (K + 1), ∀ i : Fin m, ∀ j : Fin (kOf i),
      apply (apply L (βOf i)) (zfNat j.val) ∈ aOf n.val →
      apply (apply L (βOf i)) (zfNat j.val) ∈ aStar := by
    by_contra hAllHit; push Not at hAllHit
    let φ : Fin (K + 1) → Σ i : Fin m, Fin (kOf i) := fun n =>
      ⟨Classical.choose (hAllHit n), Classical.choose (Classical.choose_spec (hAllHit n))⟩
    have hφSpec : ∀ n : Fin (K + 1),
        apply (apply L (βOf (φ n).1)) (zfNat (φ n).2.val) ∈ aOf n.val ∧
        apply (apply L (βOf (φ n).1)) (zfNat (φ n).2.val) ∉ aStar :=
      fun n => Classical.choose_spec (Classical.choose_spec (hAllHit n))
    have hφInj : Function.Injective φ := by
      intro n₁ n₂ hEq
      by_contra hne
      have hValEq : apply (apply L (βOf (φ n₁).1)) (zfNat (φ n₁).2.val) =
          apply (apply L (βOf (φ n₂).1)) (zfNat (φ n₂).2.val) := by rw [hEq]
      have hPne : ZFSet.pair (aOf n₁.val) (FOf n₁.val) ≠
          ZFSet.pair (aOf n₂.val) (FOf n₂.val) := by
        intro hpEq
        exact hne (Fin.ext (zfNat_injective (hhInj.2 (zfNat n₁.val)
          (omega_subset_aleph1In (zfNat_mem_omega _)) (zfNat n₂.val)
          (omega_subset_aleph1In (zfNat_mem_omega _)) (ZFSet.pair (aOf n₁.val) (FOf n₁.val))
          (hOfSpec n₁.val).2 (hOfSpec n₁.val).1 (hpEq ▸ (hOfSpec n₂.val).1))))
      have h1W₂ := hW₃'SubW₂ (hOfSpec n₁.val).2
      have h2W₂ := hW₃'SubW₂ (hOfSpec n₂.val).2
      exact (hφSpec n₁).2 ((hDelta _ _ _ _ h1W₂ h2W₂ hPne).2.1 ▸
        ZFSet.mem_inter.mpr ⟨(hφSpec n₁).1, hValEq ▸ (hφSpec n₂).1⟩)
    have hCard := Fintype.card_le_of_injective φ hφInj
    simp only [Fintype.card_fin, Fintype.card_sigma] at hCard
    change K + 1 ≤ K at hCard
    omega
  obtain ⟨n, hnGood⟩ := hExGoodN
  let an := aOf n.val
  let Fn := FOf n.val
  have hpnW₃' : ZFSet.pair an Fn ∈ W₃' := (hOfSpec n.val).2
  have hpnW₂ : ZFSet.pair an Fn ∈ W₂ := hW₃'SubW₂ hpnW₃'
  obtain ⟨han, hFn⟩ := ZFSet.pair_mem_prod.mp (hW₂Sub hpnW₂)
  obtain ⟨hanM, han1, hanFin⟩ := (mem_finSubsetsIn h1M).mp han
  obtain ⟨hFnM, hFnL, hFnFin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hFn
  have hpNe : ZFSet.pair an Fn ≠ ZFSet.pair aη Fη := by
    intro hEq
    obtain ⟨haEq, _⟩ := ZFSet.pair_inj.mp hEq
    have haηNe : aη ≠ aStar := fun h => hW₃'NeRoot Fη (h ▸ hpηW₃')
    have hStarSub : aStar ⊆ aη := by
      have hExOther : ∃ p' ∈ W₂, p' ≠ ZFSet.pair aη Fη := by
        by_contra hno; push Not at hno
        have hEq2 : W₂ = {ZFSet.pair aη Fη} := ZFSet.ext fun z =>
          ⟨fun hz => ZFSet.mem_singleton.mpr (hno z hz),
           fun hz => (ZFSet.mem_singleton.mp hz) ▸ hpηW₂⟩
        exact hW₂Unc (hEq2 ▸ isCountableIn_singleton (TransitiveModel.trans hW₂M hpηW₂))
      obtain ⟨p', hp'W₂, hp'ne⟩ := hExOther
      obtain ⟨a', _, F', _, rfl⟩ := ZFSet.mem_prod.mp (hW₂Sub hp'W₂)
      intro ξ hξ
      rw [← (hDelta aη Fη a' F' hpηW₂ hp'W₂ hp'ne.symm).2.1] at hξ
      exact (ZFSet.mem_inter.mp hξ).1
    have hExξ : ∃ ξ ∈ aη, ξ ∉ aStar := by
      by_contra hno; push Not at hno
      exact haηNe (ZFSet.ext fun ξ => ⟨fun h => hno ξ h, fun h => hStarSub h⟩)
    obtain ⟨ξ, hξaη, hξNotStar⟩ := hExξ
    have hξδ : ξ ∈ δ := hδBound (zfNat n.val) (zfNat_mem_omega _) an Fn (hOfSpec n.val).1 ξ
      (Or.inl (haEq ▸ hξaη))
    exact haηAbove ξ hξaη hξNotStar (ZFSet.mem_insert_of_mem _ hξδ)
  have haUMem : an ∪ aη ∈ finSubsetsIn M (aleph1In M) := (mem_finSubsetsIn h1M).mpr
    ⟨TransitiveModel.union_mem hanM haηM,
     fun ξ hξ => (ZFSet.mem_union.mp hξ).elim (fun h1 => han1 h1) (fun h2 => haη1 h2),
     isFiniteIn_union hanM haηM hanFin haηFin⟩
  have hFUMem : Fn ∪ Fη ∈ finSubsetsIn M (limAleph1In M) := (mem_finSubsetsIn limAleph1In_mem).mpr
    ⟨TransitiveModel.union_mem hFnM hFηM,
     fun α hα => (ZFSet.mem_union.mp hα).elim (fun h1 => hFnL h1) (fun h2 => hFηL h2),
     isFiniteIn_union hFnM hFηM hFnFin hFηFin⟩
  refine ⟨ZFSet.pair an Fn, hpnW₂, ZFSet.pair aη Fη, hpηW₂, hpNe,
    ZFSet.pair (an ∪ aη) (Fn ∪ Fη), ZFSet.pair_mem_prod.mpr ⟨haUMem, hFUMem⟩,
    (ladderAvoidPoset_le_iff hLM hLFunc haUMem hFUMem han hFn).mpr
      ⟨fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun _ h => ZFSet.mem_union.mpr (Or.inl h),
       fun ξ hξU hξNotn α hαFn k hkW hPair => ?_⟩,
    (ladderAvoidPoset_le_iff hLM hLFunc haUMem hFUMem haη hFη).mpr
      ⟨fun _ h => ZFSet.mem_union.mpr (Or.inr h), fun _ h => ZFSet.mem_union.mpr (Or.inr h),
       fun ξ hξU hξNotη β hβFη k hkW hPair => ?_⟩⟩
  · have hξaη : ξ ∈ aη := (ZFSet.mem_union.mp hξU).resolve_left hξNotn
    have hξNotStar : ξ ∉ aStar := fun h =>
      hξNotn (ZFSet.mem_inter.mp ((hDelta an Fn aη Fη hpnW₂ hpηW₂ hpNe).2.1.symm ▸ h)).1
    have hαδ : α ∈ δ := hδBound (zfNat n.val) (zfNat_mem_omega _) an Fn (hOfSpec n.val).1 α
      (Or.inr hαFn)
    have hξα : ξ ∈ α := (ZFSet.pair_mem_prod.mp ((hLad α (hFnL hαFn)).2.1.1 hPair)).2
    exact haηAbove ξ hξaη hξNotStar
      (ZFSet.mem_insert_of_mem _ ((isOrdinal_aleph1In.mem hδ1).isTransitive.mem_trans hξα hαδ))
  · have hξan : ξ ∈ an := (ZFSet.mem_union.mp hξU).resolve_right hξNotη
    have hξNotStar : ξ ∉ aStar := fun h =>
      hξNotη (ZFSet.mem_inter.mp ((hDelta an Fn aη Fη hpnW₂ hpηW₂ hpNe).2.1.symm ▸ h)).2
    have hβLim : β ∈ limAleph1In M := hFηL hβFη
    by_cases hβStar : β ∈ FStar
    · have hβδ₀ : β ∈ δ₀ := hδ₀Bound β hβStar
      have hξβ : ξ ∈ β := (ZFSet.pair_mem_prod.mp ((hLad β hβLim).2.1.1 hPair)).2
      exact hW₃'Above an Fn hpnW₃' ξ hξan hξNotStar
        ((isOrdinal_aleph1In.mem hδ₀1).isTransitive.mem_trans hξβ hβδ₀)
    · obtain ⟨iW, hiW, hgi⟩ := hgFSurj.2 β (ZFSet.mem_sdiff.mpr ⟨hβFη, hβStar⟩)
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hiW)
      let i : Fin m := ⟨iv, zfNat_mem_iff.mp hiW⟩
      have hβEq : β = βOf i := (apply_eq_of_mem (isFunction_of_isFunc hgFInj.1) hgi).symm
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkW
      have hξEq : ξ = apply (apply L (βOf i)) (zfNat j) :=
        (apply_eq_of_mem (isFunction_of_isFunc (hLad (βOf i) (hβEq ▸ hβLim)).2.1)
          (hβEq ▸ hPair)).symm
      by_cases hjk : j < kOf i
      · exact hξNotStar (hξEq ▸ hnGood i ⟨j, hjk⟩ (hξEq ▸ hξan))
      · have hMono : ∀ d : ℕ, apply (apply L (βOf i)) (zfNat (kOf i)) ⊆
            apply (apply L (βOf i)) (zfNat (kOf i + d)) := by
          intro d; induction d with
          | zero => exact fun _ h => h
          | succ d ih =>
            have hStep := (hLad (βOf i) (hβEq ▸ hβLim)).2.2.1 (zfNat (kOf i + d))
              (zfNat_mem_omega _)
            have hOrd := (isOrdinal_aleph1In.mem (ZFSet.sep_subset (hβEq ▸ hβLim))).mem
              (apply_mem_codomain (hLad (βOf i) (hβEq ▸ hβLim)).2.1
                (zfNat_mem_omega (kOf i + d + 1)))
            exact fun z hz => hOrd.isTransitive _ hStep (ih hz)
        have hδξ : δ ∈ ξ := by
          rw [hξEq, show j = kOf i + (j - kOf i) by omega]
          exact hMono (j - kOf i) (hkOfSpec i)
        have hξδ : ξ ∈ δ := hδBound (zfNat n.val) (zfNat_mem_omega _) an Fn (hOfSpec n.val).1 ξ
          (Or.inl hξan)
        exact ZFSet.mem_asymm hξδ hδξ

/-- Helper: given an uncountable `W ∈ M`, `W ⊆ P(L)`, and a subset `A₁ ⊆ fst(W)` (`A₁ ∈ M`) that is
uncountable, pick one `F_a` per `a ∈ A₁` with `(a, F_a) ∈ W` via `TransitiveModel.choice`. -/
private theorem ladderAvoid_pick_section {W A₁ : ZFSet.{u}}
    (hWM : W ∈ M) (hA₁M : A₁ ∈ M) (hA₁Unc : ¬ IsCountableIn M A₁)
    (hEx : ∀ a ∈ A₁, ∃ F, ZFSet.pair a F ∈ W) :
    ∃ W₁ ∈ M, W₁ ⊆ W ∧ ¬ IsCountableIn M W₁ ∧
      (∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₁ → ZFSet.pair a₂ F₂ ∈ W₁ → a₁ = a₂ → F₁ = F₂) ∧
      (∀ p ∈ W₁, ∃ a ∈ A₁, ∃ F, p = ZFSet.pair a F) := by
  obtain ⟨γ, hγM, hγOrd, e, heM, heSurj⟩ := TransitiveModel.choice hWM
  let W₁ := ZFSet.sep (fun p => ∃ a ∈ A₁, ∃ F, p = ZFSet.pair a F ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ p ∈ e ∧
        ∀ ξ' ∈ ξ, ∀ p' ∈ W, ZFSet.pair ξ' p' ∈ e → ∀ a' F', p' = ZFSet.pair a' F' → a' ≠ a) W
  have hW₁M : W₁ ∈ M := by
    -- Env: `0=p, 1=A₁, 2=γ, 3=e, 4=W`
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a F, ρ 0 = ZFSet.pair a F ∧ a ∈ ρ 1 ∧ ∃ ξ ∈ ρ 2, ZFSet.pair ξ (ρ 0) ∈ ρ 3 ∧
          ∀ ξ' ∈ ξ, ∀ p' ∈ ρ 4, ZFSet.pair ξ' p' ∈ ρ 3 →
            ¬ ∃ a' F', p' = ZFSet.pair a' F' ∧ a' = a) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and (PureDelta0.bex 4
        ((PureDelta0.pair_mem 0 3 6).and (PureDelta0.ball 0 (PureDelta0.ball 8
          ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.bex_pair 0 (PureDelta0.eq 1 6)).not))))))
    have hD1 := hRaw2.toDefinable1 (M := M) [A₁, γ, e, W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨a, F, hp, ha, ξ, hξ, hξp, hMin⟩
        exact ⟨a, ha, F, hp, ξ, hξ, hξp, fun ξ' hξ' p' hp' hξ'p' a' F' hp'Eq ha' =>
          hMin ξ' hξ' p' hp' hξ'p' ⟨a', F', hp'Eq, ha'⟩⟩
      · rintro ⟨a, ha, F, hp, ξ, hξ, hξp, hMin⟩
        exact ⟨a, F, hp, ha, ξ, hξ, hξp, fun ξ' hξ' p' hp' hξ'p' ⟨a', F', hp'Eq, ha'⟩ =>
          hMin ξ' hξ' p' hp' hξ'p' a' F' hp'Eq ha'⟩) hWM
  have hUniq : ∀ a₁ F₁ a₂ F₂,
      ZFSet.pair a₁ F₁ ∈ W₁ → ZFSet.pair a₂ F₂ ∈ W₁ → a₁ = a₂ → F₁ = F₂ := by
    rintro a F₁ _ F₂ h1 h2 rfl
    obtain ⟨h1W, _, _, _, hp1, ξ₁, hξ₁, he1, hMin1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨h2W, _, _, _, hp2, ξ₂, hξ₂, he2, hMin2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁) (hγOrd.mem hξ₂) with hlt | heq | hgt
    · exact (hMin2 ξ₁ hlt _ h1W he1 a F₁ rfl rfl).elim
    · exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc heSurj.1).2 ξ₁ _ _ he1 (heq ▸ he2))).2
    · exact (hMin1 ξ₂ hgt _ h2W he2 a F₂ rfl rfl).elim
  -- `A₁` injects into `W₁` via `a ↦ unique (a, F) ∈ W₁`, so `W₁` is uncountable!
  have hA₁InjW₁ : HasInjectionIn M A₁ W₁ := by
    let s := ZFSet.sep (fun pr => ∃ a ∈ A₁, ∃ p ∈ W₁, pr = ZFSet.pair a p ∧ ∃ F, p = ZFSet.pair a F)
      (ZFSet.prod A₁ W₁)
    have hsM : s ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair a p ∧ ∃ a' F, p = ZFSet.pair a' F ∧ a' = a) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_pair 0 (PureDelta0.eq 1 3))))
      have hD1 := hRaw.toDefinable1 (M := M) [A₁, W₁] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun a => and_congr_right fun _ => exists_congr fun p =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨a', F, hp, ha'⟩ => ⟨F, ha' ▸ hp⟩, fun ⟨F, hp⟩ => ⟨a, F, hp, rfl⟩⟩)
        (TransitiveModel.prod_mem hA₁M hW₁M)
    refine ⟨s, hsM, ⟨ZFSet.sep_subset, fun a ha => ?_⟩, fun a₁ _ a₂ _ p _ h1 h2 => ?_⟩
    · obtain ⟨F₀, hF₀W⟩ := hEx a ha
      obtain ⟨ξ₀, hξ₀γ, he₀⟩ := heSurj.2 (ZFSet.pair a F₀) hF₀W
      let S : Set Ordinal.{u} := { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ F, ZFSet.pair a F ∈ W ∧
        ZFSet.pair ξ (ZFSet.pair a F) ∈ e }
      obtain ⟨ξ, hξγ, hξrk, F, hFW, hξe⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, F₀, hF₀W, he₀⟩
      have hMin : ∀ ξ' ∈ ξ, ∀ p' ∈ W, ZFSet.pair ξ' p' ∈ e →
          ∀ a' F', p' = ZFSet.pair a' F' → a' ≠ a := by
        rintro ξ' hξ' _ hp'W hξ'e _ F' rfl rfl
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ', hγOrd.isTransitive _ hξγ hξ', rfl, F', hp'W, hξ'e⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
      have hpW₁ : ZFSet.pair a F ∈ W₁ := ZFSet.mem_sep.mpr ⟨hFW, a, ha, F, rfl, ξ, hξγ, hξe, hMin⟩
      refine ⟨ZFSet.pair a F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hpW₁⟩,
        a, ha, ZFSet.pair a F, hpW₁, rfl, F, rfl⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'W₁, hpEq, F', rfl⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      rw [hUniq a F' a F hp'W₁ hpW₁ rfl]
    · obtain ⟨_, _, _, _, _, hp1, F₁, hp1'⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, F₂, hp2'⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.pair_inj.mp (hp1'.symm.trans hp2')).1
  exact ⟨W₁, hW₁M, ZFSet.sep_subset,
    fun hCnt => hA₁Unc (isCountableIn_of_hasInjectionIn hA₁M hW₁M hA₁InjW₁ hCnt), hUniq,
    fun p hp => let ⟨_, a, ha, F, hpEq, _⟩ := ZFSet.mem_sep.mp hp; ⟨a, ha, F, hpEq⟩⟩

/-- Uncountable-`FSet` branch of `ladderAvoidPoset_hasCCC`: apply the `Δ`-system lemma to `FSet`,
pick a section `W₂Swap`, swap back to `W₂ ⊆ W₁`, and invoke `ladderAvoid_ccc_delta_step`. -/
private theorem ladderAvoid_ccc_uncountable_F {L W₁ A₁ aStar sndW₁ FSet : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hLad : ∀ α ∈ limAleph1In M, IsLadder α (apply L α))
    (hW₁M : W₁ ∈ M) (hW₁Sub : W₁ ⊆ (ladderAvoidPoset M hLM hLFunc).P)
    (hA₁M : A₁ ∈ M) (haStarM : aStar ∈ M) (hFSetM : FSet ∈ M) (hFCnt : ¬ IsCountableIn M FSet)
    (hFSetFin : ∀ F ∈ FSet, IsFiniteIn M F) (hFSetSub1 : ∀ F ∈ FSet, F ⊆ aleph1In M)
    (hFSetEx : ∀ F ∈ FSet, ∃ a, ZFSet.pair a F ∈ W₁)
    (hW₁Uniq : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₁ → ZFSet.pair a₂ F₂ ∈ W₁ → a₁ = a₂ → F₁ = F₂)
    (hW₁Spec : ∀ p ∈ W₁, ∃ a ∈ A₁, ∃ F, p = ZFSet.pair a F)
    (hARoot : ∀ a₁ ∈ A₁, ∀ a₂ ∈ A₁, a₁ ≠ a₂ → a₁ ∩ a₂ = aStar) :
    ∃ p₁ ∈ W₁, ∃ p₂ ∈ W₁, p₁ ≠ p₂ ∧ (ladderAvoidPoset M hLM hLFunc).Compat p₁ p₂ := by
  let _ := sndW₁
  obtain ⟨F₁, hF₁M, hF₁Sub, hF₁Unc, FStar, hFStarM, hFRoot⟩ :=
    delta_system_lemma hFSetM hFCnt hFSetFin
  let W₁Swap := ZFSet.sep (fun q => ∃ a F, ZFSet.pair a F ∈ W₁ ∧ q = ZFSet.pair F a)
    (ZFSet.prod FSet A₁)
  have hSwapM : W₁Swap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ F a, ρ 0 = ZFSet.pair F a ∧ ZFSet.pair a F ∈ ρ 1) :=
      PureDelta0.bex_pair 0 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [W₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW₁M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨F, a, hp, hm⟩ => ⟨a, F, hm, hp⟩, fun ⟨a, F, hm, hp⟩ => ⟨F, a, hp, hm⟩⟩)
      (TransitiveModel.prod_mem hFSetM hA₁M)
  obtain ⟨W₂Swap, hW₂SwapM, hW₂SwapSub, hW₂SwapUnc, hW₂SwapUniq, hW₂SwapSpec⟩ :=
    ladderAvoid_pick_section hSwapM hF₁M hF₁Unc fun F hF => by
      obtain ⟨a, hpW₁⟩ := hFSetEx F (hF₁Sub hF)
      obtain ⟨a', ha'A, _, hp'⟩ := hW₁Spec _ hpW₁
      have haA : a ∈ A₁ := (ZFSet.pair_inj.mp hp').1 ▸ ha'A
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hF₁Sub hF, haA⟩, a, F, hpW₁, rfl⟩⟩
  let W₂ := ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ ZFSet.pair F a ∈ W₂Swap) W₁
  have hW₂M : W₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a F, ρ 0 = ZFSet.pair a F ∧ ZFSet.pair F a ∈ ρ 1) :=
      PureDelta0.bex_pair 0 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [W₂Swap] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW₂SwapM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hW₁M
  have hSwapInj : HasInjectionIn M W₂Swap W₂ := by
    let sw := ZFSet.sep (fun pr => ∃ q ∈ W₂Swap, ∃ p ∈ W₂, pr = ZFSet.pair q p ∧
        ∃ a F, q = ZFSet.pair F a ∧ p = ZFSet.pair a F) (ZFSet.prod W₂Swap W₂)
    have hswM : sw ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ q ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair q p ∧
            ∃ F a, q = ZFSet.pair F a ∧ p = ZFSet.pair a F) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_pair 1 (PureDelta0.isPair 0 1 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [W₂Swap, W₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun q => and_congr_right fun _ => exists_congr fun p =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨F, a, hq, hp⟩ => ⟨a, F, hq, hp⟩, fun ⟨a, F, hq, hp⟩ => ⟨F, a, hq, hp⟩⟩)
        (TransitiveModel.prod_mem hW₂SwapM hW₂M)
    refine ⟨sw, hswM, ⟨ZFSet.sep_subset, fun q hq => ?_⟩, fun q₁ _ q₂ _ p _ h1 h2 => ?_⟩
    · obtain ⟨_, a, F, hW₁m, rfl⟩ := ZFSet.mem_sep.mp (hW₂SwapSub hq)
      have hpW₂ : ZFSet.pair a F ∈ W₂ := ZFSet.mem_sep.mpr ⟨hW₁m, a, F, rfl, hq⟩
      refine ⟨ZFSet.pair a F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hpW₂⟩,
        ZFSet.pair F a, hq, ZFSet.pair a F, hpW₂, rfl, a, F, rfl, rfl⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, _, hpEq, a', F', hq', rfl⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'; rfl
    · obtain ⟨_, _, _, _, _, hp1, a₁, F₁', hq1, hp1'⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, a₂, F₂', hq2, hp2'⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp1'.symm.trans hp2')
      exact hq1.trans hq2.symm
  have hW₂Unc : ¬ IsCountableIn M W₂ := fun hCnt =>
    hW₂SwapUnc (isCountableIn_of_hasInjectionIn hW₂SwapM hW₂M hSwapInj hCnt)
  have hFStarSubF : ∃ F ∈ F₁, FStar ⊆ F := by
    have hEx2 : ∃ F ∈ F₁, ∃ F' ∈ F₁, F ≠ F' := by
      rcases ZFSet.eq_empty_or_nonempty F₁ with h0 | ⟨F, hF⟩
      · exact (hF₁Unc (h0 ▸ isCountableIn_empty)).elim
      · by_contra hno; push Not at hno
        have hEq : F₁ = {F} := ZFSet.ext fun z =>
          ⟨fun hz => ZFSet.mem_singleton.mpr (hno F hF z hz).symm,
           fun hz => (ZFSet.mem_singleton.mp hz) ▸ hF⟩
        exact hF₁Unc (hEq ▸ isCountableIn_singleton (TransitiveModel.trans hF₁M hF))
    obtain ⟨F, hF, F', hF', hne⟩ := hEx2
    exact ⟨F, hF, fun x hx => (ZFSet.mem_inter.mp ((hFRoot F hF F' hF' hne).symm ▸ hx)).1⟩
  obtain ⟨F₀, hF₀F₁, hFStarSubF₀⟩ := hFStarSubF
  obtain ⟨p₁, hp₁, p₂, hp₂, hne, hCompat⟩ := ladderAvoid_ccc_delta_step hLM hLFunc hLad hW₂M
    (fun p hp => hW₁Sub (ZFSet.sep_subset hp)) hW₂Unc haStarM hFStarM
    (fun α hα => hFSetSub1 F₀ (hF₁Sub hF₀F₁) (hFStarSubF₀ hα))
    (isFiniteIn_of_subset hFStarM (TransitiveModel.trans hF₁M hF₀F₁) hFStarSubF₀
      (hFSetFin F₀ (hF₁Sub hF₀F₁)))
    (fun a₁ F₁' a₂ F₂' h1 h2 hpne => by
      obtain ⟨h1W₁, _, _, hp1', h1Sw⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1'
      obtain ⟨h2W₁, _, _, hp2', h2Sw⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2'
      have haNe : a₁ ≠ a₂ := fun h => hpne (by rw [h, hW₁Uniq a₁ F₁' a₂ F₂' h1W₁ h2W₁ h])
      have hFNe : F₁' ≠ F₂' := fun h => hpne (by rw [h, hW₂SwapUniq F₁' a₁ F₂' a₂ h1Sw h2Sw h])
      obtain ⟨a₁', ha₁'A, _, hp1a⟩ := hW₁Spec _ h1W₁
      obtain ⟨a₂', ha₂'A, _, hp2a⟩ := hW₁Spec _ h2W₁
      obtain ⟨F₁'', hF₁''F, _, hp1F⟩ := hW₂SwapSpec _ h1Sw
      obtain ⟨F₂'', hF₂''F, _, hp2F⟩ := hW₂SwapSpec _ h2Sw
      exact ⟨haNe,
        hARoot a₁ ((ZFSet.pair_inj.mp hp1a).1 ▸ ha₁'A) a₂
          ((ZFSet.pair_inj.mp hp2a).1 ▸ ha₂'A) haNe,
        hFRoot F₁' ((ZFSet.pair_inj.mp hp1F).1 ▸ hF₁''F) F₂'
          ((ZFSet.pair_inj.mp hp2F).1 ▸ hF₂''F) hFNe⟩)
  exact ⟨p₁, ZFSet.sep_subset hp₁, p₂, ZFSet.sep_subset hp₂, hne, hCompat⟩

/-- **CCC for the Ladder-Avoiding Poset**: `ladderAvoidPoset M hLM hLFunc` has the countable chain
condition inside `M`. -/
private theorem ladderAvoidPoset_hasCCC {L : ZFSet.{u}} (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hLad : ∀ α ∈ limAleph1In M, IsLadder α (apply L α)) :
    HasCCC M (ladderAvoidPoset M hLM hLFunc) := by
  intro W hWM ⟨hWSub, hWAnti⟩
  by_contra hWUnc
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hF1M := finSubsetsIn_mem (M := M) h1M
  have hFLM := finSubsetsIn_mem (M := M) limAleph1In_mem
  let fstW := ZFSet.sep (fun pr => ∃ p ∈ W, ∃ a ∈ finSubsetsIn M (aleph1In M),
      pr = ZFSet.pair p a ∧ ∃ F, p = ZFSet.pair a F) (ZFSet.prod W (finSubsetsIn M (aleph1In M)))
  have hFstWM : fstW ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair p a ∧ ∃ a' F, p = ZFSet.pair a' F ∧ a' = a) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_pair 1 (PureDelta0.eq 1 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [W, finSubsetsIn M (aleph1In M)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun p => and_congr_right fun _ => exists_congr fun a =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨a', F, hp, ha'⟩ => ⟨F, ha' ▸ hp⟩, fun ⟨F, hp⟩ => ⟨a, F, hp, rfl⟩⟩)
      (TransitiveModel.prod_mem hWM hF1M)
  have hFstFunc : ZFSet.IsFunc W (ran fstW) fstW := by
    refine ⟨fun z hz => ?_, fun p hp => ?_⟩
    · obtain ⟨p, hp, a, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩
    · obtain ⟨a, ha, F, _, rfl⟩ := ZFSet.mem_prod.mp (hWSub hp)
      refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ha⟩, ZFSet.pair a F, hp, a, ha,
        rfl, F, rfl⟩, fun a' ha' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', F', hp''⟩ := ZFSet.mem_sep.mp ha'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact (ZFSet.pair_inj.mp hp'').1.symm
  let ASet := ran fstW
  have hASetM : ASet ∈ M := ran_mem hFstWM
  by_cases hACnt : IsCountableIn M ASet
  · obtain ⟨a, _, hFibM, hFibUnc⟩ :=
      exists_uncountable_fiber hWM hASetM hFstWM hFstFunc hWUnc hACnt
    let Fib := ZFSet.sep (fun p => ZFSet.pair p a ∈ fstW) W
    change Fib ∈ M at hFibM
    change ¬ IsCountableIn M Fib at hFibUnc
    have hEx2 : ∃ p₁ ∈ Fib, ∃ p₂ ∈ Fib, p₁ ≠ p₂ := by
      rcases ZFSet.eq_empty_or_nonempty Fib with h0 | ⟨p₁, hp₁⟩
      · exact (hFibUnc (h0 ▸ isCountableIn_empty)).elim
      · by_contra hno; push Not at hno
        have hEq : Fib = {p₁} := ZFSet.ext fun z =>
          ⟨fun hz => ZFSet.mem_singleton.mpr (hno p₁ hp₁ z hz).symm,
           fun hz => (ZFSet.mem_singleton.mp hz) ▸ hp₁⟩
        exact hFibUnc (hEq ▸ isCountableIn_singleton (TransitiveModel.trans hFibM hp₁))
    obtain ⟨p₁, hp₁, p₂, hp₂, hne⟩ := hEx2
    obtain ⟨hp₁W, h1fst⟩ := ZFSet.mem_sep.mp hp₁
    obtain ⟨hp₂W, h2fst⟩ := ZFSet.mem_sep.mp hp₂
    obtain ⟨_, _, _, _, ha1, hpeq1, F₁, rfl⟩ := ZFSet.mem_sep.mp h1fst
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq1
    obtain ⟨_, _, _, _, _, hpeq2, F₂, rfl⟩ := ZFSet.mem_sep.mp h2fst
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq2
    have hF₁ := (ZFSet.pair_mem_prod.mp (hWSub hp₁W)).2
    have hF₂ := (ZFSet.pair_mem_prod.mp (hWSub hp₂W)).2
    obtain ⟨hF₁M, hF₁L, hF₁Fin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF₁
    obtain ⟨hF₂M, hF₂L, hF₂Fin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF₂
    have hFU : F₁ ∪ F₂ ∈ finSubsetsIn M (limAleph1In M) := (mem_finSubsetsIn limAleph1In_mem).mpr
      ⟨TransitiveModel.union_mem hF₁M hF₂M,
       fun α hα => (ZFSet.mem_union.mp hα).elim (fun h => hF₁L h) (fun h => hF₂L h),
       isFiniteIn_union hF₁M hF₂M hF₁Fin hF₂Fin⟩
    exact hWAnti _ hp₁W _ hp₂W hne ⟨ZFSet.pair a (F₁ ∪ F₂), ZFSet.pair_mem_prod.mpr ⟨ha1, hFU⟩,
      (ladderAvoidPoset_le_iff hLM hLFunc ha1 hFU ha1 hF₁).mpr
        ⟨fun _ h => h, fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun _ h hnot => (hnot h).elim⟩,
      (ladderAvoidPoset_le_iff hLM hLFunc ha1 hFU ha1 hF₂).mpr
        ⟨fun _ h => h, fun _ h => ZFSet.mem_union.mpr (Or.inr h), fun _ h hnot => (hnot h).elim⟩⟩
  · have hAFin : ∀ a ∈ ASet, IsFiniteIn M a := fun a ha => by
      obtain ⟨p, hpa⟩ := mem_ran.mp ha
      exact ((mem_finSubsetsIn h1M).mp (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hpa).1).2).2.2
    obtain ⟨A₁, hA₁M, hA₁Sub, hA₁Unc, aStar, haStarM, hARoot⟩ :=
      delta_system_lemma hASetM hACnt hAFin
    obtain ⟨W₁, hW₁M, hW₁Sub, hW₁Unc, hW₁Uniq, hW₁Spec⟩ := ladderAvoid_pick_section hWM hA₁M hA₁Unc
      fun a ha => by
        obtain ⟨p, hpa⟩ := mem_ran.mp (hA₁Sub ha)
        obtain ⟨_, _, hpW, _, _, hpeq, F, rfl⟩ := ZFSet.mem_sep.mp hpa
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
        exact ⟨F, hpW⟩
    let sndW₁ := ZFSet.sep (fun pr => ∃ p ∈ W₁, ∃ F ∈ finSubsetsIn M (limAleph1In M),
        pr = ZFSet.pair p F ∧ ∃ a, p = ZFSet.pair a F)
      (ZFSet.prod W₁ (finSubsetsIn M (limAleph1In M)))
    have hSndM : sndW₁ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair p F ∧ ∃ a F', p = ZFSet.pair a F' ∧ F' = F) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_pair 1 (PureDelta0.eq 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [W₁, finSubsetsIn M (limAleph1In M)] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun p => and_congr_right fun _ => exists_congr fun F =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨a, F', hp, hF'⟩ => ⟨a, hF' ▸ hp⟩, fun ⟨a, hp⟩ => ⟨a, F, hp, rfl⟩⟩)
        (TransitiveModel.prod_mem hW₁M hFLM)
    have hSndFunc : ZFSet.IsFunc W₁ (ran sndW₁) sndW₁ := by
      refine ⟨fun z hz => ?_, fun p hp => ?_⟩
      · obtain ⟨p, hp, F, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
        exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩
      · obtain ⟨a, _, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hWSub (hW₁Sub hp))
        refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hF⟩, ZFSet.pair a F, hp, F, hF,
          rfl, a, rfl⟩, fun F' hF' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', a', hp''⟩ := ZFSet.mem_sep.mp hF'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact (ZFSet.pair_inj.mp hp'').2.symm
    let FSet := ran sndW₁
    have hFSetM : FSet ∈ M := ran_mem hSndM
    have hFSetFin : ∀ F ∈ FSet, IsFiniteIn M F := fun F hF => by
      obtain ⟨p, hpF⟩ := mem_ran.mp hF
      exact ((mem_finSubsetsIn limAleph1In_mem).mp
        (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hpF).1).2).2.2
    have hFSetSub1 : ∀ F ∈ FSet, F ⊆ aleph1In M := fun F hF => by
      obtain ⟨p, hpF⟩ := mem_ran.mp hF
      exact fun α hα => ZFSet.sep_subset
        (((mem_finSubsetsIn limAleph1In_mem).mp
          (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hpF).1).2).2.1 hα)
    by_cases hFCnt : IsCountableIn M FSet
    · obtain ⟨FStar, hFStarF, hW₂M, hW₂Unc⟩ :=
        exists_uncountable_fiber hW₁M hFSetM hSndM hSndFunc hW₁Unc hFCnt
      let W₂ := ZFSet.sep (fun p => ZFSet.pair p FStar ∈ sndW₁) W₁
      change W₂ ∈ M at hW₂M
      change ¬ IsCountableIn M W₂ at hW₂Unc
      obtain ⟨p₁, hp₁, p₂, hp₂, hne, hCompat⟩ := ladderAvoid_ccc_delta_step hLM hLFunc hLad hW₂M
        (fun p hp => hWSub (hW₁Sub (ZFSet.sep_subset hp))) hW₂Unc haStarM
        (TransitiveModel.trans hFSetM hFStarF) (hFSetSub1 FStar hFStarF) (hFSetFin FStar hFStarF)
        (fun a₁ F₁ a₂ F₂ h1 h2 hpne => by
          obtain ⟨h1W₁, h1s⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨h2W₁, h2s⟩ := ZFSet.mem_sep.mp h2
          have haNe : a₁ ≠ a₂ := fun h => hpne (by rw [h, hW₁Uniq a₁ F₁ a₂ F₂ h1W₁ h2W₁ h])
          obtain ⟨a₁', ha₁'A, _, hp1'⟩ := hW₁Spec _ h1W₁
          obtain ⟨a₂', ha₂'A, _, hp2'⟩ := hW₁Spec _ h2W₁
          have ha₁A : a₁ ∈ A₁ := (ZFSet.pair_inj.mp hp1').1 ▸ ha₁'A
          have ha₂A : a₂ ∈ A₁ := (ZFSet.pair_inj.mp hp2').1 ▸ ha₂'A
          obtain ⟨_, _, _, _, _, hp1s, _, hp1s'⟩ := ZFSet.mem_sep.mp h1s
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1s
          obtain ⟨_, _, _, _, _, hp2s, _, hp2s'⟩ := ZFSet.mem_sep.mp h2s
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2s
          have hF₁Eq : F₁ = FStar := (ZFSet.pair_inj.mp hp1s').2
          have hF₂Eq : F₂ = FStar := (ZFSet.pair_inj.mp hp2s').2
          exact ⟨haNe, hARoot a₁ ha₁A a₂ ha₂A haNe, by rw [hF₁Eq, hF₂Eq]; ext z; simp⟩)
      exact hWAnti p₁ (hW₁Sub (ZFSet.sep_subset hp₁)) p₂
        (hW₁Sub (ZFSet.sep_subset hp₂)) hne hCompat
    · obtain ⟨p₁, hp₁, p₂, hp₂, hne, hCompat⟩ := ladderAvoid_ccc_uncountable_F (sndW₁ := sndW₁)
        hLM hLFunc hLad hW₁M (fun p hp => hWSub (hW₁Sub hp)) hA₁M haStarM hFSetM hFCnt hFSetFin
        hFSetSub1
        (fun F hF => by
          obtain ⟨p, hpF⟩ := mem_ran.mp hF
          obtain ⟨_, _, hpW₁, _, _, hpeq, a, rfl⟩ := ZFSet.mem_sep.mp hpF
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
          exact ⟨a, hpW₁⟩)
        hW₁Uniq hW₁Spec hARoot
      exact hWAnti p₁ (hW₁Sub hp₁) p₂ (hW₁Sub hp₂) hne hCompat

/-- Dense family `𝒟 = { D_γ | γ ∈ ω₁^M } ∪ { E_α | α ∈ limAleph1In M }` for `ladderAvoidPoset`. -/
private theorem ladderAvoid_dense_family {L : ZFSet.{u}} (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hLad : ∀ α ∈ limAleph1In M, IsLadder α (apply L α)) :
    let poset := ladderAvoidPoset M hLM hLFunc
    ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ (∀ D ∈ 𝒟, poset.IsDense D) ∧
      (∀ γ ∈ aleph1In M, ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ ∃ ξ ∈ a, γ ∈ ξ)
        poset.P ∈ 𝒟) ∧
      (∀ α ∈ limAleph1In M, ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ α ∈ F)
        poset.P ∈ 𝒟) := by
  let poset := ladderAvoidPoset M hLM hLFunc
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPM := poset.P_mem
  have hPPM := TransitiveModel.powersetIn_mem hPM
  let DOf (γ : ZFSet.{u}) := ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ ∃ ξ ∈ a, γ ∈ ξ) poset.P
  let EOf (α : ZFSet.{u}) := ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ α ∈ F) poset.P
  have hDMem : ∀ γ ∈ aleph1In M, DOf γ ∈ M := fun γ hγ => by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a F, ρ 0 = ZFSet.pair a F ∧ ∃ ξ ∈ a, ρ 1 ∈ ξ) :=
      PureDelta0.bex_pair 0 (PureDelta0.bex 1 (PureDelta0.mem 4 0))
    have hD1 := hRaw.toDefinable1 (M := M) [γ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      exact hz ▸ TransitiveModel.trans h1M hγ)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPM
  have hEMem : ∀ α ∈ limAleph1In M, EOf α ∈ M := fun α hα => by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ a F, ρ 0 = ZFSet.pair a F ∧ ρ 1 ∈ F) :=
      PureDelta0.bex_pair 0 (PureDelta0.mem 3 0)
    have hD1 := hRaw.toDefinable1 (M := M) [α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      exact hz ▸ TransitiveModel.trans limAleph1In_mem hα)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPM
  -- Build `fD : ω₁ → 𝒫(P)` and `fE : Lim1 → 𝒫(P)` so `𝒟 = ran fD ∪ ran fE` has size `≤ ℵ₁`.
  let fD := ZFSet.sep (fun pr => ∃ γ ∈ aleph1In M, ∃ D ∈ TransitiveModel.powersetIn M poset.P,
      pr = ZFSet.pair γ D ∧
      (∀ p ∈ D, ∃ a F, p = ZFSet.pair a F ∧ ∃ ξ ∈ a, γ ∈ ξ) ∧
      (∀ p ∈ poset.P, (∃ a F, p = ZFSet.pair a F ∧ ∃ ξ ∈ a, γ ∈ ξ) → p ∈ D))
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M poset.P))
  have hfDM : fD ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair γ D ∧
          (∀ p ∈ D, ∃ a F, p = ZFSet.pair a F ∧ ∃ ξ ∈ a, γ ∈ ξ) ∧
          (∀ p ∈ ρ 3, (∃ a F, p = ZFSet.pair a F ∧ ∃ ξ ∈ a, γ ∈ ξ) → p ∈ D)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.bex 1 (PureDelta0.mem 5 0)))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_pair 0 (PureDelta0.bex 1 (PureDelta0.mem 5 0))).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M poset.P, poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hPPM)
  let fE := ZFSet.sep (fun pr => ∃ α ∈ limAleph1In M, ∃ E ∈ TransitiveModel.powersetIn M poset.P,
      pr = ZFSet.pair α E ∧
      (∀ p ∈ E, ∃ a F, p = ZFSet.pair a F ∧ α ∈ F) ∧
      (∀ p ∈ poset.P, (∃ a F, p = ZFSet.pair a F ∧ α ∈ F) → p ∈ E))
    (ZFSet.prod (limAleph1In M) (TransitiveModel.powersetIn M poset.P))
  have hfEM : fE ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ E ∈ ρ 2, ρ 0 = ZFSet.pair α E ∧
          (∀ p ∈ E, ∃ a F, p = ZFSet.pair a F ∧ α ∈ F) ∧
          (∀ p ∈ ρ 3, (∃ a F, p = ZFSet.pair a F ∧ α ∈ F) → p ∈ E)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 4 0))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_pair 0 (PureDelta0.mem 4 0)).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [limAleph1In M, TransitiveModel.powersetIn M poset.P, poset.P] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact limAleph1In_mem
        · exact hPPM
        · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem limAleph1In_mem hPPM)
  have hfDFunc : ZFSet.IsFunc (aleph1In M) (ran fD) fD := by
    refine ⟨fun z hz => ?_, fun γ hγ => ?_⟩
    · obtain ⟨γ, hγ, D, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hγ, mem_ran.mpr ⟨γ, hz⟩⟩
    · have hDP : DOf γ ∈ TransitiveModel.powersetIn M poset.P :=
        (TransitiveModel.mem_powersetIn hPM).mpr ⟨hDMem γ hγ, ZFSet.sep_subset⟩
      refine ⟨DOf γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hDP⟩, γ, hγ, DOf γ, hDP, rfl,
        fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩,
        fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'P, hp, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => ⟨((TransitiveModel.mem_powersetIn hPM).mp hD'P).2 hp, h1 p hp⟩,
        fun ⟨hp, h⟩ => h2 p hp h⟩
  have hfEFunc : ZFSet.IsFunc (limAleph1In M) (ran fE) fE := by
    refine ⟨fun z hz => ?_, fun α hα => ?_⟩
    · obtain ⟨α, hα, E, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩
    · have hEP : EOf α ∈ TransitiveModel.powersetIn M poset.P :=
        (TransitiveModel.mem_powersetIn hPM).mpr ⟨hEMem α hα, ZFSet.sep_subset⟩
      refine ⟨EOf α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hEP⟩, α, hα, EOf α, hEP, rfl,
        fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩,
        fun E' hE' => ?_⟩
      obtain ⟨_, _, _, _, hE'P, hp, h1, h2⟩ := ZFSet.mem_sep.mp hE'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => ⟨((TransitiveModel.mem_powersetIn hPM).mp hE'P).2 hp, h1 p hp⟩,
        fun ⟨hp, h⟩ => h2 p hp h⟩
  let 𝒟 := ran fD ∪ ran fE
  have h𝒟M : 𝒟 ∈ M := TransitiveModel.union_mem (ran_mem hfDM) (ran_mem hfEM)
  have hRanDInj : HasInjectionIn M (ran fD) (aleph1In M) :=
    hasInjectionIn_of_hasSurjectionIn (ran_mem hfDM) h1M ⟨fD, hfDM, hfDFunc, fun D hD =>
      let ⟨γ, hγD⟩ := mem_ran.mp hD; ⟨γ, (ZFSet.pair_mem_prod.mp (hfDFunc.1 hγD)).1, hγD⟩⟩
  have hRanEInj : HasInjectionIn M (ran fE) (aleph1In M) :=
    hasInjectionIn_trans (ran_mem hfEM) limAleph1In_mem h1M
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfEM) limAleph1In_mem
        ⟨fE, hfEM, hfEFunc, fun E hE =>
          let ⟨α, hαE⟩ := mem_ran.mp hE
          ⟨α, (ZFSet.pair_mem_prod.mp (hfEFunc.1 hαE)).1, hαE⟩⟩)
      (hasInjectionIn_of_subset limAleph1In_mem ZFSet.sep_subset)
  refine ⟨𝒟, h𝒟M, hasInjectionIn_union_aleph1 (ran_mem hfDM) (ran_mem hfEM) hRanDInj hRanEInj,
    fun D hD => ?_, fun γ hγ => ?_, fun α hα => ?_⟩
  · rcases ZFSet.mem_union.mp hD with hD | hE
    · obtain ⟨γ, hγD⟩ := mem_ran.mp hD
      obtain ⟨_, _, hγ1, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hγD
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      intro p hp
      obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨haM, ha1, haFin⟩ := (mem_finSubsetsIn h1M).mp ha
      obtain ⟨hFM, hFL, hFFin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF
      obtain ⟨ξ, hξ1, hξBound⟩ := exists_bound_of_isCountableIn_aleph1
        (TransitiveModel.insert_mem (TransitiveModel.trans h1M hγ1) hFM)
        (fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (fun h => h ▸ hγ1)
          (fun h => ZFSet.sep_subset (hFL h)))
        (isCountableIn_insert (TransitiveModel.trans h1M hγ1) hFM
          (isCountableIn_of_isFiniteIn hFM hFFin))
      have ha'Mem : insert ξ a ∈ finSubsetsIn M (aleph1In M) := (mem_finSubsetsIn h1M).mpr
        ⟨TransitiveModel.insert_mem (TransitiveModel.trans h1M hξ1) haM,
         fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (fun h => h ▸ hξ1) (fun h => ha1 h),
         isFiniteIn_insert (TransitiveModel.trans h1M hξ1) haM haFin⟩
      have hExtP : ZFSet.pair (insert ξ a) F ∈ poset.P := ZFSet.pair_mem_prod.mpr ⟨ha'Mem, hF⟩
      refine ⟨ZFSet.pair (insert ξ a) F, h2 _ hExtP ⟨insert ξ a, F, rfl, ξ, ZFSet.mem_insert _ _,
        hξBound γ (ZFSet.mem_insert _ _)⟩,
        (ladderAvoidPoset_le_iff hLM hLFunc ha'Mem hF ha hF).mpr
          ⟨fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h => h,
           fun x hx hxNot α hαF n _ hPair => ?_⟩⟩
      have hxEq : x = ξ := (ZFSet.mem_insert_iff.mp hx).resolve_right hxNot
      have hαξ : α ∈ ξ := hξBound α (ZFSet.mem_insert_of_mem _ hαF)
      have hξα : ξ ∈ α := (ZFSet.pair_mem_prod.mp ((hLad α (hFL hαF)).2.1.1 (hxEq ▸ hPair))).2
      exact ZFSet.mem_asymm hαξ hξα
    · obtain ⟨α, hαE⟩ := mem_ran.mp hE
      obtain ⟨_, _, hαLim, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hαE
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      intro p hp
      obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hFM, hFL, hFFin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF
      have hF'Mem : insert α F ∈ finSubsetsIn M (limAleph1In M) :=
        (mem_finSubsetsIn limAleph1In_mem).mpr
        ⟨TransitiveModel.insert_mem (TransitiveModel.trans limAleph1In_mem hαLim) hFM,
         fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (fun h => h ▸ hαLim) (fun h => hFL h),
         isFiniteIn_insert (TransitiveModel.trans limAleph1In_mem hαLim) hFM hFFin⟩
      have hExtP : ZFSet.pair a (insert α F) ∈ poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hF'Mem⟩
      exact ⟨ZFSet.pair a (insert α F), h2 _ hExtP ⟨a, insert α F, rfl, ZFSet.mem_insert _ _⟩,
        (ladderAvoidPoset_le_iff hLM hLFunc ha hF'Mem ha hF).mpr
          ⟨fun _ h => h, fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h hnot => (hnot h).elim⟩⟩
  · have hDP : DOf γ ∈ TransitiveModel.powersetIn M poset.P :=
      (TransitiveModel.mem_powersetIn hPM).mpr ⟨hDMem γ hγ, ZFSet.sep_subset⟩
    exact ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨γ, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hDP⟩, γ, hγ, DOf γ, hDP, rfl,
       fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩⟩))
  · have hEP : EOf α ∈ TransitiveModel.powersetIn M poset.P :=
      (TransitiveModel.mem_powersetIn hPM).mpr ⟨hEMem α hα, ZFSet.sep_subset⟩
    exact ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨α, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hEP⟩, α, hα, EOf α, hEP, rfl,
       fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩⟩))

/-- **Consequence 4 of `MA(ℵ₁)`**: Martin's Axiom at `ℵ₁` refutes Good's club-guessing principle
`♣*` (`ClubGuessingStarIn M`). -/
theorem martinAxiomAleph1In_implies_not_clubGuessingStarIn
    (hMA : MartinAxiomAleph1In M) : ¬ ClubGuessingStarIn M := by
  rintro ⟨L₀, hL₀M, hL₀Lad, hL₀Guess⟩
  obtain ⟨L, hLM, hLFunc, hLEq⟩ := normalize_ladder_system hL₀M hL₀Lad
  have hLad : ∀ α ∈ limAleph1In M, IsLadder α (apply L α) := fun α hα => by
    obtain ⟨hα1, hαLim⟩ := ZFSet.mem_sep.mp hα
    rw [hLEq α hα]; exact hL₀Lad α hα1 hαLim
  let poset := ladderAvoidPoset M hLM hLFunc
  have hCCC := ladderAvoidPoset_hasCCC hLM hLFunc hLad
  have hPInj := ladderAvoidPoset_P_inj hLM hLFunc
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Dense, hDMem, hEMem⟩ := ladderAvoid_dense_family hLM hLFunc hLad
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  -- Let `A = { ξ ∈ ω₁ | ∃ (a, F) ∈ H, ξ ∈ a } ∈ M`.
  let A := ZFSet.sep (fun ξ => ∃ a F, ZFSet.pair a F ∈ H ∧ ξ ∈ a) (aleph1In M)
  have hAM : A ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ a F, p = ZFSet.pair a F ∧ ρ 0 ∈ a) :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 1))
    have hD1 := hRaw.toDefinable1 (M := M) [H] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hHM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨p, hp, a, F, hEq, hξ⟩ => ⟨a, F, hEq ▸ hp, hξ⟩,
        fun ⟨a, F, hp, hξ⟩ => ⟨ZFSet.pair a F, hp, a, F, rfl, hξ⟩⟩) aleph1In_mem
  have hAUnc : ¬ IsCountableIn M A := by
    intro hACnt
    obtain ⟨γ, hγ1, hγBound⟩ := exists_bound_of_isCountableIn_aleph1 hAM ZFSet.sep_subset hACnt
    obtain ⟨p, hpH, hpD⟩ := hHMeet _ (hDMem γ hγ1)
    obtain ⟨_, a, F, rfl, ξ, hξa, hγξ⟩ := ZFSet.mem_sep.mp hpD
    have hξ1 : ξ ∈ aleph1In M :=
      ((mem_finSubsetsIn aleph1In_mem).mp (ZFSet.pair_mem_prod.mp (hHSub hpH)).1).2.1 hξa
    exact ZFSet.mem_asymm hγξ (hγBound ξ (ZFSet.mem_sep.mpr ⟨hξ1, a, F, hpH, hξa⟩))
  obtain ⟨C, _, hCClub, hCHit⟩ :=
    hL₀Guess A ((TransitiveModel.mem_powersetIn aleph1In_mem).mpr ⟨hAM, ZFSet.sep_subset⟩) hAUnc
  -- Pick any `α ∈ C` (nonempty since `C` is unbounded in `ω₁^M`).
  obtain ⟨α, hαC, _⟩ := hCClub.2.1 ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  have hα1 : α ∈ aleph1In M := hCClub.1 hαC
  obtain ⟨hαLim, hαCof⟩ := hCHit α hαC
  have hαLimMem : α ∈ limAleph1In M := ZFSet.mem_sep.mpr ⟨hα1, hαLim⟩
  -- `H` meets `E_α`, giving `(a₀, F₀) ∈ H` with `α ∈ F₀`, so `A ∩ ran(L₀(α)) ⊆ a₀` (finite!).
  obtain ⟨p₀, hp₀H, hp₀E⟩ := hHMeet _ (hEMem α hαLimMem)
  obtain ⟨_, a₀, F₀, rfl, hαF₀⟩ := ZFSet.mem_sep.mp hp₀E
  obtain ⟨ha₀, hF₀⟩ := ZFSet.pair_mem_prod.mp (hHSub hp₀H)
  obtain ⟨ha₀M, _, ha₀Fin⟩ := (mem_finSubsetsIn aleph1In_mem).mp ha₀
  -- Every finite subset of `α` (a limit ordinal) is strictly bounded below `α`!
  have hBoundα : ∃ β ∈ α, ∀ ξ ∈ a₀, ξ ∈ α → ξ ∈ β := by
    obtain ⟨k, g, _, hgInj, hgSurj⟩ := ha₀Fin
    have hInd : ∀ m : ℕ, m ≤ k → ∃ β ∈ α, ∀ j : ℕ, j < m →
        apply g (zfNat j) ∈ α → apply g (zfNat j) ∈ β := by
      intro m hmk; induction m with
      | zero =>
        refine ⟨∅, ?_, fun _ hj => by omega⟩
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero) hαLim.1 with
          hlt | heq | hgt
        · exact hlt
        · exact (hαLim.2.1 heq.symm).elim
        · exact (ZFSet.notMem_empty _ hgt).elim
      | succ m ih =>
        obtain ⟨β₁, hβ₁, h1⟩ := ih (by omega)
        by_cases hgm : apply g (zfNat m) ∈ α
        · rcases ZFSet.IsOrdinal.mem_trichotomous (hαLim.1.mem hβ₁) (hαLim.1.mem hgm) with
            hlt | heq | hgt
          · refine ⟨insert (apply g (zfNat m)) (apply g (zfNat m)), hαLim.2.2 _ hgm,
              fun j hj hja => ?_⟩
            rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hjm | rfl
            · exact ZFSet.mem_insert_of_mem _
                ((hαLim.1.mem hgm).isTransitive.mem_trans (h1 j hjm hja) hlt)
            · exact ZFSet.mem_insert _ _
          · refine ⟨insert β₁ β₁, hαLim.2.2 _ hβ₁, fun j hj hja => ?_⟩
            rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hjm | rfl
            · exact ZFSet.mem_insert_of_mem _ (h1 j hjm hja)
            · rw [← heq]; exact ZFSet.mem_insert _ _
          · refine ⟨β₁, hβ₁, fun j hj hja => ?_⟩
            rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hjm | rfl
            · exact h1 j hjm hja
            · exact hgt
        · refine ⟨β₁, hβ₁, fun j hj hja => ?_⟩
          rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.mp hj) with hjm | rfl
          · exact h1 j hjm hja
          · exact (hgm hja).elim
    obtain ⟨β, hβα, hβAll⟩ := hInd k le_rfl
    refine ⟨β, hβα, fun ξ hξa₀ hξα => ?_⟩
    obtain ⟨jW, hjW, hgj⟩ := hgSurj.2 ξ hξa₀
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjW)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hgInj.1) hgj]
    exact hβAll j (zfNat_mem_iff.mp hjW)
      ((apply_eq_of_mem (isFunction_of_isFunc hgInj.1) hgj).symm ▸ hξα)
  obtain ⟨β, hβα, hβAll⟩ := hBoundα
  obtain ⟨n, hnW, hβLn, hLnA⟩ := hαCof β hβα
  let ξ := apply (apply L₀ α) n
  have hξEq : ξ = apply (apply L α) n := by dsimp only [ξ]; rw [hLEq α hαLimMem]
  have hξα : ξ ∈ α := apply_mem_codomain (hL₀Lad α hα1 hαLim).2.1 hnW
  obtain ⟨_, a₁, F₁, hp₁H, hξa₁⟩ := ZFSet.mem_sep.mp hLnA
  obtain ⟨p₂, hp₂H, hp₂p₀, hp₂p₁⟩ := hHDir (ZFSet.pair a₀ F₀) hp₀H (ZFSet.pair a₁ F₁) hp₁H
  obtain ⟨a₂, ha₂, F₂, hF₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
  obtain ⟨ha₁, hF₁⟩ := ZFSet.pair_mem_prod.mp (hHSub hp₁H)
  have hLe0 := (ladderAvoidPoset_le_iff hLM hLFunc ha₂ hF₂ ha₀ hF₀).mp hp₂p₀
  have hLe1 := (ladderAvoidPoset_le_iff hLM hLFunc ha₂ hF₂ ha₁ hF₁).mp hp₂p₁
  have hξa₀ : ξ ∈ a₀ := by
    by_contra hNot
    have hPair : ZFSet.pair n ξ ∈ apply L α :=
      hξEq ▸ pair_apply_mem (isFunction_of_isFunc (hLad α hαLimMem).2.1)
        ((dom_eq_of_isFunc (hLad α hαLimMem).2.1).symm ▸ hnW)
    exact hLe0.2.2 ξ (hLe1.1 hξa₁) hNot α hαF₀ n hnW hPair
  exact ZFSet.mem_asymm hβLn (hβAll ξ hξa₀ hξα)

/-- **Model 4 Corollary 4 (`∃ M : CTM, ¬ ClubGuessingStarIn M`):** There exists a countable
transitive model of ZFC in which `♣*` fails (upgrading `♣*` to full ZFC independence!). -/
theorem exists_ctm_not_clubGuessingStar :
    ∃ M : CTM.{u}, ¬ ClubGuessingStarIn M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA⟩

end MAClubGuessing

/-! ### Section 4: Bundled Profiles for the Four Flagship Models -/

section BundledModelProfiles

/-- **Model 1 (`L`) Full Profile (12 / 12 axioms)**: there exists a countable transitive model
`M ⊨ ZFC + V = L + GCH + ♢*` in which every one of the 12 tracked set-theoretic axioms is decided:
- True (7): `CH`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `𝔱 = 𝔠`, `♢`, binary Souslin tree, `♣*`.
- False (5): `𝔠 = ℵ₂`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `2^{ℵ₁} = 𝔠`. -/
theorem exists_ctm_model1_L_profile :
    ∃ M : CTM.{u},
      CHIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      ClubGuessingStarIn M.carrier ∧
      GCHIn M.carrier ∧
      DiamondStarIn M.carrier := by
  obtain ⟨M, _, hGCH, hDS, hD⟩ := exists_ctm_constructible.{u}
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  exact ⟨M, hCH,
    chIn_implies_not_continuumEqAleph2In hCH,
    chIn_implies_not_continuumGtAleph2In hCH,
    chIn_implies_not_continuumGeAlephOmegaIn hCH,
    gchIn_implies_not_powerContinuumGeAlephOmegaIn hGCH,
    chIn_implies_not_powerAleph1EqContinuumIn hCH,
    chIn_implies_boundingNumberEqAleph1In hCH,
    chIn_implies_towerNumberEqAleph1In hCH,
    chIn_implies_towerNumberEqContinuumIn hCH,
    hD,
    diamondIn_implies_existsBinarySouslinTreeIn hD,
    diamondStarIn_implies_clubGuessingStarIn hDS,
    hGCH, hDS⟩

/-- **Model 2 (`L[Add(ω, ω₂)]`) Profile (11 / 12 axioms)**: forcing with `Add(ω, ω₂)` over `L`
yields a countable transitive model deciding 11 of the 12 tracked axioms (leaving only `♣*` open):
- True (5): `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, binary Souslin tree.
- False (6): `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `𝔱 = 𝔠`, `♢`. -/
theorem exists_ctm_model2_cohen_aleph2_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  have hccc : HasCCC M₀.carrier poset := cohenPoset_hasCCC aleph2In_mem
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hC2, hP1, hNotCH, hNotD⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  have ⟨_, _, hNotPowGe⟩ := ccc_aleph2_poset_cardinal_bounds M₀ poset hccc hPInj hGCH hG
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ aleph2In_mem hG
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ aleph2In_mem hG hT₀M hT₀⟩
  have hST : ExistsBinarySouslinTreeIn (M₀.extend poset hG).carrier :=
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      cohenPoset_preserves_binarySouslinTree M₀ aleph2In_mem hG hS₀M hS₀⟩
  exact ⟨M₀.extend poset hG, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hB1, hT1,
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1,
    hNotD, hST⟩

/-- **Model 3 (`L[Add(ω, ℵ_ω)]`) Profile (11 / 12 axioms)**: forcing with `Add(ω, ℵ_ω)` over `L`
yields a countable transitive model (where `𝔠 = 2^{ℵ₁} = ℵ_{ω+1}` by König's theorem) deciding
11 of the 12 tracked axioms (leaving only `♣*` open):
- True (7): `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `2^{ℵ₁} = 𝔠`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, binary Souslin tree.
- False (4): `CH`, `𝔠 = ℵ₂`, `𝔱 = 𝔠`, `♢`. -/
theorem exists_ctm_model3_cohen_alephOmega_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ContinuumGtAleph2In M.carrier ∧
      ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (alephOmegaIn M₀.carrier) alephOmegaIn_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hGeAω, hGt2, hPowGe⟩ := cohenPoset_alephOmega_axioms M₀ hG
  have hP1 := cohenPoset_alephOmega_powerAleph1EqContinuum M₀ hGCH hG
  have hNotCH := continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hNotC2 := continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hGeAω
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ alephOmegaIn_mem hG
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ alephOmegaIn_mem hG hT₀M hT₀⟩
  have hST : ExistsBinarySouslinTreeIn (M₀.extend poset hG).carrier :=
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      cohenPoset_preserves_binarySouslinTree M₀ alephOmegaIn_mem hG hS₀M hS₀⟩
  exact ⟨M₀.extend poset hG, hNotCH, hNotC2, hGt2, hGeAω, hPowGe, hP1, hB1, hT1,
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1,
    fun hD' => hNotCH (diamondIn_implies_chIn hD'), hST⟩

/-- **Model 4 (Solovay–Tennenbaum `MA(ℵ₁)`) Full Profile (12 / 12 axioms)**: forcing over `L` with
the length-`ω₂` finite-support ccc iteration yields a countable transitive model satisfying
`MA(ℵ₁)` in which every one of the 12 tracked set-theoretic axioms is decided:
- True (3): `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `𝔱 = 𝔠`.
- False (9): `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `♢`, binary Souslin
  tree, `♣*`. -/
theorem exists_ctm_model4_ma_aleph1_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ ClubGuessingStarIn M.carrier ∧
      MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ := exists_fsBookkeeping_of_gch (M := M₀.carrier) hGCH
  let P₂ := fsIterPoset M₀.carrier book hBookM hBookFunc (aleph2In M₀.carrier)
    (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₀.carrier P₂ :=
    fsIter_hasCCC M₀ hBookM hBookFunc (aleph2In M₀.carrier) (ZFSet.mem_insert _ _)
  have hPInj : HasInjectionIn M₀.carrier P₂.P (aleph2In M₀.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₀.carrier)
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P₂ P₂.one_mem_P
  let MG := (M₀.extend P₂ hG).carrier
  have hMA : MartinAxiomAleph1In MG := fsIter_satisfies_MA_aleph1 M₀ hBookM hBookFunc hBookHit hG
  have hNotB1 : ¬ BoundingNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn MG :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub : ¬ ClubGuessingStarIn MG :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotCH : ¬ CHIn MG := fun hCH => hNotT1 (chIn_implies_towerNumberEqAleph1In hCH)
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have ⟨hPowWTo2, hPow1To2, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ P₂ hCCC₂ hPInj hGCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨h2ToPowW, hPowWTo2⟩
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hTC : TowerNumberEqContinuumIn MG :=
    towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 hNotT1 hPowWTo2
  exact ⟨M₀.extend P₂ hG, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hNotB1, hNotT1, hTC,
    fun hD => hNotCH (diamondIn_implies_chIn hD), hNotST, hNotClub, hMA⟩

end BundledModelProfiles

end TopologyByExample.Forcing
