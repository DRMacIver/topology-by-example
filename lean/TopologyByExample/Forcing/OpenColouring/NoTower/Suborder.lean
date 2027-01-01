/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.NSVTower.Definitions
import all TopologyByExample.Forcing.OpenColouring.NoTower.Basic

/-!
# Restricting the NSV order

Keep the first two indices of each selected triple on the left of the
condition, the last two on the right. Compatibility still amounts to
taking unions, so the restriction inherits the countable chain condition.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NSVColouring

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The selected conditions and their order belong to the model, with at most ℵ₁ conditions. -/
theorem subposet_mem {C seq : ZFSet.{u}}
    (hCM : C ∈ M) (hSeqM : seq ∈ M) {A : ZFSet.{u}} (hAM : A ∈ M) :
    let S₀ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C)
    let S₁ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)
    let P_full := nsvPoset M A C hAM hCM
    let QP := ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁) P_full.P
    let Qle := ZFSet.sep (fun pr => pr ∈ P_full.le) (ZFSet.prod QP QP)
    QP ∈ M ∧ Qle ∈ M ∧ HasInjectionIn M QP (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let S₀ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C)
  let S₁ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)
  have hS₀M : S₀ ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 6
          ((oca_nsv_isTrip_pd 3 2 1 0).and (oca_nsv_isTrip_pd 6 2 1 4))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega.{u}, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) (nsvTriplesIn_mem hCM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ =>
      ⟨fun ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs, ht⟩ => ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs, ht⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hαs, ht⟩ =>
         ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl, ht⟩⟩
  have hS₁M : S₁ ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 6
          ((oca_nsv_isTrip_pd 3 2 1 0).and (oca_nsv_isTrip_pd 6 1 0 4))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega.{u}, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) (nsvTriplesIn_mem hCM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ =>
      ⟨fun ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs, ht⟩ => ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs, ht⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hαs, ht⟩ =>
         ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl, ht⟩⟩
  let P_full := nsvPoset M A C hAM hCM
  let QP := ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁) P_full.P
  have hQPM : QP ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ F₀ F₁, ρ 0 = ZFSet.pair F₀ F₁ ∧ (∀ t ∈ F₀, t ∈ ρ 1) ∧ (∀ t ∈ F₁, t ∈ ρ 2)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
        (PureDelta0.ball 0 (PureDelta0.mem 0 5)))
    have hD1 := hRaw.toDefinable1 (M := M) [S₀, S₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl)
      P_full.P_mem
  have hQleM : ZFSet.sep (fun pr => pr ∈ P_full.le) (ZFSet.prod QP QP) ∈ M := by
    have hD1 := (PureDelta0.mem 0 1).toDefinable1 (M := M) [P_full.le] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ P_full.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hQPM hQPM)
  have hQInj : HasInjectionIn M QP (aleph1In M) := by
    have hP1 := hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In
    have hSM := nsvTriplesIn_mem (M := M) hCM
    have hSInj : HasInjectionIn M (nsvTriplesIn M C) (aleph1In M) :=
      hasInjectionIn_trans hSM (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) hW) h1M
        (hasInjectionIn_of_subset hSM ZFSet.sep_subset)
        (hasInjectionIn_trans (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) hW)
          (TransitiveModel.prod_mem h1M h1M) h1M
          (hasInjectionIn_prod_map (TransitiveModel.prod_mem h1M h1M) hW h1M h1M hP1
            (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hP1)
    have hFinInj : HasInjectionIn M (finSubsetsIn M (nsvTriplesIn M C)) (aleph1In M) :=
      hasInjectionIn_finSubsetsIn hSM h1M isCardinalIn_aleph1In omega_subset_aleph1In hSInj
    exact hasInjectionIn_trans hQPM P_full.P_mem h1M
      (hasInjectionIn_of_subset hQPM ZFSet.sep_subset)
      (hasInjectionIn_trans P_full.P_mem
        (TransitiveModel.prod_mem (finSubsetsIn_mem hSM) (finSubsetsIn_mem hSM)) h1M
        (hasInjectionIn_of_subset P_full.P_mem (by
          change nsvPosetP M A C ⊆ _; exact ZFSet.sep_subset))
        (hasInjectionIn_trans
          (TransitiveModel.prod_mem (finSubsetsIn_mem hSM) (finSubsetsIn_mem hSM))
          (TransitiveModel.prod_mem h1M h1M) h1M
          (hasInjectionIn_prod_map (finSubsetsIn_mem hSM) (finSubsetsIn_mem hSM)
            h1M h1M hFinInj hFinInj) hP1))
  exact ⟨hQPM, hQleM, hQInj⟩

/-- Compatibility in the ambient order suffices for compatibility in the restriction. -/
theorem subposet_ccc {A C S₀ S₁ : ZFSet.{u}}
    (hAM : A ∈ M) (hCM : C ∈ M) (hPCCC : HasCCC M (nsvPoset M A C hAM hCM))
    {Q : ForcingPoset M}
    (hQP : Q.P = ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁)
      (nsvPoset M A C hAM hCM).P)
    (hQle : Q.le = ZFSet.sep (fun pr => pr ∈ (nsvPoset M A C hAM hCM).le) (ZFSet.prod Q.P Q.P)) :
    HasCCC M Q := by
  let P_full := nsvPoset M A C hAM hCM
  intro U hUM hAnti
  refine hPCCC U hUM ⟨fun p hp => ZFSet.sep_subset (hQP ▸ hAnti.1 hp),
    fun p hp q hq hne hComp => ?_⟩
  obtain ⟨hpP, F₀, F₁, rfl, hF₀S, hF₁S⟩ := ZFSet.mem_sep.mp (hQP ▸ hAnti.1 hp)
  obtain ⟨hqP, G₀, G₁, rfl, hG₀S, hG₁S⟩ := ZFSet.mem_sep.mp (hQP ▸ hAnti.1 hq)
  obtain ⟨hFG, hGF⟩ := (nsvPoset_compat_iff hAM hCM hpP hqP).mp hComp
  obtain ⟨_, hF₀F, _, hF₁F, hEqp, hDP⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqp
  obtain ⟨_, hG₀F, _, hG₁F, hEqq, hDQ⟩ := (mem_nsvPoset_P hAM hCM).mp hqP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqq
  have hSM := nsvTriplesIn_mem (M := M) hCM
  obtain ⟨hF₀M, hF₀T, hF₀Fin⟩ := (mem_finSubsetsIn hSM).mp hF₀F
  obtain ⟨hF₁M, hF₁T, hF₁Fin⟩ := (mem_finSubsetsIn hSM).mp hF₁F
  obtain ⟨hG₀M, hG₀T, hG₀Fin⟩ := (mem_finSubsetsIn hSM).mp hG₀F
  obtain ⟨hG₁M, hG₁T, hG₁Fin⟩ := (mem_finSubsetsIn hSM).mp hG₁F
  have hrFull : ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁) ∈ P_full.P := (mem_nsvPoset_P hAM hCM).mpr
    ⟨F₀ ∪ G₀, (mem_finSubsetsIn hSM).mpr ⟨TransitiveModel.union_mem hF₀M hG₀M,
      fun _ ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₀T h) (fun h => hG₀T h),
      isFiniteIn_union hF₀M hG₀M hF₀Fin hG₀Fin⟩,
     F₁ ∪ G₁, (mem_finSubsetsIn hSM).mpr ⟨TransitiveModel.union_mem hF₁M hG₁M,
      fun _ ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₁T h) (fun h => hG₁T h),
      isFiniteIn_union hF₁M hG₁M hF₁Fin hG₁Fin⟩, rfl, fun t₀ ht₀ t₁ ht₁ => by
        rcases ZFSet.mem_union.mp ht₀ with h0 | h0 <;> rcases ZFSet.mem_union.mp ht₁ with h1 | h1
        · exact hDP t₀ h0 t₁ h1
        · exact hFG t₀ h0 t₁ h1
        · exact hGF t₀ h0 t₁ h1
        · exact hDQ t₀ h0 t₁ h1⟩
  have hrQ : ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁) ∈ Q.P := hQP.symm ▸ ZFSet.mem_sep.mpr ⟨hrFull,
    F₀ ∪ G₀, F₁ ∪ G₁, rfl,
    fun _ ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₀S h) (fun h => hG₀S h),
    fun _ ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₁S h) (fun h => hG₁S h)⟩
  exact hAnti.2 _ hp _ hq hne ⟨_, hrQ,
    by
      change ZFSet.pair _ _ ∈ Q.le; rw [hQle]
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrQ, hAnti.1 hp⟩,
        (nsvPoset_le_iff hAM hCM hrFull hpP).mpr ⟨fun _ h => ZFSet.mem_union.mpr (Or.inl h),
          fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩⟩,
    by
      change ZFSet.pair _ _ ∈ Q.le; rw [hQle]
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrQ, hAnti.1 hq⟩,
        (nsvPoset_le_iff hAM hCM hrFull hqP).mpr ⟨fun _ h => ZFSet.mem_union.mpr (Or.inr h),
          fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩⟩

end TopologyByExample.Forcing.NSVColouring
