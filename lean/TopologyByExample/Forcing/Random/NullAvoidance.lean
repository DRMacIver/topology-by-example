/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.CantorReals
public import TopologyByExample.Forcing.Random.Complement
public import TopologyByExample.Forcing.Random.Cylinders
public import TopologyByExample.Forcing.Random.FiniteExhaustion
public import TopologyByExample.Forcing.Random.MeasureAlgebra
public import TopologyByExample.Forcing.Random.SouslinTrees
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp

/-!
# Conditions about a null set

For a name of the code of a null set and a block of coordinates we define the conditions which force
the random real of the block to avoid the set, and the conditions which refute that the name gives a
code of a null set. The set of all these conditions lies in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section NullCodeAvoidance

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `PureDelta0` predicate expressing `s ∈ rndPullbackTree e_I e R`: env indices `0=s, 1=ω, 2=R,
3=e_I, 4=e, 5=zfNat 2`. -/
theorem rnd_pureDelta0_memPullback :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 1, ∃ t ∈ ρ 2, dom t = n ∧
        ∀ j ∈ dom (ρ 0), ∀ i ∈ n, ∀ x ∈ ran (ρ 3),
          ZFSet.pair j x ∈ ρ 4 → ZFSet.pair i x ∈ ρ 3 →
          ∀ b ∈ ρ 5, ZFSet.pair j b ∈ ρ 0 → ZFSet.pair i b ∈ t) :=
  PureDelta0.ball 1 (PureDelta0.bex 3 ((rnd_pureDelta0_domEq 0 1).and
    (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 7
      ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 8).imp
        (PureDelta0.ball 10 ((PureDelta0.pair_mem 3 0 6).imp
          (PureDelta0.pair_mem 2 0 4))))))))))

/-- Condition `w` forces every bit of `s ∈ rndBinSeqs` along block `α` under `π`. -/
def rndForcesSeq (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ π α w s : ZFSet.{u}) : Prop :=
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ∃ e_w ∈ ESet, ∃ T_w ∈ TSet, w = ZFSet.pair e_w T_w ∧
    ∀ m ∈ dom s, ∀ b ∈ zfNat.{u} 2, ZFSet.pair m b ∈ s →
      ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α m ∧
        ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e_w ∧
          (b = zfNat.{u} 1 → ∀ t ∈ T_w, ZFSet.pair i (zfNat.{u} 0) ∉ t) ∧
          (b = zfNat.{u} 0 → ∀ t ∈ T_w, ZFSet.pair i (zfNat.{u} 1) ∉ t)

/-- `rndForcesSeq` is downward closed under `(randomPoset M κ).Le`. -/
theorem rndForcesSeq_mono {κ π α w₁ w₂ s : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hLe : (randomPoset M κ hκM hωκ).Le w₁ w₂)
    (hF : rndForcesSeq M κ π α w₂ s) : rndForcesSeq M κ π α w₁ s := by
  obtain ⟨e₂, _, T₂, _, rfl, hSpec⟩ := hF
  have hw₁P : w₁ ∈ (randomPoset M κ hκM hωκ).P :=
    (ZFSet.pair_mem_prod.mp ((randomPoset M κ hκM hωκ).le_subset hLe)).1
  obtain ⟨e₁, he₁F, T₁, hT₁P, rfl, he₁Inj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp hw₁P
  obtain ⟨_, _, hRanSub, hSubPull⟩ := (randomPoset_le_iff hκM hωκ).mp hLe
  refine ⟨e₁, he₁F, T₁, hT₁P, rfl, fun m hm b hb hmb => ?_⟩
  obtain ⟨i, hiW, pa, hpa, hpaEq, x, hxκ, hpaπ, hix, h1, h0⟩ := hSpec m hm b hb hmb
  obtain ⟨jW, hjx⟩ := mem_ran.mp (hRanSub (mem_ran.mpr ⟨i, hix⟩))
  have hjW : jW ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hjx)).1
  obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
  refine ⟨jW, hjW, pa, hpa, hpaEq, x, hxκ, hpaπ, hjx, fun hb1 t htT₁ hjt0 => ?_,
    fun hb0 t htT₁ hjt1 => ?_⟩
  · obtain ⟨t₂, ht₂T₂, _, ht₂Rel⟩ :=
      (ZFSet.mem_sep.mp (hSubPull htT₁)).2 (zfNat (iv + 1)) (zfNat_mem_omega (iv + 1))
    exact h1 hb1 t₂ ht₂T₂ (ht₂Rel jW (mem_dom.mpr ⟨zfNat 0, hjt0⟩) (zfNat iv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self iv)) x (mem_ran.mpr ⟨zfNat iv, hix⟩) hjx hix
      (zfNat 0) (zfNat_mem_iff.mpr (by omega)) hjt0)
  · obtain ⟨t₂, ht₂T₂, _, ht₂Rel⟩ :=
      (ZFSet.mem_sep.mp (hSubPull htT₁)).2 (zfNat (iv + 1)) (zfNat_mem_omega (iv + 1))
    exact h0 hb0 t₂ ht₂T₂ (ht₂Rel jW (mem_dom.mpr ⟨zfNat 1, hjt1⟩) (zfNat iv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self iv)) x (mem_ran.mpr ⟨zfNat iv, hix⟩) hjx hix
      (zfNat 1) (zfNat_mem_iff.mpr (by omega)) hjt1)

/-- For some `k` the condition `q` forces the random real of block `α` to be a branch of the tree
`c k`, where `Φ` names the sequence `c` of trees. -/
def rndNullAvoidB1 (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (π α Φ q : ZFSet.{u}) : Prop :=
  let poset := randomPoset M κ hκM hωκ
  ∃ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u}, ∀ w ∈ poset.P, poset.Le w q →
    rndForcesSeq M κ π α w s →
    ∃ A ∈ ran Φ, ∃ ks ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ks = ZFSet.pair k s ∧
      ZFSet.pair ks A ∈ Φ ∧ ∃ u ∈ A, poset.Compat w u

/-- For some `k` the condition `q` refutes that `c k` is closed under initial segments, or refutes
the bound `k * 2^n ≤ (k + 1) * |level_n(c k)|` for some `n`, where `Φ` names the sequence `c`. -/
def rndNullAvoidB2 (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (Φ q : ZFSet.{u}) : Prop :=
  let poset := randomPoset M κ hκM hωκ
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ∃ k ∈ ZFSet.omega.{u},
    (∃ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, t ⊆ s ∧
      (∃ A ∈ ran Φ, ∃ ks ∈ Dom, ks = ZFSet.pair k s ∧ ZFSet.pair ks A ∈ Φ ∧
        ∃ u ∈ A, poset.Le q u) ∧
      (∀ A ∈ ran Φ, ∀ kt ∈ Dom, kt = ZFSet.pair k t → ZFSet.pair kt A ∈ Φ →
        ∀ u ∈ A, ¬ poset.Compat q u)) ∨
    (∃ n ∈ ZFSet.omega.{u}, ∃ S ∈ PowB,
      (∀ s ∈ rndBinSeqs.{u}, dom s = n →
        (s ∈ S ∧ ∃ A ∈ ran Φ, ∃ ks ∈ Dom, ks = ZFSet.pair k s ∧ ZFSet.pair ks A ∈ Φ ∧
          ∃ u ∈ A, poset.Le q u) ∨
        (s ∉ S ∧ ∀ A ∈ ran Φ, ∀ ks ∈ Dom, ks = ZFSet.pair k s → ZFSet.pair ks A ∈ Φ →
          ∀ u ∈ A, ¬ poset.Compat q u)) ∧
      ¬ rndComplInj M ZFSet.omega.{u} (insert k k) n S)

/-- The set of conditions which satisfy `rndNullAvoidB1` or `rndNullAvoidB2` lies in `M`. -/
theorem rndNullAvoid_dense_mem {κ π α Φ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hπM : π ∈ M) (hαM : α ∈ M) (hΦM : Φ ∈ M) :
    ZFSet.sep (fun q => rndNullAvoidB1 M κ hκM hωκ π α Φ q ∨
      rndNullAvoidB2 M κ hκM hωκ Φ q) (randomPoset M κ hκM hωκ).P ∈ M := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : zfNat.{u} 0 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let κW := ZFSet.prod κ ZFSet.omega.{u}
  let ZSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod ZSet rndBinSeqs.{u})
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hκWM : κW ∈ M := TransitiveModel.prod_mem hκM hW
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hDomM hB)
  -- `rndNullAvoidB1` is `Definable1 M`.
  have hB1Def : Definable1 M (fun q => rndNullAvoidB1 M κ hκM hωκ π α Φ q) := by
    -- Env for `hRaw1`:
    -- `0=q, 1=ω, 2=B, 3=P, 4=le, 5=ESet, 6=TSet, 7=2, 8=κW, 9=α, 10=κ, 11=π, 12=1, 13=0, 14=Φ,
    -- 15=Dom`
    -- Inside `bex 1 (k), ball 3 (s), ball 5 (w)` (depth 3: `w=0, s=1, k=2, old i=i+3`):
    let fSeq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e_w ∈ ρ 8, ∃ T_w ∈ ρ 9, ρ 0 = ZFSet.pair e_w T_w ∧
          ∀ m ∈ dom (ρ 1), ∀ b ∈ ρ 10, ZFSet.pair m b ∈ ρ 1 →
            ∃ i ∈ ρ 4, ∃ pa ∈ ρ 11, pa = ZFSet.pair (ρ 12) m ∧
              ∃ x ∈ ρ 13, ZFSet.pair pa x ∈ ρ 14 ∧ ZFSet.pair i x ∈ e_w ∧
                (b = ρ 15 → ∀ t ∈ T_w, ZFSet.pair i (ρ 16) ∉ t) ∧
                (b = ρ 16 → ∀ t ∈ T_w, ZFSet.pair i (ρ 15) ∉ t)) :=
      PureDelta0.bex 8 (PureDelta0.bex 10 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball_dom 3 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 5).imp
          (PureDelta0.bex 8 (PureDelta0.bex 16 ((PureDelta0.isPair 18 3 0).and
            (PureDelta0.bex 19 ((PureDelta0.pair_mem 1 0 21).and ((PureDelta0.pair_mem 2 0 6).and
              (((PureDelta0.eq 3 22).imp (PureDelta0.ball 5 (PureDelta0.pair_mem 3 24 0).not)).and
               ((PureDelta0.eq 3 23).imp (PureDelta0.ball 5 (PureDelta0.pair_mem 3 23
                 0).not))))))))))))))
    let exCompat : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ A ∈ ran (ρ 17), ∃ ks ∈ ρ 18, ks = ZFSet.pair (ρ 2) (ρ 1) ∧ ZFSet.pair ks A ∈ ρ 17 ∧
          ∃ u ∈ A, ∃ r ∈ ρ 6, ZFSet.pair r (ρ 0) ∈ ρ 7 ∧ ZFSet.pair r u ∈ ρ 7) :=
      PureDelta0.bex_ran 17 (PureDelta0.bex 19 ((PureDelta0.isPair 4 3 0).and
        ((PureDelta0.pair_mem 0 1 19).and (PureDelta0.bex 1 (PureDelta0.bex 9
          ((PureDelta0.pair_mem 0 4 11).and (PureDelta0.pair_mem 0 1 11)))))))
    have hRaw1 := PureDelta0.bex 1 (PureDelta0.ball 3 (PureDelta0.ball 5
      ((PureDelta0.pair_mem 0 3 7).imp (fSeq.imp exCompat))))
    have hD1 := hRaw1.toDefinable1 (M := M)
      [ZFSet.omega.{u}, rndBinSeqs.{u}, poset.P, poset.le, ESet, TSet, zfNat.{u} 2, κW, α, κ, π,
        zfNat.{u} 1, zfNat.{u} 0, Φ, Dom]
      (by simp [hW, hB, poset.P_mem, poset.le_mem, hESetM, hTSetM, h2M, hκWM, hαM, hκM, hπM,
        h1M, h0M, hΦM, hDomM])
    exact hD1.of_iff fun _ _ => by
      simp only [rndNullAvoidB1, rndForcesSeq, poset, ESet, TSet, Dom, κW, ForcingPoset.Le,
        ForcingPoset.Compat, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]
  -- `rndNullAvoidB2` is `Definable1 M`.
  have hB2Def : Definable1 M (fun q => rndNullAvoidB2 M κ hκM hωκ Φ q) := by
    -- Env for `hRaw2`:
    -- `0=q, 1=ω, 2=B, 3=Φ, 4=Dom, 5=le, 6=P, 7=TSet, 8=FSet`
    let hasLe (iq ik is_ iΦ iDom ile : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ A ∈ ran (ρ iΦ), ∃ ks ∈ ρ iDom, ks = ZFSet.pair (ρ ik) (ρ is_) ∧ ZFSet.pair ks A ∈ ρ iΦ ∧
          ∃ u ∈ A, ZFSet.pair (ρ iq) u ∈ ρ ile) :=
      PureDelta0.bex_ran iΦ (PureDelta0.bex (iDom + 1) ((PureDelta0.isPair (ik + 2) (is_ + 2) 0).and
        ((PureDelta0.pair_mem 0 1 (iΦ + 2)).and
          (PureDelta0.bex 1 (PureDelta0.pair_mem (iq + 3) 0 (ile + 3))))))
    let allInc (iq ik is_ iΦ iDom iP ile : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ A ∈ ran (ρ iΦ), ∀ ks ∈ ρ iDom, ks = ZFSet.pair (ρ ik) (ρ is_) → ZFSet.pair ks A ∈ ρ iΦ →
          ∀ u ∈ A, ¬ ∃ r ∈ ρ iP, ZFSet.pair r (ρ iq) ∈ ρ ile ∧ ZFSet.pair r u ∈ ρ ile) :=
      PureDelta0.ball_ran iΦ (PureDelta0.ball (iDom + 1) ((PureDelta0.isPair (ik + 2) (is_ + 2)
        0).imp
        ((PureDelta0.pair_mem 0 1 (iΦ + 2)).imp (PureDelta0.ball 1 (PureDelta0.bex (iP + 3)
          ((PureDelta0.pair_mem 0 (iq + 4) (ile + 4)).and
            (PureDelta0.pair_mem 0 1 (ile + 4)))).not))))
    -- Under `bex 1 (k)` (depth 1: `k=0, q=1, ω=2, B=3, Φ=4, Dom=5, le=6, P=7, TSet=8, FSet=9`):
    let partA := PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.subset 0 1).and
      ((hasLe 3 2 1 6 7 8).and (allInc 3 2 0 6 7 9 8))))
    -- Part B under `bex 1 (k), bex 2 (n), bex 9 (S)` (depth 3: `S=0, n=1, k=2, q=3, ω=4, B=5,
    -- Φ=6, Dom=7, le=8, P=9, TSet=10, FSet=11`):
    -- For `¬ rndComplInj M ω (insert k k) n S`, bind `k1 ∈ ω` with `k1 = insert k k`
    -- (`PureDelta0.isSucc`).
    let shCompl : ℕ → ℕ := fun i => match i with
      | 0 => 12 | 1 => 8 | 2 => 6 | 3 => 0 | 4 => 2 | _ => 1
    let partB := PureDelta0.bex 2 (PureDelta0.bex 9 ((PureDelta0.ball 5
      ((rnd_pureDelta0_domEq 0 2).imp
        (((PureDelta0.mem 0 1).and (hasLe 4 3 0 7 8 9)).or
         ((PureDelta0.mem 0 1).not.and (allInc 4 3 0 7 8 10 9))))).and
      (PureDelta0.bex 4 ((PureDelta0.isSucc 3 0).and (rnd_pureDelta0_complInj.reindex
        shCompl).not))))
    have hRaw2 := PureDelta0.bex 1 (partA.or partB)
    have hD2 := hRaw2.toDefinable1 (M := M)
      [ZFSet.omega.{u}, rndBinSeqs.{u}, Φ, Dom, poset.le, poset.P, TSet, FSet]
      (by simp [hW, hB, hΦM, hDomM, poset.le_mem, poset.P_mem, hTSetM, hFSetM])
    refine hD2.of_iff fun ρ _ => ?_
    simp only [rndNullAvoidB2, rndComplInj, poset, Dom, TSet, FSet, ZSet, ForcingPoset.Le,
      ForcingPoset.Compat, Function.comp_apply, shCompl, envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun k => and_congr_right fun hkW => or_congr Iff.rfl
      (exists_congr fun n => and_congr_right fun _ => exists_congr fun S =>
        and_congr_right fun _ => and_congr_right fun _ => ?_)
    have hk1W : insert k k ∈ ZFSet.omega.{u} := by
      obtain ⟨kv, rfl⟩ := mem_omega_iff.mp hkW; exact zfNat_mem_omega (kv + 1)
    exact ⟨fun ⟨k1, _, hk1Eq, hNot⟩ => hk1Eq ▸ hNot, fun hNot => ⟨insert k k, hk1W, rfl, hNot⟩⟩
  exact TransitiveModel.sep_mem_of_definable ((hB1Def.or hB2Def).of_iff fun _ _ => Iff.rfl)
    poset.P_mem

end NullCodeAvoidance

end TopologyByExample.Forcing
