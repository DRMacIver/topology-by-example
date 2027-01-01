/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.NSVTower.Definitions
import all TopologyByExample.Forcing.OpenColouring.NoTower.Basic

/-!
# Dense sets in the restricted NSV order

For each index ask for a finite bound on the left pair and a finite bound
on the right pair. There are only ℵ₁ many requests in the model, so
Martin's axiom applies to this family of dense sets.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NSVColouring

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- At each index the request for a bound on the first two coordinates is dense. -/
theorem firstPair_dense {A C seq : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A) (hCM : C ∈ M)
    (hSeqFn : IsFunction seq)
    (hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq)
    (hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
    (hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    (hNoClubHit : ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ →
      ∀ γ ∈ C, ¬ (ξ ∈ γ ∧ (γ ∈ μ ∨ γ = μ)))
    {Q : ForcingPoset M}
    (hQP : Q.P = ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
      F₀ ⊆ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C) ∧
      F₁ ⊆ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)) (nsvPoset M A C hAM hCM).P)
    (hQle : Q.le = ZFSet.sep (fun pr => pr ∈ (nsvPoset M A C hAM hCM).le) (ZFSet.prod Q.P Q.P))
    {α : ZFSet.{u}} (hα1 : α ∈ aleph1In M) :
    Q.IsDense (ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) Q.P) := by
  have hT := TransitiveModel.trans (M := M)
  intro p hpQ
  have hpQ' := hQP ▸ hpQ
  obtain ⟨hpP, F₀, F₁, rfl, hF₀S, hF₁S⟩ := ZFSet.mem_sep.mp hpQ'
  obtain ⟨_, hF₀F, _, hF₁F, hEqp, hDisj⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqp
  obtain ⟨ξ, hξ1, η, hη1, μ, hμ1, hαEq, h1α, h2α⟩ := hSeqCoords α hα1
  have hSM := nsvTriplesIn_mem (M := M) hCM
  obtain ⟨hF₀M, hF₀T, hF₀Fin⟩ := (mem_finSubsetsIn hSM).mp hF₀F
  obtain ⟨_, _, hF₁Fin⟩ := (mem_finSubsetsIn hSM).mp hF₁F
  have hPairBnd : ∀ t₁ ∈ F₁, ∃ N ∈ ZFSet.omega.{u},
      ∀ ξ₁ α₁ k₁, t₁ = ZFSet.pair (ZFSet.pair ξ₁ α₁) k₁ →
        ∀ n, n ∈ nsvBasicSet A ξ η N → n ∉ nsvBasicSet A ξ₁ α₁ k₁ := by
    intro t₁ ht₁
    obtain ⟨_, β, hβ1, _, _, ξβ, hξβ1, ηβ, hηβ1, μβ, hμβ1, hβPair, ht₁Eq⟩ :=
      ZFSet.mem_sep.mp (hF₁S ht₁)
    have hβEq : apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ := apply_eq_of_mem hSeqFn hβPair
    obtain ⟨_, _, _, _, _, _, hβEq', h1β, h2β⟩ := hSeqCoords β hβ1
    obtain ⟨h0b, rfl⟩ := ZFSet.pair_inj.mp (hβEq.symm.trans hβEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0b
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ1)
        (isOrdinal_aleph1In.mem hα1) with hlt | rfl | hgt
    · have hμβξ : μβ ∈ ξ := hSeqInc α hα1 β hlt ξβ ηβ μβ ξ η μ hβEq hαEq
      obtain ⟨N, hNW, hN⟩ := (hATower.2.2 μβ hμβ1 ξ hξ1 hμβξ).1
      refine ⟨insert N N, isLimitOrdinal_omega.2.2 N hNW, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      have hnW := oca_tower_mem_omega hATower hη1 (nsvBasicSet_mem_iff.mp hn0).1
      have hNn : N ∈ n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hnW) with h | rfl | h
        · exact h
        · exact ((nsvBasicSet_mem_iff.mp hn0).2.2 (ZFSet.mem_insert _ _)).elim
        · exact ((nsvBasicSet_mem_iff.mp hn0).2.2 (ZFSet.mem_insert_of_mem _ h)).elim
      exact (nsvBasicSet_mem_iff.mp hn0).2.1 (hN n (nsvBasicSet_mem_iff.mp hn1).1 hNn)
    · refine ⟨∅, ZFSet.omega_zero, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hαEq.symm.trans hβEq)).1
      exact (nsvBasicSet_mem_iff.mp hn1).2.1 (nsvBasicSet_mem_iff.mp hn0).1
    · have hμξβ : μ ∈ ξβ := hSeqInc β hβ1 α hgt ξ η μ ξβ ηβ μβ hαEq hβEq
      have hηηβ : η ∈ ηβ := (isOrdinal_aleph1In.mem hηβ1).isTransitive _ h1β
        ((isOrdinal_aleph1In.mem hξβ1).isTransitive _ hμξβ h2α)
      obtain ⟨N, hNW, hN⟩ := (hATower.2.2 η hη1 ηβ hηβ1 hηηβ).1
      refine ⟨insert N N, isLimitOrdinal_omega.2.2 N hNW, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      have hnW := oca_tower_mem_omega hATower hη1 (nsvBasicSet_mem_iff.mp hn0).1
      have hNn : N ∈ n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hnW) with h | rfl | h
        · exact h
        · exact ((nsvBasicSet_mem_iff.mp hn0).2.2 (ZFSet.mem_insert _ _)).elim
        · exact ((nsvBasicSet_mem_iff.mp hn0).2.2 (ZFSet.mem_insert_of_mem _ h)).elim
      exact (nsvBasicSet_mem_iff.mp hn1).2.1 (hN n (nsvBasicSet_mem_iff.mp hn0).1 hNn)
  obtain ⟨m, g, _, hgBij⟩ := hF₁Fin
  have hUnif : ∀ j : ℕ, j ≤ m → ∃ K ∈ ZFSet.omega.{u},
      ∀ i ∈ zfNat.{u} j, ∀ t₁ ∈ F₁, ZFSet.pair i t₁ ∈ g →
        ∀ ξ₁ α₁ k₁, t₁ = ZFSet.pair (ZFSet.pair ξ₁ α₁) k₁ →
          ∀ n, n ∈ nsvBasicSet A ξ η K → n ∉ nsvBasicSet A ξ₁ α₁ k₁ := by
    intro j hj; induction j with
    | zero => exact ⟨∅, ZFSet.omega_zero, fun i hi => (ZFSet.notMem_empty _ hi).elim⟩
    | succ j ih =>
      obtain ⟨K₁, hK₁W, h1⟩ := ih (by omega)
      obtain ⟨t₁, hjt₁, _⟩ := hgBij.1.1.2 (zfNat j) (zfNat_mem_iff.mpr (by omega))
      obtain ⟨K₂, hK₂W, h2⟩ := hPairBnd t₁ (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hjt₁)).2
      obtain ⟨K, hKW, h1K, h2K⟩ := oca_omega_max hK₁W hK₂W
      refine ⟨K, hKW, fun i hi t' ht' hit' ξ₁ α₁ k₁ ht'Eq n hn0 hn1 => ?_⟩
      have hSubW : ∀ K' ∈ ZFSet.omega.{u}, (K' ∈ K ∨ K' = K) →
          n ∈ nsvBasicSet A ξ η K → n ∈ nsvBasicSet A ξ η K' := fun K' _ hK'K hnK =>
        nsvBasicSet_mem_iff.mpr ⟨(nsvBasicSet_mem_iff.mp hnK).1, (nsvBasicSet_mem_iff.mp hnK).2.1,
          fun hnK' => (nsvBasicSet_mem_iff.mp hnK).2.2
            (hK'K.elim (fun h => (isOrdinal_omega.mem hKW).isTransitive _ h hnK') (fun h =>
              h ▸ hnK'))⟩
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hij
      · have htEq : t' = t₁ := (isFunction_of_isFunc hgBij.1.1).2 (zfNat j) t' t₁ hit' hjt₁
        subst htEq; exact h2 ξ₁ α₁ k₁ ht'Eq n (hSubW K₂ hK₂W h2K hn0) hn1
      · exact h1 i hij t' ht' hit' ξ₁ α₁ k₁ ht'Eq n (hSubW K₁ hK₁W h1K hn0) hn1
  obtain ⟨K, hKW, hKSpec⟩ := hUnif m le_rfl
  let t₀ := ZFSet.pair (ZFSet.pair ξ η) K
  have ht₀T : t₀ ∈ nsvTriplesIn M C := mem_nsvTriplesIn.mpr ⟨ξ, hξ1, η, hη1, K, hKW, rfl, h1α,
    fun γ hγC ⟨hξγ, hγη⟩ => hNoClubHit α hα1 ξ η μ hαEq γ hγC
      ⟨hξγ, Or.inl (hγη.elim (fun h => (isOrdinal_aleph1In.mem hμ1).isTransitive _ h2α h)
        (fun h => h ▸ h2α))⟩⟩
  have hαPair : ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq := hαEq ▸ hSeqDom α hα1
  have ht₀S₀ : t₀ ∈ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C) :=
    ZFSet.mem_sep.mpr ⟨ht₀T, α, hα1, K, hKW, ξ, hξ1, η, hη1, μ, hμ1, hαPair, rfl⟩
  have ht₀M : t₀ ∈ M := hT hSM ht₀T
  have hNewF₀ : insert t₀ F₀ ∈ finSubsetsIn M (nsvTriplesIn M C) :=
    (mem_finSubsetsIn hSM).mpr ⟨TransitiveModel.insert_mem ht₀M hF₀M,
      fun t ht => (ZFSet.mem_insert_iff.mp ht).elim (fun h => h ▸ ht₀T) (fun h => hF₀T h),
      isFiniteIn_insert ht₀M hF₀M hF₀Fin⟩
  have hqP : ZFSet.pair (insert t₀ F₀) F₁ ∈ (nsvPoset M A C hAM hCM).P :=
      (mem_nsvPoset_P hAM hCM).mpr
    ⟨insert t₀ F₀, hNewF₀, F₁, hF₁F, rfl,
      fun s₀ hs₀ s₁ hs₁ a₀ b₀ c₀ hEq0 a₁ b₁ c₁ hEq1 n hn0 hn1 => by
      rcases ZFSet.mem_insert_iff.mp hs₀ with rfl | hs₀'
      · obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp hEq0
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
        obtain ⟨i, hi, his₁⟩ := hgBij.2.2 s₁ hs₁
        exact hKSpec i hi s₁ hs₁ his₁ a₁ b₁ c₁ hEq1 n hn0 hn1
      · exact hDisj s₀ hs₀' s₁ hs₁ a₀ b₀ c₀ hEq0 a₁ b₁ c₁ hEq1 n hn0 hn1⟩
  have hqQ : ZFSet.pair (insert t₀ F₀) F₁ ∈ Q.P :=
      hQP.symm ▸ ZFSet.mem_sep.mpr ⟨hqP, insert t₀ F₀, F₁,
    rfl, fun t ht => (ZFSet.mem_insert_iff.mp ht).elim (fun h => h ▸ ht₀S₀) (fun h => hF₀S h), hF₁S⟩
  refine ⟨ZFSet.pair (insert t₀ F₀) F₁,
    ZFSet.mem_sep.mpr ⟨hqQ, insert t₀ F₀, F₁, rfl, K, hKW, ξ, hξ1, η, hη1, μ, hμ1, hαPair,
      ZFSet.mem_insert _ _⟩, ?_⟩
  change ZFSet.pair _ _ ∈ Q.le; rw [hQle]
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqQ, hpQ⟩,
    (nsvPoset_le_iff hAM hCM hqP hpP).mpr ⟨fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h => h⟩⟩

/-- At each index the request for a bound on the last two coordinates is dense. -/
theorem lastPair_dense {A C seq : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A) (hCM : C ∈ M) (hCSub : C ⊆ aleph1In M)
    (hSeqFn : IsFunction seq)
    (hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq)
    (hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
    (hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    (hNoClubHit : ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ →
      ∀ γ ∈ C, ¬ (ξ ∈ γ ∧ (γ ∈ μ ∨ γ = μ)))
    {Q : ForcingPoset M}
    (hQP : Q.P = ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
      F₀ ⊆ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C) ∧
      F₁ ⊆ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)) (nsvPoset M A C hAM hCM).P)
    (hQle : Q.le = ZFSet.sep (fun pr => pr ∈ (nsvPoset M A C hAM hCM).le) (ZFSet.prod Q.P Q.P))
    {α : ZFSet.{u}} (hα1 : α ∈ aleph1In M) :
    Q.IsDense (ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) Q.P) := by
  have hT := TransitiveModel.trans (M := M)
  intro p hpQ
  have hpQ' := hQP ▸ hpQ
  obtain ⟨hpP, F₀, F₁, rfl, hF₀S, hF₁S⟩ := ZFSet.mem_sep.mp hpQ'
  obtain ⟨_, hF₀F, _, hF₁F, hEqp, hDisj⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqp
  obtain ⟨ξ, hξ1, η, hη1, μ, hμ1, hαEq, h1α, h2α⟩ := hSeqCoords α hα1
  have hSM := nsvTriplesIn_mem (M := M) hCM
  obtain ⟨_, _, hF₀Fin⟩ := (mem_finSubsetsIn hSM).mp hF₀F
  obtain ⟨hF₁M, hF₁T, hF₁Fin⟩ := (mem_finSubsetsIn hSM).mp hF₁F
  have hPairBnd : ∀ t₀ ∈ F₀, ∃ N ∈ ZFSet.omega.{u},
      ∀ ξ₀ α₀ k₀, t₀ = ZFSet.pair (ZFSet.pair ξ₀ α₀) k₀ →
        ∀ n, n ∈ nsvBasicSet A ξ₀ α₀ k₀ → n ∉ nsvBasicSet A η μ N := by
    intro t₀ ht₀
    obtain ⟨_, β, hβ1, _, _, ξβ, hξβ1, ηβ, hηβ1, μβ, hμβ1, hβPair, ht₀Eq⟩ :=
      ZFSet.mem_sep.mp (hF₀S ht₀)
    have hβEq : apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ := apply_eq_of_mem hSeqFn hβPair
    obtain ⟨_, _, _, _, _, _, hβEq', h1β, h2β⟩ := hSeqCoords β hβ1
    obtain ⟨h0b, rfl⟩ := ZFSet.pair_inj.mp (hβEq.symm.trans hβEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0b
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ1)
        (isOrdinal_aleph1In.mem hα1) with hlt | rfl | hgt
    · have hμβξ : μβ ∈ ξ := hSeqInc α hα1 β hlt ξβ ηβ μβ ξ η μ hβEq hαEq
      have hηβη : ηβ ∈ η := (isOrdinal_aleph1In.mem hη1).isTransitive _ h1α
        ((isOrdinal_aleph1In.mem hξ1).isTransitive _ hμβξ h2β)
      obtain ⟨N, hNW, hN⟩ := (hATower.2.2 ηβ hηβ1 η hη1 hηβη).1
      refine ⟨insert N N, isLimitOrdinal_omega.2.2 N hNW, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      have hnW := oca_tower_mem_omega hATower hμ1 (nsvBasicSet_mem_iff.mp hn1).1
      have hNn : N ∈ n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hnW) with h | rfl | h
        · exact h
        · exact ((nsvBasicSet_mem_iff.mp hn1).2.2 (ZFSet.mem_insert _ _)).elim
        · exact ((nsvBasicSet_mem_iff.mp hn1).2.2 (ZFSet.mem_insert_of_mem _ h)).elim
      exact (nsvBasicSet_mem_iff.mp hn1).2.1 (hN n (nsvBasicSet_mem_iff.mp hn0).1 hNn)
    · refine ⟨∅, ZFSet.omega_zero, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hαEq.symm.trans hβEq)).1
      exact (nsvBasicSet_mem_iff.mp hn1).2.1 (nsvBasicSet_mem_iff.mp hn0).1
    · have hμξβ : μ ∈ ξβ := hSeqInc β hβ1 α hgt ξ η μ ξβ ηβ μβ hαEq hβEq
      obtain ⟨N, hNW, hN⟩ := (hATower.2.2 μ hμ1 ξβ hξβ1 hμξβ).1
      refine ⟨insert N N, isLimitOrdinal_omega.2.2 N hNW, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      have hnW := oca_tower_mem_omega hATower hμ1 (nsvBasicSet_mem_iff.mp hn1).1
      have hNn : N ∈ n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hnW) with h | rfl | h
        · exact h
        · exact ((nsvBasicSet_mem_iff.mp hn1).2.2 (ZFSet.mem_insert _ _)).elim
        · exact ((nsvBasicSet_mem_iff.mp hn1).2.2 (ZFSet.mem_insert_of_mem _ h)).elim
      exact (nsvBasicSet_mem_iff.mp hn0).2.1 (hN n (nsvBasicSet_mem_iff.mp hn1).1 hNn)
  obtain ⟨m, g, _, hgBij⟩ := hF₀Fin
  have hUnif : ∀ j : ℕ, j ≤ m → ∃ K ∈ ZFSet.omega.{u},
      ∀ i ∈ zfNat.{u} j, ∀ t₀ ∈ F₀, ZFSet.pair i t₀ ∈ g →
        ∀ ξ₀ α₀ k₀, t₀ = ZFSet.pair (ZFSet.pair ξ₀ α₀) k₀ →
          ∀ n, n ∈ nsvBasicSet A ξ₀ α₀ k₀ → n ∉ nsvBasicSet A η μ K := by
    intro j hj; induction j with
    | zero => exact ⟨∅, ZFSet.omega_zero, fun i hi => (ZFSet.notMem_empty _ hi).elim⟩
    | succ j ih =>
      obtain ⟨K₁, hK₁W, h1⟩ := ih (by omega)
      obtain ⟨t₀, hjt₀, _⟩ := hgBij.1.1.2 (zfNat j) (zfNat_mem_iff.mpr (by omega))
      obtain ⟨K₂, hK₂W, h2⟩ := hPairBnd t₀ (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hjt₀)).2
      obtain ⟨K, hKW, h1K, h2K⟩ := oca_omega_max hK₁W hK₂W
      refine ⟨K, hKW, fun i hi t' ht' hit' ξ₀ α₀ k₀ ht'Eq n hn0 hn1 => ?_⟩
      have hSubW : ∀ K' ∈ ZFSet.omega.{u}, (K' ∈ K ∨ K' = K) →
          n ∈ nsvBasicSet A η μ K → n ∈ nsvBasicSet A η μ K' := fun K' _ hK'K hnK =>
        nsvBasicSet_mem_iff.mpr ⟨(nsvBasicSet_mem_iff.mp hnK).1, (nsvBasicSet_mem_iff.mp hnK).2.1,
          fun hnK' => (nsvBasicSet_mem_iff.mp hnK).2.2
            (hK'K.elim (fun h => (isOrdinal_omega.mem hKW).isTransitive _ h hnK') (fun h =>
              h ▸ hnK'))⟩
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hij
      · have htEq : t' = t₀ := (isFunction_of_isFunc hgBij.1.1).2 (zfNat j) t' t₀ hit' hjt₀
        subst htEq; exact h2 ξ₀ α₀ k₀ ht'Eq n hn0 (hSubW K₂ hK₂W h2K hn1)
      · exact h1 i hij t' ht' hit' ξ₀ α₀ k₀ ht'Eq n hn0 (hSubW K₁ hK₁W h1K hn1)
  obtain ⟨K, hKW, hKSpec⟩ := hUnif m le_rfl
  let t₁ := ZFSet.pair (ZFSet.pair η μ) K
  have ht₁T : t₁ ∈ nsvTriplesIn M C := mem_nsvTriplesIn.mpr ⟨η, hη1, μ, hμ1, K, hKW, rfl, h2α,
    fun γ hγC ⟨hηγ, hγμ⟩ => hNoClubHit α hα1 ξ η μ hαEq γ hγC
      ⟨(isOrdinal_aleph1In.mem (hCSub hγC)).isTransitive _ hηγ h1α, hγμ⟩⟩
  have hαPair : ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq := hαEq ▸ hSeqDom α hα1
  have ht₁S₁ : t₁ ∈ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C) :=
    ZFSet.mem_sep.mpr ⟨ht₁T, α, hα1, K, hKW, ξ, hξ1, η, hη1, μ, hμ1, hαPair, rfl⟩
  have ht₁M : t₁ ∈ M := hT hSM ht₁T
  have hNewF₁ : insert t₁ F₁ ∈ finSubsetsIn M (nsvTriplesIn M C) :=
    (mem_finSubsetsIn hSM).mpr ⟨TransitiveModel.insert_mem ht₁M hF₁M,
      fun t ht => (ZFSet.mem_insert_iff.mp ht).elim (fun h => h ▸ ht₁T) (fun h => hF₁T h),
      isFiniteIn_insert ht₁M hF₁M hF₁Fin⟩
  have hqP : ZFSet.pair F₀ (insert t₁ F₁) ∈ (nsvPoset M A C hAM hCM).P :=
      (mem_nsvPoset_P hAM hCM).mpr
    ⟨F₀, hF₀F, insert t₁ F₁, hNewF₁, rfl,
      fun s₀ hs₀ s₁ hs₁ a₀ b₀ c₀ hEq0 a₁ b₁ c₁ hEq1 n hn0 hn1 => by
      rcases ZFSet.mem_insert_iff.mp hs₁ with rfl | hs₁'
      · obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
        obtain ⟨i, hi, his₀⟩ := hgBij.2.2 s₀ hs₀
        exact hKSpec i hi s₀ hs₀ his₀ a₀ b₀ c₀ hEq0 n hn0 hn1
      · exact hDisj s₀ hs₀ s₁ hs₁' a₀ b₀ c₀ hEq0 a₁ b₁ c₁ hEq1 n hn0 hn1⟩
  have hqQ : ZFSet.pair F₀ (insert t₁ F₁) ∈ Q.P :=
      hQP.symm ▸ ZFSet.mem_sep.mpr ⟨hqP, F₀, insert t₁ F₁,
    rfl, hF₀S, fun t ht => (ZFSet.mem_insert_iff.mp ht).elim (fun h => h ▸ ht₁S₁) (fun h => hF₁S h)⟩
  refine ⟨ZFSet.pair F₀ (insert t₁ F₁),
    ZFSet.mem_sep.mpr ⟨hqQ, F₀, insert t₁ F₁, rfl, K, hKW, ξ, hξ1, η, hη1, μ, hμ1, hαPair,
      ZFSet.mem_insert _ _⟩, ?_⟩
  change ZFSet.pair _ _ ∈ Q.le; rw [hQle]
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqQ, hpQ⟩,
    (nsvPoset_le_iff hAM hCM hqP hpP).mpr ⟨fun _ h => h, fun _ h => ZFSet.mem_insert_of_mem _ h⟩⟩

/-- The two families together form a set in the model of size at most ℵ₁. -/
theorem dense_family {QP seq : ZFSet.{u}}
    (hQPM : QP ∈ M) (hSeqM : seq ∈ M) :
    let D₀ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
        ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) QP
    let D₁ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
        ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) QP
    let 𝒟₀ := ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = D₀ α) (TransitiveModel.powersetIn M QP)
    let 𝒟₁ := ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = D₁ α) (TransitiveModel.powersetIn M QP)
    (∀ α ∈ aleph1In M, D₀ α ∈ M) ∧ (∀ α ∈ aleph1In M, D₁ α ∈ M) ∧
    (𝒟₀ ∪ 𝒟₁) ∈ M ∧ HasInjectionIn M (𝒟₀ ∪ 𝒟₁) (aleph1In M) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let D₀ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) QP
  let D₁ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) QP
  have hInD0 (pI αI wI seqI w1I : ℕ) : PureDelta0 _ :=
    PureDelta0.bex_pair pI (PureDelta0.bex (wI + 2) (PureDelta0.bex_ran (seqI + 3)
      ((PureDelta0.pair_mem (αI + 4) 0 (seqI + 4)).and
       (PureDelta0.bex (w1I + 4) (PureDelta0.bex (w1I + 5) (PureDelta0.bex (w1I + 6)
        ((oca_nsv_isTrip_pd 3 2 1 0).and (PureDelta0.bex 6 (oca_nsv_isTrip_pd 0 3 2 5)))))))))
  have hInD1 (pI αI wI seqI w1I : ℕ) : PureDelta0 _ :=
    PureDelta0.bex_pair pI (PureDelta0.bex (wI + 2) (PureDelta0.bex_ran (seqI + 3)
      ((PureDelta0.pair_mem (αI + 4) 0 (seqI + 4)).and
       (PureDelta0.bex (w1I + 4) (PureDelta0.bex (w1I + 5) (PureDelta0.bex (w1I + 6)
        ((oca_nsv_isTrip_pd 3 2 1 0).and (PureDelta0.bex 5 (oca_nsv_isTrip_pd 0 2 1 5)))))))))
  have hP0 : ∀ α p, (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ s ∈ ran seq, ZFSet.pair α s ∈ seq ∧ ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        s = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ∃ t ∈ F₀, t = ZFSet.pair (ZFSet.pair ξ η) k) ↔
      (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
            ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) :=
    fun α p => exists_congr fun F₀ => exists_congr fun F₁ => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ =>
      ⟨fun ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs, t, htF, ht⟩ =>
        ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs, ht ▸ htF⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hαs, htF⟩ =>
         ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl, _, htF, rfl⟩⟩
  have hP1 : ∀ α p, (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ s ∈ ran seq, ZFSet.pair α s ∈ seq ∧ ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        s = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ∃ t ∈ F₁, t = ZFSet.pair (ZFSet.pair η μ) k) ↔
      (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
            ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) :=
    fun α p => exists_congr fun F₀ => exists_congr fun F₁ => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ =>
      ⟨fun ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs, t, htF, ht⟩ =>
        ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs, ht ▸ htF⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hαs, htF⟩ =>
         ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl, _, htF, rfl⟩⟩
  have hD₀Mem : ∀ α ∈ aleph1In M, D₀ α ∈ M := fun α hα => by
    have hD1 := (hInD0 0 3 1 2 4).toDefinable1 (M :=
        M) [ZFSet.omega.{u}, seq, α, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact hSeqM
      · exact hT h1M hα
      · exact h1M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) hQPM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    exact hP0 α _
  have hD₁Mem : ∀ α ∈ aleph1In M, D₁ α ∈ M := fun α hα => by
    have hD1 := (hInD1 0 3 1 2 4).toDefinable1 (M :=
        M) [ZFSet.omega.{u}, seq, α, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact hSeqM
      · exact hT h1M hα
      · exact h1M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) hQPM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    exact hP1 α _
  let sur0 := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ TransitiveModel.powersetIn M QP,
      pr = ZFSet.pair α D ∧ D = D₀ α) (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M QP))
  let sur1 := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ TransitiveModel.powersetIn M QP,
      pr = ZFSet.pair α D ∧ D = D₁ α) (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M QP))
  have hSur0M : sur0 ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (hInD0 0 2 7 8 4))).and
         (PureDelta0.ball 5 ((hInD0 0 2 7 8 4).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M QP, QP, ZFSet.omega.{u}, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact TransitiveModel.powersetIn_mem hQPM
        · exact hQPM
        · exact hW
        · exact hSeqM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem h1M (TransitiveModel.powersetIn_mem hQPM))
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun D => and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨h1, h2⟩; ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => let ⟨hpQ, hB⟩ := h1 p hp; ⟨hpQ, (hP0 α p).mp hB⟩,
        fun ⟨hpQ, hB⟩ => h2 p hpQ ((hP0 α p).mpr hB)⟩
    · rintro rfl
      exact ⟨fun p hp => let ⟨hpQ, hB⟩ := ZFSet.mem_sep.mp hp; ⟨hpQ, (hP0 α p).mpr hB⟩,
        fun p hpQ hB => ZFSet.mem_sep.mpr ⟨hpQ, (hP0 α p).mp hB⟩⟩
  have hSur1M : sur1 ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (hInD1 0 2 7 8 4))).and
         (PureDelta0.ball 5 ((hInD1 0 2 7 8 4).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M QP, QP, ZFSet.omega.{u}, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact TransitiveModel.powersetIn_mem hQPM
        · exact hQPM
        · exact hW
        · exact hSeqM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem h1M (TransitiveModel.powersetIn_mem hQPM))
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun D => and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨h1, h2⟩; ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => let ⟨hpQ, hB⟩ := h1 p hp; ⟨hpQ, (hP1 α p).mp hB⟩,
        fun ⟨hpQ, hB⟩ => h2 p hpQ ((hP1 α p).mpr hB)⟩
    · rintro rfl
      exact ⟨fun p hp => let ⟨hpQ, hB⟩ := ZFSet.mem_sep.mp hp; ⟨hpQ, (hP1 α p).mpr hB⟩,
        fun p hpQ hB => ZFSet.mem_sep.mpr ⟨hpQ, (hP1 α p).mp hB⟩⟩
  have hMk : ∀ (Df : ZFSet.{u} → ZFSet.{u}),
      (∀ α ∈ aleph1In M, Df α ∈ M ∧ Df α ⊆ QP) →
      ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ TransitiveModel.powersetIn M QP,
        pr = ZFSet.pair α D ∧ D = Df α)
        (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M QP)) ∈ M →
      ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = Df α) (TransitiveModel.powersetIn M QP) ∈ M ∧
      HasInjectionIn M (ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = Df α)
        (TransitiveModel.powersetIn M QP)) (aleph1In M) := fun Df hDf hSM => by
    let sur := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ TransitiveModel.powersetIn M QP,
      pr = ZFSet.pair α D ∧ D = Df α) (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M QP))
    let 𝒟f := ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = Df α) (TransitiveModel.powersetIn M QP)
    have hEq : 𝒟f = ran sur := by
      ext D; rw [ZFSet.mem_sep, mem_ran]; constructor
      · rintro ⟨hDP, α, hα1, rfl⟩
        exact ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hDP⟩, α, hα1, Df α, hDP, rfl,
            rfl⟩⟩
      · rintro ⟨α, hαD⟩
        obtain ⟨_, α', hα', D', hD', hEq, hDEq⟩ := ZFSet.mem_sep.mp hαD
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq; exact ⟨hD', α', hα', hDEq⟩
    have h𝒟M : 𝒟f ∈ M := hEq ▸ ran_mem hSM
    refine ⟨h𝒟M, hasInjectionIn_of_hasSurjectionIn h𝒟M h1M ⟨sur, hSM, ⟨fun pr hpr =>
        ?_, fun α hα1 => ?_⟩,
      fun D hD => ?_⟩⟩
    · obtain ⟨_, α, hα1, D, hDP, rfl, hDEq⟩ := ZFSet.mem_sep.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨hα1, ZFSet.mem_sep.mpr ⟨hDP, α, hα1, hDEq⟩⟩
    · have hDP := (TransitiveModel.mem_powersetIn hQPM).mpr (hDf α hα1)
      refine ⟨Df α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hDP⟩, α, hα1, Df α, hDP,
        rfl, rfl⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq', hDEq⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'; exact hDEq
    · obtain ⟨hDP, α, hα1, rfl⟩ := ZFSet.mem_sep.mp hD
      exact ⟨α, hα1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hDP⟩, α, hα1, Df α, hDP, rfl,
          rfl⟩⟩
  obtain ⟨h𝒟₀M, h𝒟₀Inj⟩ := hMk D₀ (fun α hα => ⟨hD₀Mem α hα, ZFSet.sep_subset⟩) hSur0M
  obtain ⟨h𝒟₁M, h𝒟₁Inj⟩ := hMk D₁ (fun α hα => ⟨hD₁Mem α hα, ZFSet.sep_subset⟩) hSur1M
  exact ⟨hD₀Mem, hD₁Mem, TransitiveModel.union_mem h𝒟₀M h𝒟₁M,
    hasInjectionIn_union_aleph1 h𝒟₀M h𝒟₁M h𝒟₀Inj h𝒟₁Inj⟩

end TopologyByExample.Forcing.NSVColouring
