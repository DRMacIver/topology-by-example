/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Forcing.CantorSpace.NullCodes
public import TopologyByExample.Forcing.CantorSpace.Rothberger
public import TopologyByExample.Forcing.CantorSpace.Sierpinski
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Luzin
public import TopologyByExample.Forcing.Cohen.Reals
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Random points of Cantor space

A pairing of coordinates splits them into blocks, and each block gives a random point of Cantor
space. Different blocks give different points.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

/-- The `α`-th generic random real in `2^ω` added by `randomPoset M κ` along a pairing injection
`π : κ × ω ↪ κ` in `M`: bit `n` is `1` iff some condition `(e, T) ∈ G` forces bit `1` (forbids `0`)
at coordinate `π(α, n)`, and `0` otherwise. -/
def rndReal (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (π : ZFSet.{u}) (G : Set ZFSet.{u}) (α : ZFSet.{u}) : ZFSet.{u} :=
  letI : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let GSet := genericSet poset G
  let ESet := TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  let oneBits := ZFSet.sep (fun n =>
    ∃ p ∈ GSet, ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
      ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
        ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
          ∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s) ZFSet.omega.{u}
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
    (pr = ZFSet.pair n (zfNat.{u} 1) ∧ n ∈ oneBits) ∨
    (pr = ZFSet.pair n (zfNat.{u} 0) ∧ n ∉ oneBits))
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))

/-- Dense set in `randomPoset M κ` deciding the bit at coordinate `x ∈ κ`. -/
theorem rnd_decide_bit_dense {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ x : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hxκ : x ∈ κ) :
    let poset := randomPoset M κ hκM hωκ
    let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
    let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
    let D := ZFSet.sep (fun p => ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
      ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e ∧
        ((∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s) ∨
         (∀ s ∈ T, ZFSet.pair i (zfNat.{u} 1) ∉ s))) poset.P
    D ∈ M ∧ poset.IsDense D := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hxM : x ∈ M := TransitiveModel.trans hκM hxκ
  have h0M : zfNat.{u} 0 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  constructor
  · have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∃ i ∈ ρ 3, ZFSet.pair i (ρ 4) ∈ e ∧
            ((∀ s ∈ T, ZFSet.pair i (ρ 5) ∉ s) ∨ (∀ s ∈ T, ZFSet.pair i (ρ 6) ∉ s))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 7 2).and
          ((PureDelta0.ball 1 (PureDelta0.pair_mem 1 9 0).not).or
           (PureDelta0.ball 1 (PureDelta0.pair_mem 1 10 0).not))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ESet, TSet, ZFSet.omega.{u}, x, zfNat.{u} 0, zfNat.{u} 1]
      (by simp [hESetM, hTSetM, hW, hxM, h0M, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [ESet, TSet, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  · intro p₀ hp₀
    obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ :=
      (mem_randomPoset_P hκM hωκ).mp hp₀
    have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
    have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
    have hRan0Cnt : IsCountableIn M (ran e₀) :=
      isCountableIn_of_hasSurjectionIn (ran_mem he₀M) hW ⟨e₀, he₀M,
        ⟨fun pr hpr => let ⟨i, hi, _, _, hE⟩ := ZFSet.mem_prod.mp (he₀Inj.1.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hE ▸ hpr⟩⟩, he₀Inj.1.2⟩,
        fun y hy => let ⟨i, hiy⟩ := mem_ran.mp hy
          ⟨i, (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hiy)).1, hiy⟩⟩ isCountableIn_omega
    let U := insert x (ran e₀)
    have hUM : U ∈ M := TransitiveModel.insert_mem hxM (ran_mem he₀M)
    have hUκ : U ⊆ κ := fun y hy => by
      rcases ZFSet.mem_insert_iff.mp hy with rfl | h
      · exact hxκ
      · obtain ⟨i, hiy⟩ := mem_ran.mp h; exact (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hiy)).2
    obtain ⟨e, heF, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
      (fun y hy => ZFSet.mem_insert_of_mem _ (hCov₀ hy)) hUκ
      (isCountableIn_insert hxM (ran_mem he₀M) hRan0Cnt)
    have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heF).1
    have hRanSub : ran e₀ ⊆ ran e := hRanE ▸ fun _ h => ZFSet.mem_insert_of_mem _ h
    have hxRan : x ∈ ran e := by rw [hRanE]; exact ZFSet.mem_insert x (ran e₀)
    obtain ⟨iW, hix⟩ := mem_ran.mp hxRan
    have hiW : iW ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (heInj.1.1 hix)).1
    obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
    let S := rndPullbackTree e₀ e T₀
    have hSM : S ∈ M := rndPullbackTree_mem he₀M heM hT₀M
    have hSPr : rndIsPrunedTree S := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
    have hSPos : 0 < rndMeas S := by
      rw [rndMeas_rndPullbackTree he₀Inj heInj hRanSub hPr₀]; exact hPos₀
    -- Split `S` by bit `iv`: `S₀` forbids `1` at `iv`, `S₁` forbids `0` at `iv`.
    let S0 := ZFSet.sep (fun s => ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 1) ∉ s) S
    let S1 := ZFSet.sep (fun s => ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 0) ∉ s) S
    have hS0M : S0 ∈ M := by
      have hD1 := (PureDelta0.mem 1 0).not.toDefinable1 (M := M)
        [ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 1)]
        (by simp [TransitiveModel.pair_mem (TransitiveModel.trans hW (zfNat_mem_omega iv)) h1M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hSM
    have hS1M : S1 ∈ M := by
      have hD1 := (PureDelta0.mem 1 0).not.toDefinable1 (M := M)
        [ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 0)]
        (by simp [TransitiveModel.pair_mem (TransitiveModel.trans hW (zfNat_mem_omega iv)) h0M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hSM
    have hS0Tree : rndIsTree S0 := ⟨fun _ h => hSPr.1.1 (ZFSet.sep_subset h),
      fun s hs m hm hsub => ZFSet.mem_sep.mpr ⟨hSPr.1.2 s (ZFSet.sep_subset hs) m hm hsub,
        fun h => (ZFSet.mem_sep.mp hs).2 (mem_restrict.mp h).1⟩⟩
    have hS1Tree : rndIsTree S1 := ⟨fun _ h => hSPr.1.1 (ZFSet.sep_subset h),
      fun s hs m hm hsub => ZFSet.mem_sep.mpr ⟨hSPr.1.2 s (ZFSet.sep_subset hs) m hm hsub,
        fun h => (ZFSet.mem_sep.mp hs).2 (mem_restrict.mp h).1⟩⟩
    have hSum : rndMeas S ≤ rndMeas S0 + rndMeas S1 := by
      by_contra hLt; push Not at hLt
      let δ := (rndMeas S - (rndMeas S0 + rndMeas S1)) / 2
      have hδDef : 2 * δ = rndMeas S - (rndMeas S0 + rndMeas S1) := by dsimp only [δ]; ring
      have hδ : 0 < δ := by linarith
      obtain ⟨n₀, hn₀⟩ := exists_rndDensity_lt (T := S0) (by linarith : rndMeas S0 < rndMeas S0 + δ)
      obtain ⟨n₁, hn₁⟩ := exists_rndDensity_lt (T := S1) (by linarith : rndMeas S1 < rndMeas S1 + δ)
      let N := max n₀ n₁
      have hD0 : rndDensity S0 N < rndMeas S0 + δ :=
        lt_of_le_of_lt (rndDensity_antitone hS0Tree (le_max_left _ _)) hn₀
      have hD1 : rndDensity S1 N < rndMeas S1 + δ :=
        lt_of_le_of_lt (rndDensity_antitone hS1Tree (le_max_right _ _)) hn₁
      have hCov : rndLevelSet S N ⊆ rndLevelSet S0 N ∪ rndLevelSet S1 N := fun v hv => by
        rw [Finset.mem_union, mem_rndLevelSet, mem_rndLevelSet]
        by_cases h1 : ZFSet.pair (zfNat.{u} iv) (zfNat.{u} 1) ∈ rndOfFinBool.{u} v
        · right; refine ZFSet.mem_sep.mpr ⟨mem_rndLevelSet.mp hv, fun h0 => ?_⟩
          exact zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc (rndOfFinBool_isFunc v)).2 _ _ _ h0
            h1)
        · left; exact ZFSet.mem_sep.mpr ⟨mem_rndLevelSet.mp hv, h1⟩
      have hCard : (rndLevelSet S N).card ≤ (rndLevelSet S0 N).card + (rndLevelSet S1 N).card :=
        le_trans (Finset.card_le_card hCov) (Finset.card_union_le _ _)
      have hDens : rndDensity S N ≤ rndDensity S0 N + rndDensity S1 N := by
        unfold rndDensity; rw [← add_div]
        exact div_le_div_of_nonneg_right (by exact_mod_cast hCard) (by positivity)
      linarith [rndMeas_le_density S N, hδDef]
    rcases lt_or_ge 0 (rndMeas S1) with hPos1 | hLe0
    · let Q := rndPrune S1
      have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hS1Tree hPos1
      have hQPos : 0 < rndMeas Q := (rndMeas_rndPrune hS1Tree).symm ▸ hPos1
      have hQPow : Q ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨rndPrune_mem hS1M, hQPr.1.1⟩
      have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
        ⟨e, heF, Q, hQPow, rfl, heInj, fun y hy => hRanSub (hCov₀ hy), hQPr, hQPos⟩
      exact ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, e, heF, Q, hQPow, rfl, zfNat iv,
        zfNat_mem_omega iv, hix, Or.inl fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩,
        (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRanSub, fun s hs =>
          ZFSet.sep_subset (ZFSet.sep_subset hs)⟩⟩
    · have hPos0 : 0 < rndMeas S0 := by linarith
      let Q := rndPrune S0
      have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hS0Tree hPos0
      have hQPos : 0 < rndMeas Q := (rndMeas_rndPrune hS0Tree).symm ▸ hPos0
      have hQPow : Q ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨rndPrune_mem hS0M, hQPr.1.1⟩
      have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
        ⟨e, heF, Q, hQPow, rfl, heInj, fun y hy => hRanSub (hCov₀ hy), hQPr, hQPos⟩
      exact ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, e, heF, Q, hQPow, rfl, zfNat iv,
        zfNat_mem_omega iv, hix, Or.inr fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩,
        (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRanSub, fun s hs =>
          ZFSet.sep_subset (ZFSet.sep_subset hs)⟩⟩

/-- Every `rndReal M hκM hωκ π G α` lies in `cantorRealsIn MG` and agrees with conditions in `G`
that force bits along `J_α = { π(α, n) | n ∈ ω }`. -/
theorem rndReal_mem_cantorRealsIn (M : CTM.{u}) {κ π α : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let poset := randomPoset M.carrier κ hκM hωκ
    let MG := (M.extend poset hG).carrier
    letI : TransitiveModel MG := (M.extend poset hG).model
    rndReal M hκM hωκ π G α ∈ cantorRealsIn MG ∧
    (∀ e T i n x, ZFSet.pair e T ∈ G → i ∈ ZFSet.omega.{u} → n ∈ ZFSet.omega.{u} →
      ZFSet.pair (ZFSet.pair α n) x ∈ π → ZFSet.pair i x ∈ e →
      (∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s) →
      ZFSet.pair n (zfNat.{u} 1) ∈ rndReal M hκM hωκ π G α) ∧
    (∀ e T i n x, ZFSet.pair e T ∈ G → i ∈ ZFSet.omega.{u} → n ∈ ZFSet.omega.{u} →
      ZFSet.pair (ZFSet.pair α n) x ∈ π → ZFSet.pair i x ∈ e →
      (∀ s ∈ T, ZFSet.pair i (zfNat.{u} 1) ∉ s) →
      ZFSet.pair n (zfNat.{u} 0) ∈ rndReal M hκM hωκ π G α) := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hESetM : TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ ∈ M.carrier :=
    TransitiveModel.funsIn_mem (M := M.carrier) hWM hκM
  have hTSetM : TransitiveModel.powersetIn M.carrier rndBinSeqs.{u} ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (M := M.carrier) hBM
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem (M := M.carrier) hκM hWM
  have h0M : zfNat.{u} 0 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 2)
  have hαM : α ∈ M.carrier := TransitiveModel.trans (M := M.carrier) hκM hακ
  let GSet := genericSet poset G
  have : TransitiveModel MG := (M.extend poset hG).model
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  let oneBits := ZFSet.sep (fun n =>
    ∃ p ∈ GSet, ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
            ∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s) ZFSet.omega.{u}
  have hOneMG : oneBits ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ e ∈ ρ 2, ∃ T ∈ ρ 3, p = ZFSet.pair e T ∧
          ∃ i ∈ ρ 4, ∃ pa ∈ ρ 5, pa = ZFSet.pair (ρ 6) (ρ 0) ∧
            ∃ x ∈ ρ 7, ZFSet.pair pa x ∈ ρ 8 ∧ ZFSet.pair i x ∈ e ∧
              ∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 11 5 0).and
          (PureDelta0.bex 12 ((PureDelta0.pair_mem 1 0 14).and ((PureDelta0.pair_mem 2 0 4).and
            (PureDelta0.ball 3 (PureDelta0.pair_mem 3 16 0).not))))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [GSet, TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
        ZFSet.prod κ ZFSet.omega.{u}, α, κ, π, zfNat.{u} 0]
      (by simp [hGSetMG, hSubMG hESetM, hSubMG hTSetM, hWMG, hSubMG hκWM, hSubMG hαM,
        hSubMG hκM, hSubMG hπM, hSubMG h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hWMG
  have hRealMG : rndReal M hκM hωκ π G α ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ n ∈ ρ 1,
        (ρ 0 = ZFSet.pair n (ρ 2) ∧ n ∈ ρ 3) ∨ (ρ 0 = ZFSet.pair n (ρ 4) ∧ n ∉ ρ 3)) :=
      PureDelta0.bex 1 (((PureDelta0.isPair 0 3 1).and (PureDelta0.mem 0 4)).or
        ((PureDelta0.isPair 0 5 1).and (PureDelta0.mem 0 4).not))
    have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega.{u}, zfNat.{u} 1, oneBits, zfNat.{u} 0]
      (by simp [hWMG, hSubMG h1M, hOneMG, hSubMG h0M])
    unfold rndReal
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [oneBits, GSet, poset, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hWMG (hSubMG h2M))
  have hRealFunc : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) (rndReal M hκM hωκ π G α) := by
    unfold rndReal; refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    by_cases h1 : n ∈ oneBits
    · refine ⟨zfNat 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hnW, zfNat_mem_iff.mpr (by omega)⟩, n, hnW, Or.inl ⟨rfl, h1⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, _, ⟨hp, _⟩ | ⟨hp, hNot⟩⟩ := ZFSet.mem_sep.mp hb
      · exact (ZFSet.pair_inj.mp hp).2
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNot h1).elim
    · refine ⟨zfNat 0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hnW, zfNat_mem_iff.mpr (by omega)⟩, n, hnW, Or.inr ⟨rfl, h1⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, _, ⟨hp, hYes⟩ | ⟨hp, _⟩⟩ := ZFSet.mem_sep.mp hb
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h1 hYes).elim
      · exact (ZFSet.pair_inj.mp hp).2
  refine ⟨mem_cantorRealsIn.mpr ⟨hRealMG, hRealFunc⟩,
    fun e T i n x hpG hiW hnW hπα hix hForb0 => ?_,
    fun e T i n x hpG hiW hnW hπα hix hForb1 => ?_⟩
  · have : TransitiveModel M.carrier := M.model
    obtain ⟨_, heF, _, hTPow, hEq, _, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hG.subset hpG)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hxκ : x ∈ κ := (ZFSet.pair_mem_prod.mp (hπInj.1.1 hπα)).2
    have hn1 : n ∈ oneBits := ZFSet.mem_sep.mpr ⟨hnW, ZFSet.pair e T,
      (mem_genericSet hG.subset).mpr hpG, e, heF, T, hTPow, rfl, i, hiW, ZFSet.pair α n,
      ZFSet.pair_mem_prod.mpr ⟨hακ, hnW⟩, rfl, x, hxκ, hπα, hix, hForb0⟩
    unfold rndReal
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_iff.mpr (by omega)⟩,
      n, hnW, Or.inl ⟨rfl, hn1⟩⟩
  · have hn0 : n ∉ oneBits := fun hn1 => by
      obtain ⟨_, q, hqGSet, eq, _, Tq, _, rfl, iq, hiqW, pa', _, hpa'Eq, x', _, hpa'π, hiqx,
          hForb0⟩ := ZFSet.mem_sep.mp hn1
      have hx'Eq : x' = x := (isFunction_of_isFunc hπInj.1).2 _ _ _ (hpa'Eq ▸ hpa'π) hπα
      exact rnd_forces_bit_consistent (M := M.carrier) hκM hωκ
        (hG.toIsFilter.compat ((mem_genericSet hG.subset).mp hqGSet) hpG)
        hiqW hiW (hx'Eq ▸ hiqx) hix hForb0 hForb1
    unfold rndReal
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_iff.mpr (by omega)⟩,
      n, hnW, Or.inr ⟨rfl, hn0⟩⟩

/-- Distinct coordinates `α ≠ β ∈ κ` yield distinct random Cantor reals
`rndReal ... α ≠ rndReal ... β`. -/
theorem rndReal_injective (M : CTM.{u}) {κ π α β : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) (hβκ : β ∈ κ) (hNe : α ≠ β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    rndReal M hκM hωκ π G α ≠ rndReal M hκM hωκ π G β := by
  intro hEq
  let poset := randomPoset M.carrier κ hκM hωκ
  have : TransitiveModel M.carrier := M.model
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hFunsM := TransitiveModel.funsIn_mem (M := M.carrier) hWM hκM
  have hPowBM := TransitiveModel.powersetIn_mem (M := M.carrier) hBM
  have hκWM := TransitiveModel.prod_mem (M := M.carrier) hκM hWM
  have h0M := TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 0)
  have h1M := TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  have hαM := TransitiveModel.trans (M := M.carrier) hκM hακ
  have hβM := TransitiveModel.trans (M := M.carrier) hκM hβκ
  let D := ZFSet.sep (fun p =>
    ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
          ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ pb ∈ ZFSet.prod κ ZFSet.omega.{u}, pb = ZFSet.pair β n ∧
          ∃ xa ∈ κ, ZFSet.pair pa xa ∈ π ∧ ZFSet.pair i xa ∈ e ∧
          ∃ xb ∈ κ, ZFSet.pair pb xb ∈ π ∧ ZFSet.pair j xb ∈ e ∧
          ((∀ s ∈ T, ZFSet.pair i (zfNat.{u} 0) ∉ s ∧ ZFSet.pair j (zfNat.{u} 1) ∉ s) ∨
           (∀ s ∈ T, ZFSet.pair i (zfNat.{u} 1) ∉ s ∧ ZFSet.pair j (zfNat.{u} 0) ∉ s)))
    poset.P
  have hDM : D ∈ M.carrier := by
    let pDisj :=
      (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 19 0).not.and
        (PureDelta0.pair_mem 5 20 0).not)).or
      (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 20 0).not.and
        (PureDelta0.pair_mem 5 19 0).not))
    let pXb := PureDelta0.bex 15 ((PureDelta0.pair_mem 2 0 17).and
      ((PureDelta0.pair_mem 4 0 8).and pDisj))
    let pXa := PureDelta0.bex 14 ((PureDelta0.pair_mem 2 0 16).and
      ((PureDelta0.pair_mem 4 0 7).and pXb))
    let pPb := PureDelta0.bex 10 ((PureDelta0.isPair 13 4 0).and pXa)
    let pPa := PureDelta0.bex 9 ((PureDelta0.isPair 11 3 0).and pPb)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∃ n ∈ ρ 3, ∃ i ∈ ρ 3, ∃ j ∈ ρ 3,
            ∃ pa ∈ ρ 4, pa = ZFSet.pair (ρ 5) n ∧
            ∃ pb ∈ ρ 4, pb = ZFSet.pair (ρ 6) n ∧
            ∃ xa ∈ ρ 7, ZFSet.pair pa xa ∈ ρ 8 ∧ ZFSet.pair i xa ∈ e ∧
            ∃ xb ∈ ρ 7, ZFSet.pair pb xb ∈ ρ 8 ∧ ZFSet.pair j xb ∈ e ∧
            ((∀ s ∈ T, ZFSet.pair i (ρ 9) ∉ s ∧ ZFSet.pair j (ρ 10) ∉ s) ∨
             (∀ s ∈ T, ZFSet.pair i (ρ 10) ∉ s ∧ ZFSet.pair j (ρ 9) ∉ s))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 7 pPa)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
        ZFSet.prod κ ZFSet.omega.{u}, α, β, κ, π, zfNat.{u} 0, zfNat.{u} 1]
      (by simp [hFunsM, hPowBM, hWM, hκWM, hαM, hβM, hκM, hπM, h0M, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  have hDDense : poset.IsDense D := fun p₀ hp₀ => by
    obtain ⟨e, heF, Q, hQPow, hQP, hQLe, n, hnW, i, hiW, j, hjW, hix, hjx, hDisj⟩ :=
      rnd_diff_dense hκM hωκ hπM hπInj hακ hβκ hNe hp₀
    have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, hnW⟩
    have hpb := ZFSet.pair_mem_prod.mpr ⟨hβκ, hnW⟩
    exact ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, e, heF, Q, hQPow, rfl, n, hnW, i, hiW, j, hjW,
      _, hpa, rfl, _, hpb, rfl, _, apply_mem_codomain hπInj.1 hpa,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa), hix,
      _, apply_mem_codomain hπInj.1 hpb,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpb), hjx,
      hDisj⟩, hQLe⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨_, e, _, T, _, rfl, n, hnW, i, hiW, j, hjW, pa, _, rfl, pb, _, rfl,
    xa, _, hpaπ, hix, xb, _, hpbπ, hjx, hCase⟩ := ZFSet.mem_sep.mp hpD
  have hαInfo := rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hακ hG
  have hβInfo := rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hβκ hG
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hαFn := isFunction_of_isFunc (mem_cantorRealsIn.mp hαInfo.1).2
  rcases hCase with h10 | h01
  · have h1 := hαInfo.2.1 e T i n xa hpG hiW hnW hpaπ hix fun s hs => (h10 s hs).1
    have h0 := hEq ▸ hβInfo.2.2 e T j n xb hpG hjW hnW hpbπ hjx fun s hs => (h10 s hs).2
    exact zfNat_zero_ne_zfNat_one (hαFn.2 n _ _ h0 h1)
  · have h0 := hαInfo.2.2 e T i n xa hpG hiW hnW hpaπ hix fun s hs => (h01 s hs).1
    have h1 := hEq ▸ hβInfo.2.1 e T j n xb hpG hjW hnW hpbπ hjx fun s hs => (h01 s hs).2
    exact zfNat_zero_ne_zfNat_one (hαFn.2 n _ _ h0 h1)

/-- General coordinate-support cardinality bound for a nice antichain map
`Φ : Dom → antichainsIn M (randomPoset M κ)`: if `Dom ↪ λ` for an infinite ordinal `λ ∈ M`, then
the coordinate support `I = ⋃_{u ∈ Dom} ⋃_{(e, T) ∈ apply Φ u} ran e ⊆ κ` lies in `M` and injects
into `λ`. -/
theorem randomPoset_support_card_le {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ Dom lam Φ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hDomM : Dom ∈ M) (hLamM : lam ∈ M) (hLamOrd : lam.IsOrdinal) (hWSub : ZFSet.omega.{u} ⊆ lam)
    (hDomInj : HasInjectionIn M Dom lam)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M Dom (antichainsIn M (randomPoset M κ hκM hωκ))) :
    let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
    let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
    let I := ZFSet.sep (fun x => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
      ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧ ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) κ
    I ∈ M ∧ HasInjectionIn M I lam := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let U := ZFSet.sUnion (ran Φ)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hΦM)
  have hRanInj : HasInjectionIn M (ran Φ) lam :=
    hasInjectionIn_trans (ran_mem hΦM) hDomM hLamM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hΦM) hDomM ⟨Φ, hΦM,
        ⟨fun pr hpr => let ⟨u, hu, _, _, hE⟩ := ZFSet.mem_prod.mp (hΦFunc.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hE ▸ hpr⟩⟩, hΦFunc.2⟩,
        fun A hA => let ⟨u, huA⟩ := mem_ran.mp hA
          ⟨u, (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1, huA⟩⟩) hDomInj
  have hUInj : HasInjectionIn M U lam := by
    refine hasInjectionIn_sUnion_countable_of_inj (ran_mem hΦM) hLamM hLamOrd hWSub hRanInj
      fun A hA => ?_
    obtain ⟨u, huA⟩ := mem_ran.mp hA
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2
    exact randomPoset_hasCCC hκM hωκ A hAM hAnti
  let I := ZFSet.sep (fun x => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
    ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧ ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) κ
  have hIEq : I = ZFSet.sep (fun x => ∃ p ∈ U,
      ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
        ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) κ := by
    ext x; rw [ZFSet.mem_sep, ZFSet.mem_sep]; refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨u, hu, p, hp, e, he, T, hT, hpEq, i, hi, hix⟩
      have huPair := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ hu)
      exact ⟨p, ZFSet.mem_sUnion.mpr ⟨apply Φ u, mem_ran.mpr ⟨u, huPair⟩, hp⟩,
        e, he, T, hT, hpEq, i, hi, hix⟩
    · rintro ⟨p, hpU, e, he, T, hT, hpEq, i, hi, hix⟩
      obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨u, huA⟩ := mem_ran.mp hAF
      have huDom := (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1
      have hAEq := apply_eq_of_mem (isFunction_of_isFunc hΦFunc) huA
      exact ⟨u, huDom, p, hAEq.symm ▸ hpA, e, he, T, hT, hpEq, i, hi, hix⟩
  have hIM : I ∈ M := by
    rw [hIEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ e ∈ ρ 2, ∃ T ∈ ρ 3, p = ZFSet.pair e T ∧
          ∃ i ∈ ρ 4, ZFSet.pair i (ρ 0) ∈ e) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 7 (PureDelta0.pair_mem 0 4 2)))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, ESet, TSet, ZFSet.omega.{u}]
      (by simp [hUM, hESetM, hTSetM, hW])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  refine ⟨hIM, ?_⟩
  -- Build surjection `(U × ω) ↠ I` via `((e, T), i) ↦ apply e i`, so `I ↪ U × ω ↪ λ × ω ↪ λ`.
  let proj := ZFSet.sep (fun pr => ∃ p ∈ U, ∃ i ∈ ZFSet.omega.{u}, ∃ x ∈ I,
      pr = ZFSet.pair (ZFSet.pair p i) x ∧
      ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧ ZFSet.pair i x ∈ e)
    (ZFSet.prod (ZFSet.prod U ZFSet.omega.{u}) I)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pi ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair pi x ∧
          ∃ p ∈ ρ 3, ∃ i ∈ ρ 4, pi = ZFSet.pair p i ∧
            ∃ e ∈ ρ 5, ∃ T ∈ ρ 6, p = ZFSet.pair e T ∧ ZFSet.pair i x ∈ e) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.isPair 1 0 3).and
            (PureDelta0.pair_mem 2 4 1)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.prod U ZFSet.omega.{u}, I, U, ZFSet.omega.{u},
        ESet, TSet] (by simp [TransitiveModel.prod_mem hUM hW, hIM, hUM, hW, hESetM, hTSetM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hUM hW) hIM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨pi, _, x, hxI, h0, p, hpU, i, hiW, rfl, e, he, T, hT, hpEq, hix⟩
      exact ⟨p, hpU, i, hiW, x, hxI, h0, e, he, T, hT, hpEq, hix⟩
    · rintro ⟨p, hpU, i, hiW, x, hxI, h0, e, he, T, hT, hpEq, hix⟩
      exact ⟨ZFSet.pair p i, ZFSet.pair_mem_prod.mpr ⟨hpU, hiW⟩, x, hxI, h0,
        p, hpU, i, hiW, rfl, e, he, T, hT, hpEq, hix⟩
  have hProjPart : ZFSet.IsFunc (dom proj) I proj ∧
      ∀ x ∈ I, ∃ z ∈ dom proj, ZFSet.pair z x ∈ proj := by
    refine ⟨⟨fun pr hpr => by
      obtain ⟨hProd, p, _, i, _, x, hxI, hEq, _⟩ := ZFSet.mem_sep.mp hpr
      exact hEq ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨x, hEq ▸ hpr⟩, hxI⟩,
      fun z hz => by
        obtain ⟨x, hzx⟩ := mem_dom.mp hz
        refine ⟨x, hzx, fun x' hzx' => ?_⟩
        obtain ⟨_, p, _, i, _, _, _, hEq1, e, heE, _, _, hpEq1, hix1⟩ := ZFSet.mem_sep.mp hzx
        obtain ⟨_, p', _, i', _, _, _, hEq2, e', _, _, _, hpEq2, hix2⟩ := ZFSet.mem_sep.mp hzx'
        obtain ⟨hz1, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨hz2, rfl⟩ := ZFSet.pair_inj.mp hEq2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hz1.symm.trans hz2)
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hpEq1.symm.trans hpEq2)
        exact (isFunction_of_isFunc
          ((TransitiveModel.mem_funsIn hW hκM).mp heE).2).2 i x' x hix2 hix1⟩,
      fun x hxI => by
        obtain ⟨_, p, hpU, e, heE, T, hT, hpEq, i, hiW, hix⟩ := ZFSet.mem_sep.mp (hIEq ▸ hxI)
        have hMem : ZFSet.pair (ZFSet.pair p i) x ∈ proj := ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpU, hiW⟩, hxI⟩,
            p, hpU, i, hiW, x, hxI, rfl, e, heE, T, hT, hpEq, hix⟩
        exact ⟨ZFSet.pair p i, mem_dom.mpr ⟨x, hMem⟩, hMem⟩⟩
  have hDomSub : dom proj ⊆ ZFSet.prod U ZFSet.omega.{u} := fun z hz => by
    obtain ⟨x, hzx⟩ := mem_dom.mp hz
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hzx)).1
  have hIInjUW : HasInjectionIn M I (ZFSet.prod U ZFSet.omega.{u}) :=
    hasInjectionIn_trans hIM (dom_mem hProjM) (TransitiveModel.prod_mem hUM hW)
      (hasInjectionIn_of_hasSurjectionIn hIM (dom_mem hProjM) ⟨proj, hProjM, hProjPart⟩)
      (hasInjectionIn_of_subset (dom_mem hProjM) hDomSub)
  exact hasInjectionIn_trans hIM (TransitiveModel.prod_mem hUM hW) hLamM hIInjUW
    (hasInjectionIn_trans (TransitiveModel.prod_mem hUM hW) (TransitiveModel.prod_mem hLamM hW)
      hLamM (hasInjectionIn_prod_map hUM hW hLamM hW hUInj (hasInjectionIn_refl hW))
      (hasInjectionIn_infinite_ord_prod_omega hLamM hLamOrd hWSub))

end

end TopologyByExample.Forcing
