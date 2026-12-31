/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.OpenColouring.Statement
import all TopologyByExample.Forcing.OpenColouring.NoTower.Basic

/-!
# A club avoiding the chosen intervals

Closing an ordinal under the last coordinates of earlier triples gives
a club. No member of the club lies strictly above the first and at or
below the last coordinate of any selected triple.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NSVColouring

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem club_unbounded {seq : ZFSet.{u}}
    (hSeqM : seq ∈ M) (hSeqFn : IsFunction seq)
    (hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq)
    (hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
    (hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    {α₀ : ZFSet.{u}} (hα₀1 : α₀ ∈ aleph1In M) :
    ∃ lam ∈ ZFSet.sep (fun lam => lam ≠ ∅ ∧ ∀ β ∈ lam, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ∀ μ ∈ aleph1In M, ZFSet.pair β (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq → μ ∈ lam)
      (aleph1In M), α₀ ∈ lam := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let clStep : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if n = ∅ then insert α₀ α₀
    else ZFSet.sUnion (ZFSet.sep (fun γ => ∃ k ∈ n, n = insert k k ∧
        ∃ a ∈ ran r, ZFSet.pair k a ∈ r ∧
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair a (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ γ = insert μ μ) (aleph1In M))
  have hClBody (γI nI rI w1I seqI : ℕ) : PureDelta0 _ :=
    PureDelta0.bex nI ((PureDelta0.isSucc 0 (nI + 1)).and
      (PureDelta0.bex_ran (rI + 1) ((PureDelta0.pair_mem 1 0 (rI + 2)).and
        (PureDelta0.bex_ran (seqI + 2) ((PureDelta0.pair_mem 1 0 (seqI + 3)).and
          (PureDelta0.bex (w1I + 3) (PureDelta0.bex (w1I + 4) (PureDelta0.bex (w1I + 5)
            ((oca_nsv_isTrip_pd 3 2 1 0).and (PureDelta0.isSucc 0 (γI + 6)))))))))))
  have hClBodyIff : ∀ n r γ,
      (∃ k ∈ n, n = insert k k ∧ ∃ a ∈ ran r, ZFSet.pair k a ∈ r ∧
        ∃ t ∈ ran seq, ZFSet.pair a t ∈ seq ∧
          ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
            t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ γ = insert μ μ) ↔
      (∃ k ∈ n, n = insert k k ∧ ∃ a ∈ ran r, ZFSet.pair k a ∈ r ∧
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair a (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ γ = insert μ μ) := fun n r γ =>
    exists_congr fun k => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun a => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, _, hat, ξ, hξ, η, hη, μ, hμ, ht, hEq⟩ => ⟨ξ, hξ, η, hη, μ, hμ, ht ▸ hat, hEq⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hat, hEq⟩ =>
         ⟨_, mem_ran.mpr ⟨a, hat⟩, hat, ξ, hξ, η, hη, μ, hμ, rfl, hEq⟩⟩
  have hClStepM : ∀ n ∈ M, ∀ r ∈ M, clStep n r ∈ M := fun n hn r hr => by
    dsimp only [clStep]; split_ifs
    · exact hT h1M (isLimitOrdinal_aleph1In.2.2 α₀ hα₀1)
    · have hD1 := (hClBody 0 1 2 3 4).toDefinable1 (M := M) [n, r, aleph1In M, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable
          (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          oca_nsv_isTrip_iff]
        exact hClBodyIff n r _) h1M)
  have hClStepDef : Definable3 M (fun n r y => y = clStep n r) := by
    have hRaw : PureDelta0 _ :=
      ((PureDelta0.isEmpty 0).and (PureDelta0.eq 2 3)).or
      ((PureDelta0.isEmpty 0).not.and
        ((PureDelta0.ball 2 (PureDelta0.bex 5 ((PureDelta0.mem 1 0).and (hClBody 0 2 3 6 7)))).and
         (PureDelta0.ball 4 ((hClBody 0 1 2 5 6).imp (PureDelta0.ball 0 (PureDelta0.mem 0 4))))))
    have hD3 := hRaw.toDefinable3 (M := M) [insert α₀ α₀, aleph1In M, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hT h1M (isLimitOrdinal_aleph1In.2.2 α₀ hα₀1)
      · exact h1M
      · exact hSeqM)
    refine hD3.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff, clStep]
    split_ifs with h0
    · rw [h0]; simp
    · simp only [h0, false_and, false_or, not_false_eq_true, true_and]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sUnion]; constructor
        · intro hz; obtain ⟨γ, hγ1, hzγ, hB⟩ := h1 z hz
          exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ1, (hClBodyIff _ _ _).mp hB⟩, hzγ⟩
        · rintro ⟨γ, hγS, hzγ⟩; obtain ⟨hγ1, hB⟩ := ZFSet.mem_sep.mp hγS
          exact h2 γ hγ1 ((hClBodyIff _ _ _).mpr hB) z hzγ
      · intro hEq2; rw [hEq2]; constructor
        · intro z hz; obtain ⟨γ, hγS, hzγ⟩ := ZFSet.mem_sUnion.mp hz
          obtain ⟨hγ1, hB⟩ := ZFSet.mem_sep.mp hγS
          exact ⟨γ, hγ1, hzγ, (hClBodyIff _ _ _).mpr hB⟩
        · intro γ hγ1 hB z hzγ
          exact ZFSet.mem_sUnion.mpr ⟨γ, ZFSet.mem_sep.mpr ⟨hγ1, (hClBodyIff _ _ _).mp hB⟩, hzγ⟩
  let clGraph := wfRecGraph clStep ZFSet.omega.{u}
  have hClGraphM : clGraph ∈ M := wfRecGraph_mem hClStepM hClStepDef hW
  have hCl0 : wfRec clStep (zfNat.{u} 0) = insert α₀ α₀ := by
    rw [wfRec_eq]; dsimp only [clStep]; simp only [zfNat, ↓reduceIte]
  have hClStepSucc : ∀ k : ℕ, wfRec clStep (zfNat.{u} k) ∈ aleph1In M →
      ∀ ξ η μ, apply seq (wfRec clStep (zfNat.{u} k)) = ZFSet.pair (ZFSet.pair ξ η) μ →
        wfRec clStep (zfNat.{u} (k + 1)) = insert μ μ := fun k hk1 ξ η μ hEq => by
    obtain ⟨ξ', hξ', η', hη', μ', hμ', hEq', _, _⟩ := hSeqCoords _ hk1
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    rw [wfRec_eq]; dsimp only [clStep]
    have hNe : zfNat.{u} (k + 1) ≠ ∅ := fun h =>
      ZFSet.notMem_empty (zfNat k) (h ▸ ZFSet.mem_insert _ _)
    simp only [hNe, ↓reduceIte]
    have hPairS : ZFSet.pair (wfRec clStep (zfNat k)) (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq :=
      hEq ▸ hSeqDom _ hk1
    have hEqSing : ZFSet.sep (fun γ => ∃ j ∈ zfNat.{u} (k + 1), zfNat.{u} (k + 1) = insert j j ∧
        ∃ a ∈ ran (wfRecGraph clStep (zfNat (k + 1))),
          ZFSet.pair j a ∈ wfRecGraph clStep (zfNat (k + 1)) ∧
        ∃ ξ₁ ∈ aleph1In M, ∃ η₁ ∈ aleph1In M, ∃ μ₁ ∈ aleph1In M,
          ZFSet.pair a (ZFSet.pair (ZFSet.pair ξ₁ η₁) μ₁) ∈ seq ∧ γ = insert μ₁ μ₁) (aleph1In M) =
        {insert μ μ} := by
      ext γ; rw [ZFSet.mem_sep, ZFSet.mem_singleton]; constructor
      · rintro ⟨_, j, hj, hSuccEq, a, _, hja, ξ₁, _, η₁, _, μ₁, _, haS, rfl⟩
        obtain ⟨m, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hj)
        have hmEq : m = k := by
          have h1 : zfNat.{u} (k + 1) = zfNat.{u} (m + 1) := hSuccEq
          have := zfNat_injective h1; omega
        subst hmEq
        obtain ⟨_, _, hEqr⟩ := mem_wfRecGraph.mp hja
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqr
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hSeqFn.2 _ _ _ haS hPairS)
        rfl
      · rintro rfl
        have hkr : ZFSet.pair (zfNat k) (wfRec clStep (zfNat k)) ∈
            wfRecGraph clStep (zfNat (k + 1)) :=
          mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩
        exact ⟨isLimitOrdinal_aleph1In.2.2 μ hμ', zfNat k, ZFSet.mem_insert _ _, rfl,
          wfRec clStep (zfNat k), mem_ran.mpr ⟨_, hkr⟩, hkr, ξ, hξ', η, hη', μ, hμ', hPairS, rfl⟩
    rw [hEqSing, ZFSet.sUnion_singleton]
  have hClIn1 : ∀ k : ℕ, wfRec clStep (zfNat.{u} k) ∈ aleph1In M := fun k => by
    induction k with
    | zero => exact hCl0 ▸ isLimitOrdinal_aleph1In.2.2 α₀ hα₀1
    | succ k ih =>
      obtain ⟨ξk, _, ηk, _, μk, hμk1, hEqk, _, _⟩ := hSeqCoords _ ih
      rw [hClStepSucc k ih ξk ηk μk hEqk]; exact isLimitOrdinal_aleph1In.2.2 μk hμk1
  let B := ran clGraph
  have hBM : B ∈ M := ran_mem hClGraphM
  have hBSub : B ⊆ aleph1In M := fun a ha => by
    obtain ⟨n, hna⟩ := mem_ran.mp ha
    obtain ⟨n', hn'W, hEq⟩ := mem_wfRecGraph.mp hna
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
    exact hClIn1 k
  have hBCnt : IsCountableIn M B :=
    isCountableIn_of_hasSurjectionIn hBM hW ⟨clGraph, hClGraphM, ⟨fun pr hpr => by
      obtain ⟨n, hnW, rfl⟩ := mem_wfRecGraph.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨hnW, mem_ran.mpr ⟨n, hpr⟩⟩, fun n hnW =>
        ⟨wfRec clStep n, mem_wfRecGraph.mpr ⟨n, hnW, rfl⟩, fun y hy => by
          obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩⟩,
      fun a ha => let ⟨n, hna⟩ := mem_ran.mp ha
        let ⟨_, hnW, hEq⟩ := mem_wfRecGraph.mp hna
        ⟨n, (ZFSet.pair_inj.mp hEq).1 ▸ hnW, hna⟩⟩ isCountableIn_omega
  obtain ⟨γ, hγ1, hγB⟩ := exists_bound_of_isCountableIn_aleph1 hBM hBSub hBCnt
  let lam := ZFSet.sUnion B
  have hlam1 : lam ∈ aleph1In M := by
    have hlamOrd : ZFSet.IsOrdinal lam := by
      rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
      refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
      · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
        exact ZFSet.mem_sUnion.mpr ⟨b, hbB,
            (isOrdinal_aleph1In.mem (hBSub hbB)).isTransitive _ hxb hy⟩
      · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
        exact (isOrdinal_aleph1In.mem (hBSub hbB)).mem hxb
    rcases ZFSet.IsOrdinal.mem_trichotomous hlamOrd (isOrdinal_aleph1In.mem
      hγ1) with hlt | rfl | hgt
    · exact isOrdinal_aleph1In.isTransitive _ hγ1 hlt
    · exact hγ1
    · obtain ⟨b, hbB, hγb⟩ := ZFSet.mem_sUnion.mp hgt
      exact (ZFSet.mem_irrefl γ ((isOrdinal_aleph1In.mem hγ1).isTransitive _ (hγB b hbB) hγb)).elim
  have hMemB : ∀ k : ℕ, wfRec clStep (zfNat.{u} k) ∈ B := fun k =>
    mem_ran.mpr ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_omega k, rfl⟩⟩
  have hα₀lam : α₀ ∈ lam := ZFSet.mem_sUnion.mpr ⟨wfRec clStep (zfNat 0), hMemB 0,
    hCl0.symm ▸ ZFSet.mem_insert _ _⟩
  refine ⟨lam, ZFSet.mem_sep.mpr ⟨hlam1, fun h0 => ZFSet.notMem_empty α₀ (h0 ▸ hα₀lam),
    fun β hβlam ξ _ η _ μ _ hβPair => ?_⟩, hα₀lam⟩
  obtain ⟨b, hbB, hβb⟩ := ZFSet.mem_sUnion.mp hβlam
  obtain ⟨n, hnb⟩ := mem_ran.mp hbB
  obtain ⟨n', hn'W, hEq⟩ := mem_wfRecGraph.mp hnb
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
  have hbk1 := hClIn1 k
  obtain ⟨ξb, _, ηb, hηb1, μb, hμb1, hEqb, h1b, h2b⟩ := hSeqCoords _ hbk1
  have hμltξb : μ ∈ ξb := hSeqInc _ hbk1 β hβb ξ η μ ξb ηb μb (apply_eq_of_mem hSeqFn hβPair) hEqb
  have hμltμb : μ ∈ μb := (isOrdinal_aleph1In.mem hμb1).isTransitive _ h2b
    ((isOrdinal_aleph1In.mem hηb1).isTransitive _ h1b hμltξb)
  exact ZFSet.mem_sUnion.mpr ⟨wfRec clStep (zfNat (k + 1)), hMemB (k + 1), by
    rw [hClStepSucc k hbk1 ξb ηb μb hEqb]; exact ZFSet.mem_insert_of_mem _ hμltμb⟩

/-- The sequence admits a club missing each half-open interval of a chosen triple. -/
theorem exists_avoiding_club {seq : ZFSet.{u}}
    (hSeqM : seq ∈ M) (hSeqFn : IsFunction seq)
    (hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq)
    (hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
    (hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    (hSeqLe : ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ → α ⊆ ξ) :
    let C := ZFSet.sep (fun lam => lam ≠ ∅ ∧ ∀ β ∈ lam, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ∀ μ ∈ aleph1In M, ZFSet.pair β (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq → μ ∈ lam) (aleph1In M)
    C ∈ M ∧ IsClubIn M C ∧
    ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ →
      ∀ γ ∈ C, ¬ (ξ ∈ γ ∧ (γ ∈ μ ∨ γ = μ)) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let C := ZFSet.sep (fun lam => lam ≠ ∅ ∧ ∀ β ∈ lam, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ∀ μ ∈ aleph1In M, ZFSet.pair β (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq → μ ∈ lam) (aleph1In M)
  have hCM : C ∈ M := by
    have hRaw : PureDelta0 _ :=
      (PureDelta0.bex 0 (PureDelta0.eq 0 0)).and
      (PureDelta0.ball 0 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
        (PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 5
          ((oca_nsv_isTrip_pd 3 2 1 0).imp (PureDelta0.mem 0 5))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) h1M
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine and_congr ⟨fun ⟨z, hz, _⟩ h0 => ZFSet.notMem_empty z (h0 ▸ hz), fun hne => by
      by_contra hNo; push Not at hNo
      exact hne (ZFSet.ext fun z =>
        ⟨fun hz => (hNo z hz).elim, fun hz => (ZFSet.notMem_empty _ hz).elim⟩)⟩
      ⟨fun h β hβ ξ hξ η hη μ hμ hPair =>
        h β hβ _ (mem_ran.mpr ⟨β, hPair⟩) hPair ξ hξ η hη μ hμ rfl,
       fun h β hβ t _ hβt ξ hξ η hη μ hμ ht => h β hβ ξ hξ η hη μ hμ (ht ▸ hβt)⟩
  refine ⟨hCM, ⟨ZFSet.sep_subset,
    fun α₀ hα₀1 => club_unbounded hSeqM hSeqFn hSeqDom hSeqInc hSeqCoords hα₀1,
    fun lam hlam1 hlamNe hLim =>
      ZFSet.mem_sep.mpr ⟨hlam1, hlamNe, fun β hβlam ξ hξ η hη μ hμ hβPair => by
      obtain ⟨γ, hγC, hβγ, hγlam⟩ := hLim β hβlam
      exact (isOrdinal_aleph1In.mem hlam1).isTransitive _ hγlam
        ((ZFSet.mem_sep.mp hγC).2.2 β hβγ ξ hξ η hη μ hμ hβPair)⟩⟩,
    fun α hα1 ξ η μ hαEq γ hγC ⟨hξγ, hγμ⟩ => ?_⟩
  obtain ⟨hγ1, _, hγCl⟩ := ZFSet.mem_sep.mp hγC
  obtain ⟨ξ', hξ'1, η', hη'1, μ', hμ'1, hEq', _, _⟩ := hSeqCoords α hα1
  obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (hαEq.symm.trans hEq')
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
      (isOrdinal_aleph1In.mem hγ1) with hlt | hEqαγ | hgt
  · have hμγ : μ ∈ γ := hγCl α hlt ξ hξ'1 η hη'1 μ hμ'1 (hαEq ▸ hSeqDom α hα1)
    rcases hγμ with h | rfl
    · exact ZFSet.mem_irrefl γ ((isOrdinal_aleph1In.mem hγ1).isTransitive _ hμγ h)
    · exact ZFSet.mem_irrefl γ hμγ
  · exact ZFSet.mem_irrefl ξ (hSeqLe α hα1 ξ η μ hαEq (hEqαγ.symm ▸ hξγ))
  · exact ZFSet.mem_irrefl ξ (hSeqLe α hα1 ξ η μ hαEq
      ((isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hξγ))

end TopologyByExample.Forcing.NSVColouring
