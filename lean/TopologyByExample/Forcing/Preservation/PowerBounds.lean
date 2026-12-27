/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.AlephOmega
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.Tower
public import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets

/-!
# Powers of small cardinals in ccc extensions

A ccc forcing of size at most `ℵ₂` over a model of GCH makes `2 ^ ω` and `2 ^ ℵ₁` at most `ℵ₂` and
`2 ^ 𝔠` less than `ℵ_ω`. Adding `ℵ_ω` Cohen reals to a model of GCH gives `2 ^ ℵ₁ = 𝔠`. By König's
theorem `ℵ_ω` is not the size of the continuum.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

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

/-- Forcing over `M ⊨ GCH` with any ccc poset of size `≤ ℵ₂` produces a generic extension `MG`
satisfying `𝒫^{MG}(ω) ↪ ω₂^{MG}`, `𝒫^{MG}(ω₁^{MG}) ↪ ω₂^{MG}`, and `¬ (ℵ_ω ≤ 2^𝔠)` (since `2^𝔠 ≤
ℵ₃ < ℵ_ω`). -/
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

/-- In any `[TransitiveModel M]`, `ℵ_ω^M` cannot be the cardinality of `𝒫^M(ω)` — if `ℵ_ω ≤ 𝔠`,
then `𝒫^M(ω)` does not inject into `ℵ_ω^M` (hence `ℵ_{ω+1} ≤ 𝔠`). -/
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

/-- If `M` satisfies GCH, then `2 ^ ℵ₁ = 𝔠` in the extension of `M` by `Add(ω, ℵ_ω)`. -/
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

end

end TopologyByExample.Forcing
