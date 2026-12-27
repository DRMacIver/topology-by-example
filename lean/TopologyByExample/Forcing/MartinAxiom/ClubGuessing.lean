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
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets

/-!
# Martin's axiom refutes club guessing

Martin's axiom for `ℵ₁` dense sets refutes the club guessing principle `♣*`: no ladder system on
`ω₁` meets every uncountable set cofinally on a club. So `♣*` fails in some countable transitive
model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section MAClubGuessing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A family `𝒟 ∈ M` of at most `ℵ₁` dense sets of `ladderAvoidPoset`. It contains, for each
`γ ∈ ω₁^M`, the set of `(a, F)` with a member of `a` above `γ`, and for each `α ∈ limAleph1In M` the
set of `(a, F)` with `α ∈ F`. -/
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

/-- Martin's Axiom at `ℵ₁` refutes Good's club-guessing principle `♣*` (`ClubGuessingStarIn M`).
-/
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

/-- The principle `♣*` fails in some countable transitive model of ZFC. -/
theorem exists_ctm_not_clubGuessingStar :
    ∃ M : CTM.{u}, ¬ ClubGuessingStarIn M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA⟩

end MAClubGuessing

end TopologyByExample.Forcing
