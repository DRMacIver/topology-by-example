/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.CriticalPoint

/-!
# The embedding and the cumulative hierarchy

A formula for the levels `V_α` of the cumulative hierarchy in a transitive model. The embedding into
the ultrapower sends `V_α` to the level with index `j α` of the ultrapower.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- First-order formula expressing `v_V = vStageIn M v_α` (for an ordinal `ρ α ∈ M`). -/
def ZFFormula.isVStageF (α V : ℕ) : ZFFormula :=
  .ex (.and (isSucc (α + 1) 0)
    (.ex (.and (isFunctionF 0)
      (.and (isDomF 0 1)
        (.and (ball 1 (all ((ZFFormula.ex (.and (pairMemF 2 0 3) (.mem 1 0))).iff
            (bex 1 (.ex (.and (pairMemF 1 0 4) (subset 2 0)))))))
          (pairMemF (α + 2) (V + 2) 0))))))

theorem realize_isVStageF {α V : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hαM : ρ α ∈ M) (hαOrd : ZFSet.IsOrdinal (ρ α)) (_hVM : ρ V ∈ M) :
    Realize M (isVStageF α V) ρ ↔ ρ V = vStageIn M (ρ α) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isVStageF, realize_ex]
  constructor
  · rintro ⟨s, hsM, hSucc, r, hrM, hrFn, hrDom, hStep, hPair⟩
    rw [realize_isSucc hT (by simpa only [envCons_succ] using hαM) hsM] at hSucc
    simp only [envCons_zero, envCons_succ] at hSucc
    rw [realize_isFunctionF hrM] at hrFn
    rw [realize_isDomF hrM (by simpa only [envCons_succ, envCons_zero] using hsM)] at hrDom
    rw [realize_pairMemF hrM] at hPair
    simp only [envCons_zero, envCons_succ] at hrDom hPair
    rw [realize_ball_of_transitive hT (by simpa using hsM)] at hStep
    have hsOrd : ZFSet.IsOrdinal s := hSucc ▸ ZFSet.isOrdinal_succ hαOrd
    have hEq : ∀ β, β ∈ s → apply r β = vStageIn M β := by
      intro β
      induction β using ZFSet.inductionOn with
      | h β ih =>
        intro hβs
        have hβM := hT hsM hβs
        have hβOrd := hsOrd.mem hβs
        have hStepβ := hStep β hβs
        rw [realize_all] at hStepβ
        have hAppβM : apply r β ∈ M := apply_mem hrM hβM
        ext y
        rw [mem_vStageIn_iff hβM hβOrd]
        constructor
        · intro hyApp
          have hyM := hT hAppβM hyApp
          have hyStep := hStepβ y hyM
          rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hβM)] at hyStep
          have hLHS : ∃ v ∈ M, Realize M (.and (pairMemF 2 0 3) (.mem 1 0))
              (envCons v (envCons y (envCons β (envCons r (envCons s ρ))))) := by
            refine ⟨apply r β, hAppβM, ?_⟩
            rw [realize_and, realize_pairMemF (by simpa using hrM), realize_mem]
            exact ⟨pair_apply_mem hrFn (hrDom.symm ▸ hβs), hyApp⟩
          obtain ⟨η, hηβ, hη⟩ := hyStep.mp hLHS
          rw [realize_ex] at hη
          obtain ⟨u, _, hu⟩ := hη
          rw [realize_and, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hrM),
            realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hyM)] at hu
          have hηs := hsOrd.isTransitive.mem_trans hηβ hβs
          have huEq : u = vStageIn M η := (apply_eq_of_mem hrFn hu.1).symm.trans (ih η hηβ hηs)
          refine ⟨hyM, ?_⟩
          have hyLe : y.rank ≤ η.rank := by
            rw [ZFSet.rank_le_iff]; intro z hzy
            exact ((mem_vStageIn_iff (hT hβM hηβ) (hβOrd.mem hηβ)).mp (huEq ▸ hu.2 hzy)).2
          exact lt_of_le_of_lt hyLe (ZFSet.rank_lt_of_mem hηβ)
        · rintro ⟨hyM, hyrk⟩
          have hyStep := hStepβ y hyM
          rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hβM)] at hyStep
          let η := y.rank.toZFSet
          have hηβ : η ∈ β := by
            rw [← hβOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨y.rank, hyrk, rfl⟩
          have hηs := hsOrd.isTransitive.mem_trans hηβ hβs
          have hηM := hT hβM hηβ
          have hRHS : ∃ η ∈ β, Realize M (.ex (.and (pairMemF 1 0 4) (subset 2 0)))
              (envCons η (envCons y (envCons β (envCons r (envCons s ρ))))) := by
            refine ⟨η, hηβ, ?_⟩
            rw [realize_ex]
            refine ⟨apply r η, apply_mem hrM hηM, ?_⟩
            rw [realize_and, realize_pairMemF (by simpa using hrM),
              realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hyM)]
            refine ⟨pair_apply_mem hrFn (hrDom.symm ▸ hηs), fun z hzy => ?_⟩
            dsimp only [envCons_zero, envCons_succ]
            rw [ih η hηβ hηs, mem_vStageIn_iff hηM (hβOrd.mem hηβ)]
            exact ⟨hT hyM hzy, by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hzy⟩
          obtain ⟨v, _, hv⟩ := hyStep.mpr hRHS
          rw [realize_and, realize_pairMemF (by simpa using hrM), realize_mem] at hv
          exact (apply_eq_of_mem hrFn hv.1) ▸ hv.2
    have hαs : ρ α ∈ s := hSucc.symm ▸ ZFSet.mem_insert _ _
    exact (apply_eq_of_mem hrFn hPair).symm.trans (hEq (ρ α) hαs)
  · intro heq
    let s := insert (ρ α) (ρ α)
    have hsM : s ∈ M := TransitiveModel.insert_mem hαM hαM
    have hsOrd : ZFSet.IsOrdinal s := ZFSet.isOrdinal_succ hαOrd
    let r := wfRecGraph (vStageStep M) s
    have hrM : r ∈ M := wfRecGraph_mem (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep hsM
    have hrFn : IsFunction r := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
      · obtain ⟨β, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨β, vStageIn M β, rfl⟩
      · obtain ⟨β₁, _, h1'⟩ := mem_wfRecGraph.mp h1
        obtain ⟨β₂, _, h2'⟩ := mem_wfRecGraph.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2'
        rfl
    have hrDom : dom r = s := by
      ext β; rw [mem_dom]
      constructor
      · rintro ⟨w, hw⟩; obtain ⟨β', hβ', hp⟩ := mem_wfRecGraph.mp hw
        exact (ZFSet.pair_inj.mp hp).1 ▸ hβ'
      · intro hβ; exact ⟨vStageIn M β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩⟩
    have hrApp : ∀ β ∈ s, apply r β = vStageIn M β := fun β hβ =>
      apply_eq_of_mem hrFn (mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩)
    refine ⟨s, hsM, (realize_isSucc hT (by simpa only [envCons_succ] using hαM) hsM).mpr rfl,
      r, hrM, (realize_isFunctionF hrM).mpr hrFn,
      (realize_isDomF hrM (by simpa using hsM)).mpr hrDom.symm, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hsM)]
      intro β hβs
      have hβM := hT hsM hβs
      have hβOrd := hsOrd.mem hβs
      rw [realize_all]
      intro y hyM
      rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hβM)]
      constructor
      · rintro ⟨v, _, hv⟩
        rw [realize_and, realize_pairMemF (by simpa using hrM), realize_mem] at hv
        have hvEq : v = vStageIn M β := (apply_eq_of_mem hrFn hv.1).symm.trans (hrApp β hβs)
        obtain ⟨_, hyrk⟩ := (mem_vStageIn_iff hβM hβOrd).mp (hvEq ▸ hv.2)
        let η := y.rank.toZFSet
        have hηβ : η ∈ β := by
          rw [← hβOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨y.rank, hyrk, rfl⟩
        have hηs := hsOrd.isTransitive.mem_trans hηβ hβs
        refine ⟨η, hηβ, ?_⟩
        rw [realize_ex]
        refine ⟨vStageIn M η, vStageIn_mem (hT hβM hηβ), ?_⟩
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hrM),
          realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hyM)]
        exact ⟨mem_wfRecGraph.mpr ⟨η, hηs, rfl⟩, fun z hzy =>
          (mem_vStageIn_iff (hT hβM hηβ) (hβOrd.mem hηβ)).mpr
            ⟨hT hyM hzy, by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hzy⟩⟩
      · rintro ⟨η, hηβ, hη⟩
        rw [realize_ex] at hη
        obtain ⟨u, _, hu⟩ := hη
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hrM),
          realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hyM)] at hu
        have hηs := hsOrd.isTransitive.mem_trans hηβ hβs
        have huEq : u = vStageIn M η := (apply_eq_of_mem hrFn hu.1).symm.trans (hrApp η hηs)
        have hyrk : y.rank < β.rank := by
          have hle : y.rank ≤ η.rank := by
            rw [ZFSet.rank_le_iff]; intro z hzy
            exact ((mem_vStageIn_iff (hT hβM hηβ) (hβOrd.mem hηβ)).mp (huEq ▸ hu.2 hzy)).2
          exact lt_of_le_of_lt hle (ZFSet.rank_lt_of_mem hηβ)
        refine ⟨vStageIn M β, vStageIn_mem hβM, ?_⟩
        rw [realize_and, realize_pairMemF (by simpa using hrM), realize_mem]
        exact ⟨mem_wfRecGraph.mpr ⟨β, hβs, rfl⟩, (mem_vStageIn_iff hβM hβOrd).mpr ⟨hyM, hyrk⟩⟩
    · rw [realize_pairMemF hrM]
      simp only [envCons_zero, envCons_succ, heq]
      exact mem_wfRecGraph.mpr ⟨ρ α, ZFSet.mem_insert _ _, rfl⟩

/-- `j_U (vStageIn M α) = vStageIn N_U (j_U α)` for every ordinal `α ∈ M`. -/
theorem ultrapowerEmb_vStageIn {κ lam U α : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    letI : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    ultrapowerEmb M hκM hWκ hlamM hU (vStageIn M α) =
      vStageIn (ultrapowerCarrier M hκM hWκ hlamM hU) (ultrapowerEmb M hκM hWκ hlamM hU α) := by
  let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
    transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  let ρ : ℕ → ZFSet.{u} := fun | 0 => α | _ => vStageIn M α
  have hρ : ∀ i, ρ i ∈ M := fun | 0 => hαM | _ + 1 => vStageIn_mem hαM
  have hM : Realize M (isVStageF 0 1) ρ := (realize_isVStageF hαM hαOrd (vStageIn_mem hαM)).mpr rfl
  have hN := (ultrapowerEmb_elementary hκM hWκ hlamM hU (isVStageF 0 1) ρ hρ).mp hM
  exact (realize_isVStageF (M := ultrapowerCarrier M hκM hWκ hlamM hU)
    (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hαM)
    (ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hαM hαOrd)
    (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU (vStageIn_mem hαM))).mp hN

end TopologyByExample.Forcing
