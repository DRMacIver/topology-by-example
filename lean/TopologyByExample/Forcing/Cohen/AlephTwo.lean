/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.DiamondCH
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Adding `ℵ₂` Cohen reals under GCH

If the ground model satisfies the generalized continuum hypothesis, then `𝔠 = ℵ₂` and `2^ℵ₁ = 𝔠`
hold in the extension by `Add(ω, ω₂)`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `GCHIn M`, `antichainsIn M (cohenPoset M ω₂)` injects into `ω₂^M`. -/
theorem hasInjectionIn_antichains_cohen_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (antichainsIn M (cohenPoset M (aleph2In M) aleph2In_mem)) (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  let poset := cohenPoset M (aleph2In M) aleph2In_mem
  have hAntM := antichainsIn_mem poset
  have hccc := cohenPoset_hasCCC (M := M) (aleph2In_mem (M := M))
  have hPInj : HasInjectionIn M poset.P (aleph2In M) :=
    hasInjectionIn_cohenPoset_card hω2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  have hFunsPTo2 :
      HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} poset.P) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.funsIn_mem hW poset.P_mem)
      (TransitiveModel.funsIn_mem hW hω2M) hω2M
      (hasInjectionIn_funsIn_of_codomain hW poset.P_mem hω2M hPInj)
      (hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH)
  -- `funsIn M ω poset.P` surjects onto `NonemptyAnt := antichainsIn M poset \ {∅}` via `ran`!
  let NonemptyAnt := antichainsIn M poset \ {∅}
  have hNAM : NonemptyAnt ∈ M := TransitiveModel.sdiff_mem hAntM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  have hFPM := TransitiveModel.funsIn_mem hW poset.P_mem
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
      f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} poset.P ∧ A ∈ NonemptyAnt ∧
      ((ran f ∈ NonemptyAnt ∧ A = ran f) ∨ (ran f ∉ NonemptyAnt ∧ A = p0A)))
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega.{u} poset.P) NonemptyAnt)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=FP, 2=NA, 3=p0A`
        ∃ f A, ρ 0 = ZFSet.pair f A ∧ f ∈ ρ 1 ∧ A ∈ ρ 2 ∧
          ((∃ B ∈ ρ 2, (∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B) ∧ A = B) ∨
           ((∀ B ∈ ρ 2, ¬ ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B))) ∧ A = ρ 3))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.eq 0 5)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega.{u} poset.P, NonemptyAnt, p0A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun f => exists_congr fun A => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ B, ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B)) ↔ B = ran f := fun B =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨B, hB, h1, h2, hAB⟩ => by rw [hAB, ← (hEqRan B).mp ⟨h1, h2⟩]; exact ⟨hB, rfl⟩,
         fun ⟨hB, hAB⟩ => ⟨ran f, hB, fun _ h => h, fun _ h => h, hAB⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hr => hall (ran f) hr ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot B hB hiff => hnot ((hEqRan B).mp hiff ▸ hB)⟩))
      (TransitiveModel.prod_mem hFPM hNAM)
  have hSurj :
      HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} poset.P) NonemptyAnt := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩, fun A hA => ?_⟩
    · by_cases hrNA : ran f ∈ NonemptyAnt
      · refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hrNA⟩,
          f, ran f, rfl, hf, hrNA, Or.inl ⟨hrNA, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrNA).elim
      · refine ⟨p0A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hp0AM⟩,
          f, p0A, rfl, hf, hp0AM, Or.inr ⟨hrNA, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrNA hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hAAnt, hAne⟩ := ZFSet.mem_sdiff.mp hA
      obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAAnt
      have hne : ∃ s₀, s₀ ∈ A := by
        rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨s₀, hs₀⟩
        · exact (hAne (ZFSet.mem_singleton.mpr rfl)).elim
        · exact ⟨s₀, hs₀⟩
      obtain ⟨s₀, hs₀⟩ := hne
      obtain ⟨f, hfFP, hran⟩ :=
        exists_funsIn_ran_eq_of_isCountableIn hAM poset.P_mem hAnti.1 (hccc A hAM hAnti) hs₀
      exact ⟨f, hfFP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfFP, hA⟩,
        f, A, rfl, hfFP, hA, Or.inl ⟨hran.symm ▸ hA, hran.symm⟩⟩⟩
  have hNATo2 : HasInjectionIn M NonemptyAnt (aleph2In M) :=
    hasInjectionIn_trans hNAM hFPM hω2M
      (hasInjectionIn_of_hasSurjectionIn hNAM hFPM hSurj) hFunsPTo2
  have hSubIns : antichainsIn M poset ⊆ insert ∅ NonemptyAnt := fun A hA => by
    by_cases h0 : A = ∅
    · exact h0 ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _
        (ZFSet.mem_sdiff.mpr ⟨hA, fun h => h0 (ZFSet.mem_singleton.mp h)⟩)
  obtain ⟨eNA, heNAM, heNAInj⟩ := hNATo2
  let eAll := insert (ZFSet.pair ∅ (aleph2In M)) eNA
  have heAllM : eAll ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) hω2M) heNAM
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M := TransitiveModel.insert_mem hω2M hω2M
  have heAllInj : HasInjectionIn M (insert ∅ NonemptyAnt) (insert (aleph2In M) (aleph2In M)) := by
    refine ⟨eAll, heAllM, ⟨fun p hp => ?_, fun A hA => ?_⟩, fun A₁ hA₁ A₂ hA₂ y _ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | h'
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨A, hA, y, hy, rfl⟩ := ZFSet.mem_prod.mp (heNAInj.1.1 h')
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hA, ZFSet.mem_insert_of_mem _ hy⟩
    · rcases ZFSet.mem_insert_iff.mp hA with rfl | hA'
      · refine ⟨aleph2In M, ZFSet.mem_insert _ _, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact (ZFSet.pair_inj.mp hp).2
        · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h')).1).2
            (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨y, hAy, hU⟩ := heNAInj.1.2 A hA'
        refine ⟨y, ZFSet.mem_insert_of_mem _ hAy, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact ((ZFSet.mem_sdiff.mp hA').2 (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp hp).1)).elim
        · exact hU y' h'
    · rcases ZFSet.mem_insert_iff.mp h1 with hp1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with hp2 | h2'
      · exact (ZFSet.pair_inj.mp hp1).1.trans (ZFSet.pair_inj.mp hp2).1.symm
      · have hyEq := (ZFSet.pair_inj.mp hp1).2
        exact (ZFSet.mem_irrefl (aleph2In M)
          (hyEq ▸ (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h2')).2)).elim
      · have hyEq := (ZFSet.pair_inj.mp hp2).2
        exact (ZFSet.mem_irrefl (aleph2In M)
          (hyEq ▸ (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h1')).2)).elim
      · have hA1' := (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h1')).1
        have hA2' := (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h2')).1
        have hy2 := (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h1')).2
        exact heNAInj.2 A₁ hA1' A₂ hA2' y hy2 h1' h2'
  exact hasInjectionIn_trans hAntM (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNAM)
    hω2M (hasInjectionIn_of_subset hAntM hSubIns)
    (hasInjectionIn_trans (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNAM)
      hIns2M hω2M heAllInj (hasInjectionIn_insert_card hω2M (omega_subset_alephNatIn 2) hω2M))

/-- Forcing with `Add(ω, ω₂)` over a `CTM` satisfying `GCH` yields
`𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `¬ CH`, and `¬ ♢`. -/
theorem cohenPoset_aleph2_cardinal_axioms (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    let MG := (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier
    ContinuumEqAleph2In MG ∧ PowerAleph1EqContinuumIn MG ∧ ¬ CHIn MG ∧ ¬ DiamondIn MG := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc := cohenPoset_hasCCC (M := M.carrier) (aleph2In_mem (M := M.carrier))
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M poset hccc hG
  have hW_MG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hPowWMG := TransitiveModel.powersetIn_mem (M := MG) hW_MG
  have hPow1MG := TransitiveModel.powersetIn_mem (M := MG) (aleph1In_mem (M := MG))
  have hAntTo2 := hasInjectionIn_antichains_cohen_aleph2_of_gch (M := M.carrier) hGCH
  -- Lower bound `ω₂^{MG} ↪ 𝒫^{MG}(ω)`.
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    rw [h2Eq]
    exact cohenPoset_hasInjectionIn_powersetIn_omega M aleph2In_mem hG
  -- Upper bound `𝒫^{MG}(ω) ↪ ω₂^{MG}` via `ccc_powersetIn_injects_funsIn_antichains`.
  have hPowWTo2 : HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) := by
    have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG TransitiveModel.omega_mem
    have h2 : HasInjectionIn M.carrier
        (TransitiveModel.funsIn M.carrier ZFSet.omega.{u} (antichainsIn M.carrier poset))
        (aleph2In M.carrier) :=
      hasInjectionIn_trans
        (TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset))
        (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph2In_mem) aleph2In_mem
        (hasInjectionIn_funsIn_of_codomain TransitiveModel.omega_mem (antichainsIn_mem poset)
          aleph2In_mem hAntTo2)
        (hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH)
    obtain ⟨f, hfM, hfInj⟩ := h2
    have hFunsMG : TransitiveModel.funsIn M.carrier ZFSet.omega.{u}
        (antichainsIn M.carrier poset) ∈ MG :=
      subset_genericExtension poset hG.one_mem
        (TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset))
    exact hasInjectionIn_trans hPowWMG hFunsMG (aleph2In_mem (M := MG)) h1
      ⟨f, subset_genericExtension poset hG.one_mem hfM, h2Eq.symm ▸ hfInj⟩
  -- `2^{ℵ₁} = 𝔠`: `𝒫^{MG}(ω₁) ↪ funsIn M ω₁ Antichains ↪ ω₂ ↪ 𝒫^{MG}(ω)`.
  have hPow1ToPowW : PowerAleph1EqContinuumIn MG := by
    have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG (aleph1In_mem (M := M.carrier))
    have h2 : HasInjectionIn M.carrier
        (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (antichainsIn M.carrier poset))
        (aleph2In M.carrier) :=
      hasInjectionIn_trans
        (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem poset))
        (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
        (hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem poset)
          aleph2In_mem hAntTo2)
        (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)
    obtain ⟨f, hfM, hfInj⟩ := h2
    have hFunsMG : TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (antichainsIn M.carrier poset) ∈ MG :=
      subset_genericExtension poset hG.one_mem
        (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem poset))
    have hPow1To2 :
        HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) := by
      rw [h1Eq]
      exact hasInjectionIn_trans (h1Eq ▸ hPow1MG) hFunsMG (aleph2In_mem (M := MG)) h1
        ⟨f, subset_genericExtension poset hG.one_mem hfM, h2Eq.symm ▸ hfInj⟩
    exact hasInjectionIn_trans hPow1MG (aleph2In_mem (M := MG)) hPowWMG hPow1To2 h2ToPowW
  have hNotCH : ¬ CHIn MG := cohenPoset_not_CH M hG
  have hNotD : ¬ DiamondIn MG := fun hD => hNotCH (diamondIn_implies_chIn hD)
  exact ⟨⟨h2ToPowW, hPowWTo2⟩, hPow1ToPowW, hNotCH, hNotD⟩

end TopologyByExample.Forcing
