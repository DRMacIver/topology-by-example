/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Blocks of successor ordinals

Above any countable subset of `ω₂` there is an increasing sequence of infinite blocks of successor
ordinals.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Any countable subset of `ω₂^M` is strictly bounded below some ordinal in `ω₂^M`. -/
private lemma exists_bound_of_cntSubset_aleph2 {C : ZFSet.{u}}
    (hC : C ∈ cntSubsetsIn M (aleph2In M)) :
    ∃ d ∈ aleph2In M, ∀ x ∈ C, x ∈ d := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨hCM, hCSub, hCCnt⟩ := (mem_cntSubsetsIn h2M).mp hC
  by_cases hEmpty : C = ∅
  · exact ⟨∅, omega_subset_alephNatIn 2 ZFSet.omega_zero,
      fun x hx => (ZFSet.notMem_empty x (hEmpty ▸ hx)).elim⟩
  · have hNe : ∃ c0, c0 ∈ C := by
      by_contra h; push Not at h; apply hEmpty; ext x
      simp only [ZFSet.notMem_empty, iff_false]; exact h x
    obtain ⟨c0, hc0⟩ := hNe
    obtain ⟨g, hgM, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hCM hW hc0 hCCnt
    have hg2 : ZFSet.IsFunc ZFSet.omega (aleph2In M) g :=
      ⟨fun pr hpr => let ⟨a, ha, b, hb, hEq⟩ := ZFSet.mem_prod.mp (hgSurj.1.1 hpr);
        hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hCSub hb⟩, hgSurj.1.2⟩
    have hReg := isRegularCardinalIn_cardSuccIn (M := M) aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
    obtain ⟨d, hd2, hdBound⟩ := hReg.1.2.2 ZFSet.omega hReg.2 g hgM hg2
    refine ⟨d, hd2, fun x hx => ?_⟩
    obtain ⟨n, hn, hnx⟩ := hgSurj.2 x hx
    exact (apply_eq_of_mem (isFunction_of_isFunc hg2) hnx) ▸ hdBound n hn

/-- Given `d ∈ ω₂^M`, build `b : ω → ω₂^M` with `b(0) = zfSucc d` and `b(k+1) = zfSucc (b k)`. -/
private lemma exists_succ_block_above {d : ZFSet.{u}} (hd2 : d ∈ aleph2In M) :
    ∃ b ∈ TransitiveModel.funsIn M ZFSet.omega (aleph2In M),
      (∀ k ∈ ZFSet.omega, ∃ α ∈ aleph2In M, apply b k = zfSucc α) ∧
      (∀ k ∈ ZFSet.omega, d ∈ apply b k) ∧
      (∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, j ∈ k → apply b j ∈ apply b k) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let Step1 : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun k r y =>
    (k = ∅ ∧ y = zfSucc d) ∨
    (∃ j ∈ k, k = zfSucc j ∧ ∀ prev ∈ ran r, ZFSet.pair j prev ∈ r → y = zfSucc prev)
  have hStep1Def : Definable3 M Step1 := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((∀ z ∈ ρ 0, z ≠ z) ∧
          (∀ z ∈ ρ 2, z = ρ 3 ∨ z ∈ ρ 3) ∧ ρ 3 ∈ ρ 2 ∧ ∀ z ∈ ρ 3, z ∈ ρ 2) ∨
        (∃ j ∈ ρ 0, ((∀ z ∈ ρ 0, z = j ∨ z ∈ j) ∧ j ∈ ρ 0 ∧ ∀ z ∈ j, z ∈ ρ 0) ∧
          ∀ prev ∈ ran (ρ 1), ZFSet.pair j prev ∈ ρ 1 →
            (∀ z ∈ ρ 2, z = prev ∨ z ∈ prev) ∧ prev ∈ ρ 2 ∧ ∀ z ∈ prev, z ∈ ρ 2)) :=
      ((PureDelta0.ball 0 (PureDelta0.eq 0 0).not).and
        ((PureDelta0.ball 2 ((PureDelta0.eq 0 4).or (PureDelta0.mem 0 4))).and
          ((PureDelta0.mem 3 2).and (PureDelta0.ball 3 (PureDelta0.mem 0 3))))).or
      (PureDelta0.bex 0
        (((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
          ((PureDelta0.mem 0 1).and (PureDelta0.ball 0 (PureDelta0.mem 0 2)))).and
        (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
          ((PureDelta0.ball 4 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
            ((PureDelta0.mem 0 4).and (PureDelta0.ball 0 (PureDelta0.mem 0 5))))))))
    have hD := ((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | n => n)).spec (hT h2M hd2)
    refine hD.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, Step1]
    have hZ : ∀ x y : ZFSet.{u},
        ((∀ z ∈ y, z = x ∨ z ∈ x) ∧ x ∈ y ∧ ∀ z ∈ x, z ∈ y) ↔ y = zfSucc x := fun x y => by
      constructor
      · rintro ⟨h1, h2, h3⟩; ext z; rw [mem_zfSucc]
        exact ⟨fun hz => h1 z hz, fun h => h.elim (fun e => e ▸ h2) (h3 z)⟩
      · rintro rfl
        exact ⟨fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self x,
          fun z hz => mem_zfSucc.mpr (Or.inr hz)⟩
    have hE : ∀ x : ZFSet.{u}, (∀ z ∈ x, z ≠ z) ↔ x = ∅ := fun x =>
      ⟨fun h => by ext z; simp only [ZFSet.notMem_empty, iff_false]; exact fun hz => h z hz rfl,
       fun h z hz => (ZFSet.notMem_empty z (h ▸ hz)).elim⟩
    rw [hE, hZ]
    refine or_congr_right (exists_congr fun j => and_congr_right fun _ =>
      and_congr (hZ j (ρ 0)) (forall_congr' fun prev =>
        imp_congr_right fun _ => imp_congr_right fun _ => hZ prev (ρ 2)))
  have hStep1Ex : ∀ k ∈ ZFSet.omega, ∀ r ∈ M, ZFSet.IsFunc k (aleph2In M) r →
      (∀ j ∈ k, Step1 j (restrict r j) (apply r j)) → ∃ y ∈ aleph2In M, Step1 k r y := by
    intro k hk r _ hrFunc _
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    cases m with
    | zero =>
      exact ⟨zfSucc d, zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hd2, Or.inl ⟨rfl, rfl⟩⟩
    | succ m =>
      have hmIn : zfNat m ∈ zfNat (m + 1) :=
        zfNat_mem_iff.mpr (Nat.lt_succ_self m)
      have hPrev : apply r (zfNat m) ∈ aleph2In M := apply_mem_codomain hrFunc hmIn
      refine ⟨zfSucc (apply r (zfNat m)),
        zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hPrev,
        Or.inr ⟨zfNat m, hmIn, rfl, fun prev _ hMem => ?_⟩⟩
      rw [apply_eq_of_mem (isFunction_of_isFunc hrFunc) hMem]
  obtain ⟨b, hbFuns, hbStep⟩ := exists_ord_seq_of_step hW isOrdinal_omega h2M
    (zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hd2)
    hStep1Def hStep1Ex
  obtain ⟨_, hbFunc⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hbFuns
  have hb0 : apply b (zfNat 0) = zfSucc d := by
    rcases hbStep ∅ ZFSet.omega_zero with ⟨_, h⟩ | ⟨j, hj, _⟩
    · exact h
    · exact (ZFSet.notMem_empty j hj).elim
  have hbSucc : ∀ m : ℕ, apply b (zfNat (m + 1)) = zfSucc (apply b (zfNat m)) := by
    intro m
    rcases hbStep (zfNat (m + 1)) (zfNat_mem_omega (m + 1)) with ⟨h0, _⟩ | ⟨j, hj, hEq, hPrev⟩
    · exact (ZFSet.notMem_empty (zfNat m)
        (h0 ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m))).elim
    · have hjW : j ∈ ZFSet.omega :=
        isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1))
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hjW
      have hmn : n = m := Nat.succ.inj (zfNat_injective hEq.symm)
      subst hmn
      have hP := pair_apply_mem (isFunction_of_isFunc hbFunc)
        (dom_eq_of_isFunc hbFunc ▸ zfNat_mem_omega n)
      have hR : ZFSet.pair (zfNat n) (apply b (zfNat n)) ∈ restrict b (zfNat (n + 1)) :=
        pair_mem_restrict.mpr ⟨hP, zfNat_mem_iff.mpr (Nat.lt_succ_self n)⟩
      exact hPrev _ (mem_ran.mpr ⟨_, hR⟩) hR
  have hMono : ∀ m n : ℕ, m < n → apply b (zfNat m) ∈ apply b (zfNat n) := by
    intro m n hlt
    induction n with
    | zero => omega
    | succ n ih =>
      rw [hbSucc n]
      by_cases h : m = n
      · subst h; exact mem_zfSucc_self _
      · exact mem_zfSucc.mpr (Or.inr (ih (by omega)))
  refine ⟨b, hbFuns, fun k hk => ?_, fun k hk => ?_, fun j hj k hk hjk => ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    cases m with
    | zero => exact ⟨d, hd2, hb0⟩
    | succ m => exact ⟨apply b (zfNat m), apply_mem_codomain hbFunc (zfNat_mem_omega m), hbSucc m⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    cases m with
    | zero => rw [hb0]; exact mem_zfSucc_self d
    | succ m =>
      have hOrd : ZFSet.IsOrdinal (apply b (zfNat (m + 1))) :=
        isOrdinal_aleph2In.mem (apply_mem_codomain hbFunc (zfNat_mem_omega (m + 1)))
      exact hOrd.isTransitive.mem_trans (hb0 ▸ mem_zfSucc_self d)
        (hMono 0 (m + 1) (Nat.zero_lt_succ m))
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    exact hMono m n (zfNat_mem_iff.mp hjk)

/-- Build an `ω`-sequence of strictly increasing `ω`-blocks of successor ordinals in `ω₂^M`,
all strictly above a given countable set `S ⊆ ω₂^M`. -/
lemma exists_succ_blocks_above {S : ZFSet.{u}}
    (hS : S ∈ cntSubsetsIn M (aleph2In M)) :
    ∃ B ∈ TransitiveModel.funsIn M ZFSet.omega
        (TransitiveModel.funsIn M ZFSet.omega (aleph2In M)),
      (∀ L ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
        ∃ α ∈ aleph2In M, apply (apply B L) k = zfSucc α) ∧
      (∀ L ∈ ZFSet.omega, ∀ x ∈ S, ∀ k ∈ ZFSet.omega, x ∈ apply (apply B L) k) ∧
      (∀ L ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
        j ∈ k → apply (apply B L) j ∈ apply (apply B L) k) ∧
      (∀ L1 ∈ ZFSet.omega, ∀ L2 ∈ ZFSet.omega, L1 ∈ L2 →
        ∀ k1 ∈ ZFSet.omega, ∀ k2 ∈ ZFSet.omega,
          apply (apply B L1) k1 ∈ apply (apply B L2) k2) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : TransitiveModel.funsIn M ZFSet.omega (aleph2In M) ∈ M :=
    TransitiveModel.funsIn_mem hW h2M
  obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn h2M).mp hS
  let StepB : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun L r b =>
    (∀ k ∈ ZFSet.omega, ∀ y ∈ ran b, ZFSet.pair k y ∈ b →
      ∃ α ∈ aleph2In M, (∀ z ∈ y, z = α ∨ z ∈ α) ∧ α ∈ y ∧ ∀ z ∈ α, z ∈ y) ∧
    (∀ x ∈ S, ∀ k ∈ ZFSet.omega, ∀ y ∈ ran b, ZFSet.pair k y ∈ b → x ∈ y) ∧
    (∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, j ∈ k →
      ∀ y1 ∈ ran b, ZFSet.pair j y1 ∈ b →
      ∀ y2 ∈ ran b, ZFSet.pair k y2 ∈ b → y1 ∈ y2) ∧
    (∀ L' ∈ L, ∀ b' ∈ ran r, ZFSet.pair L' b' ∈ r →
      ∀ k1 ∈ ZFSet.omega, ∀ y1 ∈ ran b', ZFSet.pair k1 y1 ∈ b' →
      ∀ k2 ∈ ZFSet.omega, ∀ y2 ∈ ran b, ZFSet.pair k2 y2 ∈ b → y1 ∈ y2)
  have hStepBDef : Definable3 M StepB := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ k ∈ ρ 3, ∀ y ∈ ran (ρ 2), ZFSet.pair k y ∈ ρ 2 →
          ∃ α ∈ ρ 4, (∀ z ∈ y, z = α ∨ z ∈ α) ∧ α ∈ y ∧ ∀ z ∈ α, z ∈ y) ∧
        (∀ x ∈ ρ 5, ∀ k ∈ ρ 3, ∀ y ∈ ran (ρ 2), ZFSet.pair k y ∈ ρ 2 → x ∈ y) ∧
        (∀ j ∈ ρ 3, ∀ k ∈ ρ 3, j ∈ k →
          ∀ y1 ∈ ran (ρ 2), ZFSet.pair j y1 ∈ ρ 2 →
          ∀ y2 ∈ ran (ρ 2), ZFSet.pair k y2 ∈ ρ 2 → y1 ∈ y2) ∧
        (∀ L' ∈ ρ 0, ∀ b' ∈ ran (ρ 1), ZFSet.pair L' b' ∈ ρ 1 →
          ∀ k1 ∈ ρ 3, ∀ y1 ∈ ran b', ZFSet.pair k1 y1 ∈ b' →
          ∀ k2 ∈ ρ 3, ∀ y2 ∈ ran (ρ 2), ZFSet.pair k2 y2 ∈ ρ 2 → y1 ∈ y2)) :=
      (PureDelta0.ball 3 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
        (PureDelta0.bex 6 ((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
          ((PureDelta0.mem 0 1).and (PureDelta0.ball 0 (PureDelta0.mem 0 2)))))))).and
      ((PureDelta0.ball 5 (PureDelta0.ball 4 (PureDelta0.ball_ran 4
        ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem 2 0))))).and
      ((PureDelta0.ball 3 (PureDelta0.ball 4 ((PureDelta0.mem 1 0).imp
        (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 2 0 5).imp
          (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 2 0 6).imp (PureDelta0.mem 1 0)))))))).and
      (PureDelta0.ball 0 (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.ball 5 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
          (PureDelta0.ball 7 (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
            (PureDelta0.mem 2 0))))))))))))
    have hD := ((((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | 5 => 2 | n => n)).spec hW).spec h2M).spec
      hSM
    exact hD.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, StepB]
  obtain ⟨b0, hb0Funs, _, _, _⟩ :=
    exists_succ_block_above (M := M) (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  have hStepBEx : ∀ L ∈ ZFSet.omega, ∀ r ∈ M,
      ZFSet.IsFunc L (TransitiveModel.funsIn M ZFSet.omega (aleph2In M)) r →
      (∀ L' ∈ L, StepB L' (restrict r L') (apply r L')) →
      ∃ b ∈ TransitiveModel.funsIn M ZFSet.omega (aleph2In M), StepB L r b := by
    intro L hLW r hrM hrFunc _
    -- `U := S ∪ ⋃_{b' ∈ ran r} ran b'` is a countable subset of `ω₂^M`!
    let Rels := ZFSet.sep (fun z => ∃ b' ∈ ran r, z ∈ ran b') (aleph2In M)
    have hRelsM : Rels ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ b' ∈ ran (ρ 1), ∃ k ∈ ρ 2, ZFSet.pair k (ρ 0) ∈ b') :=
        PureDelta0.bex_ran 1 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 2 1))
      have hD1 := hRaw.toDefinable1 (M := M) [r, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h2M
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun b' => and_congr_right fun hb' => ⟨fun ⟨k, _, hkb⟩ =>
        mem_ran.mpr ⟨k, hkb⟩, fun hz => ?_⟩
      obtain ⟨k, hkb⟩ := mem_ran.mp hz
      obtain ⟨L', hL'⟩ := mem_ran.mp hb'
      have hb'F :=
        ((TransitiveModel.mem_funsIn hW h2M).mp (ZFSet.pair_mem_prod.mp (hrFunc.1 hL')).2).2
      exact ⟨k, (ZFSet.pair_mem_prod.mp (hb'F.1 hkb)).1, hkb⟩
    have hRelsCnt : IsCountableIn M Rels := by
      -- Map `(L', k) ∈ L × ω` to `apply (apply r L') k`, surjecting onto `Rels`!
      have hLM : L ∈ M := hT hW hLW
      have hLWM : ZFSet.prod L ZFSet.omega ∈ M := TransitiveModel.prod_mem hLM hW
      have hLWCnt : IsCountableIn M (ZFSet.prod L ZFSet.omega) :=
        hasInjectionIn_trans hLWM (TransitiveModel.prod_mem hW hW) hW
          (hasInjectionIn_prod_map hLM hW hW hW
            (hasInjectionIn_of_subset hLM (fun x hx =>
              isOrdinal_omega.isTransitive.mem_trans hx hLW))
            (hasInjectionIn_refl hW))
          hasInjectionIn_omega_prod_omega
      let g := ZFSet.sep (fun pr => ∃ L' ∈ L, ∃ k ∈ ZFSet.omega, ∃ b' ∈ ran r,
          ZFSet.pair L' b' ∈ r ∧ ∃ z ∈ Rels, ZFSet.pair k z ∈ b' ∧
          pr = ZFSet.pair (ZFSet.pair L' k) z) (ZFSet.prod (ZFSet.prod L ZFSet.omega) Rels)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ L' ∈ ρ 1, ∃ k ∈ ρ 2, ∃ b' ∈ ran (ρ 3), ZFSet.pair L' b' ∈ ρ 3 ∧
              ∃ z ∈ ρ 4, ZFSet.pair k z ∈ b' ∧
              ∃ p ∈ ρ 5, p = ZFSet.pair L' k ∧ ρ 0 = ZFSet.pair p z) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
            (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 1).and
              (PureDelta0.bex 9 ((PureDelta0.isPair 4 3 0).and (PureDelta0.isPair 0 1 5))))))))
        have hD1 := hRaw.toDefinable1 (M := M) [L, ZFSet.omega, r, Rels, ZFSet.prod L ZFSet.omega]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
          (TransitiveModel.prod_mem hLWM hRelsM)
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun L' => and_congr_right fun hL' =>
          exists_congr fun k => and_congr_right fun hk =>
          exists_congr fun b' => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun z => and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨p, _, hp, h0⟩ => hp ▸ h0, fun h0 =>
            ⟨ZFSet.pair L' k, ZFSet.pair_mem_prod.mpr ⟨hL', hk⟩, rfl, h0⟩⟩
      have hgSurj : IsSurjection (ZFSet.prod L ZFSet.omega) Rels g := by
        refine ⟨⟨ZFSet.sep_subset, fun pr hpr => ?_⟩, fun z hz => ?_⟩
        · obtain ⟨L', hL', k, hk, rfl⟩ := ZFSet.mem_prod.mp hpr
          have hP1 := pair_apply_mem (isFunction_of_isFunc hrFunc) (dom_eq_of_isFunc hrFunc ▸ hL')
          have hb'F := ((TransitiveModel.mem_funsIn hW h2M).mp (apply_mem_codomain hrFunc hL')).2
          have hP2 := pair_apply_mem (isFunction_of_isFunc hb'F) (dom_eq_of_isFunc hb'F ▸ hk)
          have hzR : apply (apply r L') k ∈ Rels := ZFSet.mem_sep.mpr
            ⟨apply_mem_codomain hb'F hk, apply r L', mem_ran.mpr ⟨L', hP1⟩, mem_ran.mpr ⟨k, hP2⟩⟩
          refine ⟨apply (apply r L') k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hzR⟩,
            L', hL', k, hk, apply r L', mem_ran.mpr ⟨L', hP1⟩, hP1, _, hzR, hP2, rfl⟩,
            fun z' hz' => ?_⟩
          obtain ⟨_, L1, _, k1, _, b1, _, h1, z1, _, h2, hEq⟩ := ZFSet.mem_sep.mp hz'
          obtain ⟨hLk, rfl⟩ := ZFSet.pair_inj.mp hEq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hLk
          have hb1 : b1 = apply r L' := (isFunction_of_isFunc hrFunc).2 L' b1 _ h1 hP1
          subst hb1
          exact (isFunction_of_isFunc hb'F).2 k z' _ h2 hP2
        · obtain ⟨_, b', hb', hzRan⟩ := ZFSet.mem_sep.mp hz
          obtain ⟨L', hL'b'⟩ := mem_ran.mp hb'
          have hL' : L' ∈ L := (ZFSet.pair_mem_prod.mp (hrFunc.1 hL'b')).1
          have hb'F := ((TransitiveModel.mem_funsIn hW h2M).mp
            (ZFSet.pair_mem_prod.mp (hrFunc.1 hL'b')).2).2
          obtain ⟨k, hkz⟩ := mem_ran.mp hzRan
          have hk : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hb'F.1 hkz)).1
          exact ⟨ZFSet.pair L' k, ZFSet.pair_mem_prod.mpr ⟨hL', hk⟩, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hL', hk⟩, hz⟩,
              L', hL', k, hk, b', hb', hL'b', z, hz, hkz, rfl⟩⟩
      exact isCountableIn_of_hasSurjectionIn hRelsM hLWM ⟨g, hgM, hgSurj⟩ hLWCnt
    have hUCnt : S ∪ Rels ∈ cntSubsetsIn M (aleph2In M) :=
      (mem_cntSubsetsIn h2M).mpr ⟨TransitiveModel.union_mem hSM hRelsM,
        fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hSSub h) (fun h =>
          (ZFSet.mem_sep.mp h).1),
        isCountableIn_union hSM hRelsM hSCnt hRelsCnt⟩
    obtain ⟨d, hd2, hdBound⟩ := exists_bound_of_cntSubset_aleph2 hUCnt
    obtain ⟨b, hbFuns, hbSucc, hbGt, hbMono⟩ := exists_succ_block_above hd2
    obtain ⟨_, hbFunc⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hbFuns
    refine ⟨b, hbFuns, ?_, ?_, ?_, ?_⟩
    · intro k hk y _ hky
      have hyEq : y = apply b k := (apply_eq_of_mem (isFunction_of_isFunc hbFunc) hky).symm
      obtain ⟨α, hα2, hEq⟩ := hbSucc k hk
      refine ⟨α, hα2, ?_⟩
      rw [hyEq, hEq]
      exact ⟨fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self α,
        fun z hz => mem_zfSucc.mpr (Or.inr hz)⟩
    · intro x hx k hk y _ hky
      rw [← apply_eq_of_mem (isFunction_of_isFunc hbFunc) hky]
      exact (isOrdinal_aleph2In.mem (apply_mem_codomain hbFunc hk)).isTransitive.mem_trans
        (hdBound x (ZFSet.mem_union.mpr (Or.inl hx))) (hbGt k hk)
    · intro j hj k hk hjk y1 _ hj1 y2 _ hk2
      rw [← apply_eq_of_mem (isFunction_of_isFunc hbFunc) hj1,
        ← apply_eq_of_mem (isFunction_of_isFunc hbFunc) hk2]
      exact hbMono j hj k hk hjk
    · intro L' _ b' hb' hL'b' k1 _ y1 _ hk1 k2 hk2 y2 _ hk2y
      have hb'F := ((TransitiveModel.mem_funsIn hW h2M).mp
        (ZFSet.pair_mem_prod.mp (hrFunc.1 hL'b')).2).2
      have hy1R : y1 ∈ Rels := ZFSet.mem_sep.mpr
        ⟨(ZFSet.pair_mem_prod.mp (hb'F.1 hk1)).2, b', hb', mem_ran.mpr ⟨k1, hk1⟩⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc hbFunc) hk2y]
      exact (isOrdinal_aleph2In.mem (apply_mem_codomain hbFunc hk2)).isTransitive.mem_trans
        (hdBound y1 (ZFSet.mem_union.mpr (Or.inr hy1R))) (hbGt k2 hk2)
  obtain ⟨B, hBFuns, hBStep⟩ := exists_ord_seq_of_step hW isOrdinal_omega hFM hb0Funs hStepBDef
    hStepBEx
  obtain ⟨_, hBFunc⟩ := (TransitiveModel.mem_funsIn hW hFM).mp hBFuns
  have hPairB : ∀ L ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
      ZFSet.pair k (apply (apply B L) k) ∈ apply B L := fun L hL k hk => by
    have hLF := ((TransitiveModel.mem_funsIn hW h2M).mp (apply_mem_codomain hBFunc hL)).2
    exact pair_apply_mem (isFunction_of_isFunc hLF) (dom_eq_of_isFunc hLF ▸ hk)
  refine ⟨B, hBFuns, fun L hL k hk => ?_, fun L hL x hx k hk => ?_,
    fun L hL j hj k hk hjk => ?_, fun L1 hL1 L2 hL2 h12 k1 hk1 k2 hk2 => ?_⟩
  · have hP := hPairB L hL k hk
    obtain ⟨α, hα2, h1, h2, h3⟩ := (hBStep L hL).1 k hk _ (mem_ran.mpr ⟨k, hP⟩) hP
    refine ⟨α, hα2, ?_⟩
    ext z; rw [mem_zfSucc]
    exact ⟨fun hz => h1 z hz, fun h => h.elim (fun e => e ▸ h2) (h3 z)⟩
  · have hP := hPairB L hL k hk
    exact (hBStep L hL).2.1 x hx k hk _ (mem_ran.mpr ⟨k, hP⟩) hP
  · have hP1 := hPairB L hL j hj
    have hP2 := hPairB L hL k hk
    exact (hBStep L hL).2.2.1 j hj k hk hjk _ (mem_ran.mpr ⟨j, hP1⟩) hP1 _ (mem_ran.mpr ⟨k,
      hP2⟩) hP2
  · have hPB1 := pair_apply_mem (isFunction_of_isFunc hBFunc) (dom_eq_of_isFunc hBFunc ▸ hL1)
    have hRes : ZFSet.pair L1 (apply B L1) ∈ restrict B L2 := pair_mem_restrict.mpr ⟨hPB1, h12⟩
    have hP1 := hPairB L1 hL1 k1 hk1
    have hP2 := hPairB L2 hL2 k2 hk2
    exact (hBStep L2 hL2).2.2.2 L1 h12 _ (mem_ran.mpr ⟨L1, hRes⟩) hRes
      k1 hk1 _ (mem_ran.mpr ⟨k1, hP1⟩) hP1 k2 hk2 _ (mem_ran.mpr ⟨k2, hP2⟩) hP2

end

end TopologyByExample.Forcing
