/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.CantorReals
public import TopologyByExample.Forcing.Random.Cylinders
public import TopologyByExample.Forcing.Random.FiniteExhaustion
public import TopologyByExample.Forcing.Random.MeasureAlgebra
public import TopologyByExample.Forcing.Random.Predense
public import TopologyByExample.Forcing.Random.Sierpinski
public import TopologyByExample.Forcing.Random.SouslinTrees
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp

/-!
# Random reals and meagre sets

After adding `ℵ₂` random reals every set of size `ℵ₁` is meagre, so there is no Luzin set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomNonMeagre

/-- Predicate inside `M` expressing that a condition `p = (e_I, R) ∈ P` decides all bits of `Φx`
on `dom s` to match some finite binary sequence `y` with `s ∈ xorRothTree π₀ y k`. -/
private def rndXorGoodP (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (e_I π₀ Φx k s p : ZFSet.{u}) : Prop :=
  let poset := randomPoset M κ hκM hωκ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  p ∈ poset.P ∧ (∃ R ∈ TSet, p = ZFSet.pair e_I R) ∧
  ∃ y ∈ rndBinSeqs.{u}, (∀ a ∈ dom y, a ∈ dom s) ∧ (∀ a ∈ dom s, a ∈ dom y) ∧
    (∀ a ∈ dom s,
      (ZFSet.pair a (zfNat.{u} 1) ∈ y ∧
        ∃ A ∈ ran Φx, ZFSet.pair a A ∈ Φx ∧ ∃ u ∈ A, poset.Le p u) ∨
      (ZFSet.pair a ∅ ∈ y ∧
        ∀ A ∈ ran Φx, ZFSet.pair a A ∈ Φx → ∀ u ∈ A, ¬ poset.Compat p u)) ∧
    s ∈ xorRothTree π₀ y k

/-- Build inside `M` a function `Ψ : (ω × 2^{<ω}) → antichainsIn M poset` choosing a maximal
antichain inside `{ p ∈ P | rndXorGoodP ... k s p }` for each `(k, s)`. -/
private theorem rnd_xorRoth_build_psi {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ e_I π₀ Φx : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IM : e_I ∈ M) (hπ₀M : π₀ ∈ M) (hΦxM : Φx ∈ M) :
    let poset := randomPoset M κ hκM hωκ
    ∃ Ψ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M poset),
      ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u},
        let A := apply Ψ (ZFSet.pair k s)
        A ∈ antichainsIn M poset ∧
        (∀ p ∈ A, rndXorGoodP M κ hκM hωκ e_I π₀ Φx k s p) ∧
        ∀ p ∈ poset.P, rndXorGoodP M κ hκM hωκ e_I π₀ Φx k s p →
          ∃ q ∈ A, poset.Compat p q := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let Ant := antichainsIn M poset
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hAntM : Ant ∈ M := antichainsIn_mem poset
  let GoodP := rndXorGoodP M κ hκM hωκ e_I π₀ Φx
  let shXor : ℕ → ℕ := fun i => match i with
    | 0 => 3 | 1 => 12 | 2 => 2 | 3 => 13 | 4 => 8 | 5 => 11 | _ => 0
  let pGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ∈ ρ 3 ∧ (∃ R ∈ ρ 4, ρ 0 = ZFSet.pair (ρ 5) R) ∧
      ∃ y ∈ ρ 6, (∀ a ∈ dom y, a ∈ dom (ρ 2)) ∧ (∀ a ∈ dom (ρ 2), a ∈ dom y) ∧
        (∀ a ∈ dom (ρ 2),
          (ZFSet.pair a (ρ 7) ∈ y ∧
            ∃ A ∈ ran (ρ 8), ZFSet.pair a A ∈ ρ 8 ∧ ∃ u ∈ A, ZFSet.pair (ρ 0) u ∈ ρ 9) ∨
          (ZFSet.pair a (ρ 10) ∈ y ∧
            ∀ A ∈ ran (ρ 8), ZFSet.pair a A ∈ ρ 8 → ∀ u ∈ A,
              ¬ ∃ r ∈ ρ 3, ZFSet.pair r (ρ 0) ∈ ρ 9 ∧ ZFSet.pair r u ∈ ρ 9)) ∧
        (∀ m ∈ ρ 11, ρ 1 ⊆ m →
          ∀ m2 ∈ ρ 11, (∃ z ∈ m2, z = insert m m ∧ m2 = insert z z) →
            (∀ j ∈ m2, ∃ a ∈ dom (ρ 2), ZFSet.pair (ZFSet.pair m j) a ∈ ρ 12) →
            ∃ j ∈ m2, ∃ a ∈ dom (ρ 2), ZFSet.pair (ZFSet.pair m j) a ∈ ρ 12 ∧
              ((ZFSet.pair a (ρ 7) ∈ ρ 2 ∧ ZFSet.pair a (ρ 10) ∈ y) ∨
               (ZFSet.pair a (ρ 10) ∈ ρ 2 ∧ ZFSet.pair a (ρ 7) ∈ y)))) :=
    (PureDelta0.mem 0 3).and ((PureDelta0.bex 4 (PureDelta0.isPair 6 0 1)).and
      (PureDelta0.bex 6 ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 4)).and
        ((PureDelta0.ball_dom 3 (PureDelta0.mem_dom 0 1)).and
          ((PureDelta0.ball_dom 3 ((((PureDelta0.pair_mem 0 9 1).and
              (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
                (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 13)))))).or
            (((PureDelta0.pair_mem 0 12 1).and
              (PureDelta0.ball_ran 10 ((PureDelta0.pair_mem 1 0 11).imp
                (PureDelta0.ball 0 (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 5 14).and
                  (PureDelta0.pair_mem 0 1 14))).not))))))).and
           (pureDelta0_xorRothCore.reindex shXor))))))
  obtain ⟨γ, hγM, hγOrd, eA, heAM, heAFunc, heASurj⟩ := TransitiveModel.choice hAntM
  let IsMaxGood (k s A : ZFSet.{u}) : Prop :=
    A ∈ Ant ∧ (∀ p ∈ A, GoodP k s p) ∧ ∀ p ∈ poset.P, GoodP k s p → ∃ q ∈ A, poset.Compat p q
  have hExMaxGood : ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u}, ∃ A ∈ Ant, IsMaxGood k s A := by
    intro k hk s hs
    let Sks := ZFSet.sep (fun p => GoodP k s p) poset.P
    have hSksM : Sks ∈ M := by
      have hD1 := pGoodRaw.toDefinable1 (M := M)
        [k, s, poset.P, TSet, e_I, rndBinSeqs.{u}, zfNat.{u} 1, Φx, poset.le, ∅,
          ZFSet.omega.{u}, π₀]
        (by simp [TransitiveModel.trans hW hk, TransitiveModel.trans hB hs, poset.P_mem, hTSetM,
          he_IM, hB, h1M, hΦxM, poset.le_mem, h0M, hW, hπ₀M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [GoodP, rndXorGoodP, poset, TSet, ForcingPoset.Le, ForcingPoset.Compat,
          xorRothTree, ZFSet.mem_sep, hs, true_and, ← xorRothCore_iff,
          envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        poset.P_mem
    obtain ⟨A, hAAnt, hASub, hAMax⟩ := exists_max_antichain_in_subset poset hSksM ZFSet.sep_subset
    exact ⟨A, hAAnt, hAAnt, fun p hp => (ZFSet.mem_sep.mp (hASub hp)).2,
      fun p hpP hpG => hAMax p (ZFSet.mem_sep.mpr ⟨hpP, hpG⟩)⟩
  let Ψ := ZFSet.sep (fun pr => ∃ ks ∈ Dom, ∃ A ∈ Ant, pr = ZFSet.pair ks A ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ rndBinSeqs.{u}, ks = ZFSet.pair k s ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ A ∈ eA ∧ IsMaxGood k s A ∧
          ∀ ξ' ∈ ξ, ∀ A' ∈ Ant, ZFSet.pair ξ' A' ∈ eA → ¬ IsMaxGood k s A')
    (ZFSet.prod Dom Ant)
  have hΨM : Ψ ∈ M := by
    let shP1 : ℕ → ℕ := fun i => match i with | 0 => 0 | n + 1 => n + 2
    let pIsMaxGood := (PureDelta0.mem 0 13).and ((PureDelta0.ball 0 (pGoodRaw.reindex shP1)).and
      (PureDelta0.ball 3 ((pGoodRaw.reindex shP1).imp (PureDelta0.bex 1 (PureDelta0.bex 5
        ((PureDelta0.pair_mem 0 2 12).and (PureDelta0.pair_mem 0 1 12)))))))
    let shM1 : ℕ → ℕ := fun i => match i with
      | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 12 | 4 => 13 | 5 => 14 | 6 => 9 | 7 => 15
      | 8 => 16 | 9 => 17 | 10 => 18 | 11 => 8 | 12 => 19 | _ => 7
    let shM2 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 4 | 2 => 3 | 3 => 14 | 4 => 15 | 5 => 16 | 6 => 11 | 7 => 17
      | 8 => 18 | 9 => 19 | 10 => 20 | 11 => 10 | 12 => 21 | _ => 9
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 3 11).and
          ((pIsMaxGood.reindex shM1).and
            (PureDelta0.ball 0 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 13).imp
              (pIsMaxGood.reindex shM2).not)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [Dom, Ant, ZFSet.omega.{u}, rndBinSeqs.{u}, γ, eA, poset.P, TSet, e_I, zfNat.{u} 1,
        Φx, poset.le, ∅, π₀]
      (by simp [hDomM, hAntM, hW, hB, hγM, heAM, poset.P_mem, hTSetM, he_IM, h1M, hΦxM,
        poset.le_mem, h0M, hπ₀M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [IsMaxGood, GoodP, rndXorGoodP, poset, TSet, ForcingPoset.Le, ForcingPoset.Compat,
        xorRothTree, ZFSet.mem_sep, ← xorRothCore_iff, Function.comp_apply, shP1, shM1, shM2,
        envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ks => and_congr_right fun _ => exists_congr fun A =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun k =>
        and_congr_right fun _ => exists_congr fun s => and_congr_right fun hsB =>
        and_congr_right fun _ => exists_congr fun ξ => and_congr_right fun _ =>
        and_congr_right fun _ => ?_
      simp only [hsB, true_and]) (TransitiveModel.prod_mem hDomM hAntM)
  have hΨFunc : ZFSet.IsFunc Dom Ant Ψ := by
    refine ⟨ZFSet.sep_subset, fun ks hks => ?_⟩
    obtain ⟨k, hk, s, hs, rfl⟩ := ZFSet.mem_prod.mp hks
    let SRk : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, ZFSet.rank ξ = rk ∧ ∃ A ∈ Ant, ZFSet.pair ξ A ∈ eA ∧ IsMaxGood k s A }
    have hNE : SRk.Nonempty := by
      obtain ⟨A, hAAnt, hMG⟩ := hExMaxGood k hk s hs
      obtain ⟨ξ, hξγ, hξA⟩ := heASurj A hAAnt
      exact ⟨ZFSet.rank ξ, ξ, hξγ, rfl, A, hAAnt, hξA, hMG⟩
    obtain ⟨ξ, hξγ, hξrk, A, hAAnt, hξA, hMG⟩ := WellFounded.min_mem Ordinal.lt_wf SRk hNE
    have hMin : ∀ ξ' ∈ ξ, ∀ A' ∈ Ant, ZFSet.pair ξ' A' ∈ eA → ¬ IsMaxGood k s A' :=
      fun ξ' hξ' A' hA' hξ'A' hMG' =>
        WellFounded.not_lt_min Ordinal.lt_wf SRk
          ⟨ξ', hγOrd.isTransitive ξ hξγ hξ', rfl, A', hA', hξ'A', hMG'⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hks, hAAnt⟩, _, hks, A, hAAnt, rfl,
      k, hk, s, hs, rfl, ξ, hξγ, hξA, hMG, hMin⟩, fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, hA'Ant, hp, _, _, _, _, hp2, ξ', hξ'γ, hξ'A', hMG', hMin'⟩ :=
      ZFSet.mem_sep.mp hA'
    obtain ⟨hp1, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp1.trans hp2)
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with hlt | heq | hgt
    · exact (hMin ξ' hlt A' hA'Ant hξ'A' hMG').elim
    · exact (isFunction_of_isFunc heAFunc).2 ξ A' A (heq ▸ hξ'A') hξA
    · exact (hMin' ξ hgt A hAAnt hξA hMG).elim
  refine ⟨Ψ, (TransitiveModel.mem_funsIn hDomM hAntM).mpr ⟨hΨM, hΨFunc⟩, fun k hk s hs => ?_⟩
  have hks : ZFSet.pair k s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩
  have hPair := pair_apply_mem (isFunction_of_isFunc hΨFunc) ((dom_eq_of_isFunc hΨFunc).symm ▸ hks)
  obtain ⟨_, _, _, _, _, hp, _, _, _, _, hp2, _, _, _, hMG, _⟩ := ZFSet.mem_sep.mp hPair
  obtain ⟨hp1, hA⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp1.trans hp2)
  exact hA ▸ hMG

/-- If `p ∈ G` decides all bits of `Φx` on `dom s` to match `y`, and `Φx` represents `x`, then
`s ∈ xorRothTree π₀ y k ↔ s ∈ xorRothTree π₀ x k`. -/
private theorem rnd_xorRoth_dec_agree (M : CTM.{u}) {κ π₀ Φx x k s p y : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hΦxFuns : Φx ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u}
      (antichainsIn M.carrier (randomPoset M.carrier κ hκM hωκ)))
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x)
    (hΦxRep : ∀ a ∈ ZFSet.omega.{u},
      ZFSet.pair a (zfNat.{u} 1) ∈ x ↔ ∃ u ∈ apply Φx a, u ∈ G)
    (_hsB : s ∈ rndBinSeqs.{u}) (hpG : p ∈ G)
    (hyB : y ∈ rndBinSeqs.{u}) (hDomS : ∀ a ∈ dom s, a ∈ dom y)
    (hBits : ∀ a ∈ dom s,
      (ZFSet.pair a (zfNat.{u} 1) ∈ y ∧
        ∃ A ∈ ran Φx, ZFSet.pair a A ∈ Φx ∧
          ∃ u ∈ A, (randomPoset M.carrier κ hκM hωκ).Le p u) ∨
      (ZFSet.pair a ∅ ∈ y ∧
        ∀ A ∈ ran Φx, ZFSet.pair a A ∈ Φx →
          ∀ u ∈ A, ¬ (randomPoset M.carrier κ hκM hωκ).Compat p u)) :
    s ∈ xorRothTree π₀ y k ↔ s ∈ xorRothTree π₀ x k := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨_, hΦxFunc⟩ := (TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hΦxFuns
  have hAg : ∀ a ∈ dom s, (ZFSet.pair a (zfNat.{u} 1) ∈ y ↔ ZFSet.pair a (zfNat.{u} 1) ∈ x) ∧
      (ZFSet.pair a ∅ ∈ y ↔ ZFSet.pair a ∅ ∈ x) := by
    intro a haS
    obtain ⟨mW, hmW, hyF⟩ := mem_finSeqs.mp hyB
    have haW : a ∈ ZFSet.omega.{u} := by
      have := hDomS a haS; rw [dom_eq_of_isFunc hyF] at this
      exact isOrdinal_omega.isTransitive _ hmW this
    have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦxFunc)
      ((dom_eq_of_isFunc hΦxFunc).symm ▸ haW)
    rcases hBits a haS with ⟨h1y, A, _, haA, u, huA, hpu⟩ | ⟨h0y, hInc⟩
    · have hAEq : A = apply Φx a := (apply_eq_of_mem (isFunction_of_isFunc hΦxFunc) haA).symm
      have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain hΦxFunc haW)).2.1 (hAEq ▸ huA)
      have h1x : ZFSet.pair a (zfNat.{u} 1) ∈ x :=
        (hΦxRep a haW).mpr ⟨u, hAEq ▸ huA, hG.toIsFilter.upward hpG huP hpu⟩
      refine ⟨⟨fun _ => h1x, fun _ => h1y⟩, ⟨fun h0y => ?_, fun h0x => ?_⟩⟩
      · exact (zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hyF).2 a ∅ (zfNat 1) h0y h1y)).elim
      · exact (zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hxF).2 a ∅ (zfNat 1) h0x h1x)).elim
    · have hNot1x : ZFSet.pair a (zfNat.{u} 1) ∉ x := fun h1x => by
        obtain ⟨u, huΦ, huG⟩ := (hΦxRep a haW).mp h1x
        exact hInc _ (mem_ran.mpr ⟨a, hPairΦ⟩) hPairΦ u huΦ (hG.toIsFilter.compat hpG huG)
      have h0x : ZFSet.pair a ∅ ∈ x := by
        obtain ⟨b, hab⟩ := mem_dom.mp ((dom_eq_of_isFunc hxF).symm ▸ haW)
        rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hxF.1 hab)).2 with rfl | rfl
        · exact hab
        · exact (hNot1x hab).elim
      refine ⟨⟨fun h1y => ?_, fun h1x => (hNot1x h1x).elim⟩, ⟨fun _ => h0x, fun _ => h0y⟩⟩
      exact (zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hyF).2 a ∅ (zfNat 1) h0y h1y)).elim
  unfold xorRothTree; rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ => forall_congr' fun m => imp_congr_right fun _ =>
    imp_congr_right fun _ => imp_congr_right fun _ =>
    exists_congr fun j => and_congr_right fun _ => exists_congr fun a =>
    and_congr_right fun haS => and_congr_right fun _ => ?_
  unfold bitsDifferAt
  rw [(hAg a haS).2, (hAg a haS).1]

/-- Given a nice antichain map `Φx : ω → A(P)` supported on `ran e_I` representing the 1-bits of a
Cantor real `x ∈ cantorRealsIn MG`, construct a nice antichain map `Ψ : (ω × 2^{<ω}) → A(P)`
supported on `ran e_I` representing the null code `c_x(k) = xorRothTree π₀ x k`. -/
private theorem rnd_xorRoth_nice_map (M : CTM.{u}) {κ e_I π₀ Φx x : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hπ₀M : π₀ ∈ M.carrier)
    (hΦxFuns : Φx ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u}
      (antichainsIn M.carrier (randomPoset M.carrier κ hκM hωκ)))
    (hΦxSupp : ∀ a ∈ ZFSet.omega.{u}, ∀ u ∈ apply Φx a,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x)
    (hΦxRep : ∀ a ∈ ZFSet.omega.{u},
      ZFSet.pair a (zfNat.{u} 1) ∈ x ↔ ∃ u ∈ apply Φx a, u ∈ G) :
    let poset := randomPoset M.carrier κ hκM hωκ
    ∃ Ψ ∈ TransitiveModel.funsIn M.carrier (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M.carrier poset),
      (∀ ks ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Ψ ks,
        ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) ∧
      ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u},
        s ∈ xorRothTree π₀ x k ↔ ∃ u ∈ apply Ψ (ZFSet.pair k s), u ∈ G := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have he_IM : e_I ∈ M.carrier := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  let Ant := antichainsIn M.carrier poset
  have hTSetM : TSet ∈ M.carrier := TransitiveModel.powersetIn_mem hB
  have hAntM : Ant ∈ M.carrier := antichainsIn_mem poset
  obtain ⟨hΦxM, hΦxFunc⟩ := (TransitiveModel.mem_funsIn hW hAntM).mp hΦxFuns
  obtain ⟨Ψ, hΨFuns, hΨSpec⟩ := rnd_xorRoth_build_psi (M := M.carrier) hκM hωκ he_IM hπ₀M hΦxM
  refine ⟨Ψ, hΨFuns, fun ks hks u hu => ?_, fun k hk s hs => ?_⟩
  · obtain ⟨k, hk, s, hs, rfl⟩ := ZFSet.mem_prod.mp hks
    obtain ⟨_, ⟨R, _, rfl⟩, _⟩ := (hΨSpec k hk s hs).2.1 u hu
    exact ⟨e_I, R, rfl, fun _ h => h⟩
  · have hMax := hΨSpec k hk s hs
    constructor
    · intro hsIn
      -- Build the set `E` of conditions `(e_I, R)` either extending some `u ∈ apply Ψ (k, s)` or
      -- deciding `dom s` to refute `s ∈ xorRothTree π₀ y k`. Show `E` is dense on `e_I`, hence
      -- predense!
      let A0 := apply Ψ (ZFSet.pair k s)
      have hA0M : A0 ∈ M.carrier := ((mem_antichainsIn poset).mp hMax.1).1
      let E := ZFSet.sep (fun p => (∃ R ∈ TSet, p = ZFSet.pair e_I R) ∧
          ((∃ u ∈ A0, poset.Le p u) ∨
           ∃ y ∈ rndBinSeqs.{u}, (∀ a ∈ dom y, a ∈ dom s) ∧ (∀ a ∈ dom s, a ∈ dom y) ∧
             (∀ a ∈ dom s,
               (ZFSet.pair a (zfNat.{u} 1) ∈ y ∧
                 ∃ A ∈ ran Φx, ZFSet.pair a A ∈ Φx ∧ ∃ u ∈ A, poset.Le p u) ∨
               (ZFSet.pair a ∅ ∈ y ∧
                 ∀ A ∈ ran Φx, ZFSet.pair a A ∈ Φx → ∀ u ∈ A, ¬ poset.Compat p u)) ∧
             s ∉ xorRothTree π₀ y k)) poset.P
      have hEM : E ∈ M.carrier := by
        -- Env: `0=p, 1=TSet, 2=e_I, 3=A0, 4=le, 5=B, 6=s, 7=1, 8=Φx, 9=∅, 10=P, 11=ω, 12=k, 13=π₀`
        let shXorE : ℕ → ℕ := fun i => match i with
          | 0 => 7 | 1 => 12 | 2 => 13 | 3 => 14 | 4 => 8 | 5 => 10 | _ => 0
        have hRaw := (PureDelta0.bex 1 (PureDelta0.isPair 3 0 1)).and
          ((PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 5)).or
           (PureDelta0.bex 5 ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 8)).and
             ((PureDelta0.ball_dom 7 (PureDelta0.mem_dom 0 1)).and
               ((PureDelta0.ball_dom 7 (((PureDelta0.pair_mem 0 9 1).and
                   (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
                     (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 8))))).or
                 ((PureDelta0.pair_mem 0 11 1).and
                   (PureDelta0.ball_ran 10 ((PureDelta0.pair_mem 1 0 11).imp
                     (PureDelta0.ball 0 (PureDelta0.bex 14 ((PureDelta0.pair_mem 0 5 9).and
                       (PureDelta0.pair_mem 0 1 9))).not)))))).and
                (pureDelta0_xorRothCore.reindex shXorE).not)))))
        have hD1 := hRaw.toDefinable1 (M := M.carrier)
          [TSet, e_I, A0, poset.le, rndBinSeqs.{u}, s, zfNat.{u} 1, Φx, ∅, poset.P,
            ZFSet.omega.{u}, k, π₀]
          (by simp [hTSetM, he_IM, hA0M, poset.le_mem, hB, TransitiveModel.trans hB hs, h1M,
            hΦxM, h0M, poset.P_mem, hW, TransitiveModel.trans hW hk, hπ₀M])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [poset, ForcingPoset.Le, ForcingPoset.Compat, xorRothTree, ZFSet.mem_sep,
            hs, true_and, ← xorRothCore_iff, Function.comp_apply, shXorE, envCons_zero,
            envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
      have hEDenseOnI : ∀ R₀ ∈ M.carrier, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
          ∃ R₁ ∈ M.carrier, rndIsPrunedTree R₁ ∧ R₁ ⊆ R₀ ∧ 0 < rndMeas R₁ ∧
            ZFSet.pair e_I R₁ ∈ E := by
        intro R₀ hR₀M hR₀Pr hR₀Pos
        have hR₀T : R₀ ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨hR₀M, hR₀Pr.1.1⟩
        have hR₀P : ZFSet.pair e_I R₀ ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
          ⟨e_I, he_IF, R₀, hR₀T, rfl, he_IInj, hCovI, hR₀Pr, hR₀Pos⟩
        obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hs
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
        have hDomS : dom s = zfNat.{u} n := dom_eq_of_isFunc hsF
        obtain ⟨R₁, hR₁M, hR₁Pr, hR₁Sub, hR₁Pos, hR₁Dec⟩ := rnd_shrink_decide_fin (M := M.carrier)
          hκM hωκ hW he_IF he_IInj hCovI hΦxFuns hΦxSupp
          (fun i : Fin n => zfNat i.val) (fun i => zfNat_mem_omega i.val)
          R₀ hR₀M hR₀Pr hR₀Pos
        have hR₁T : R₁ ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨hR₁M, hR₁Pr.1.1⟩
        have hR₁P : ZFSet.pair e_I R₁ ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
          ⟨e_I, he_IF, R₁, hR₁T, rfl, he_IInj, hCovI, hR₁Pr, hR₁Pos⟩
        -- Build `y = rndOfFinBool vy` recording the bits decided by `(e_I, R₁)`.
        let vy : Fin n → Bool := fun i => open Classical in
          decide (∃ u ∈ apply Φx (zfNat.{u} i.val), poset.Le (ZFSet.pair e_I R₁) u)
        let y := rndOfFinBool.{u} vy
        have hyB : y ∈ rndBinSeqs.{u} := ZFSet.sep_subset (rndOfFinBool_mem_rndLevel vy)
        have hDomY : dom y = zfNat.{u} n := dom_eq_of_isFunc (rndOfFinBool_isFunc vy)
        have hDec1 : ∀ a ∈ dom s,
            (ZFSet.pair a (zfNat.{u} 1) ∈ y ∧
              ∃ A ∈ ran Φx, ZFSet.pair a A ∈ Φx ∧ ∃ u ∈ A, poset.Le (ZFSet.pair e_I R₁) u) ∨
            (ZFSet.pair a ∅ ∈ y ∧
              ∀ A ∈ ran Φx, ZFSet.pair a A ∈ Φx → ∀ u ∈ A,
                ¬ poset.Compat (ZFSet.pair e_I R₁) u) := by
          intro a haS
          obtain ⟨av, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) (hDomS ▸ haS))
          have hav : av < n := zfNat_mem_iff.mp (hDomS ▸ haS)
          have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦxFunc)
            ((dom_eq_of_isFunc hΦxFunc).symm ▸ zfNat_mem_omega av)
          rcases hR₁Dec ⟨av, hav⟩ with ⟨u, huΦ, huLe⟩ | hInc
          · left
            have hvy : vy ⟨av, hav⟩ = true := by
              classical exact decide_eq_true ⟨u, huΦ, huLe⟩
            refine ⟨(pair_mem_rndOfFinBool_iff vy _ _).mpr ⟨⟨av, hav⟩, rfl, by simp [hvy]⟩,
              apply Φx (zfNat av), mem_ran.mpr ⟨_, hPairΦ⟩, hPairΦ, u, huΦ, huLe⟩
          · right
            have hvy : vy ⟨av, hav⟩ = false := by
              classical
              refine decide_eq_false fun ⟨u, huΦ, huLe⟩ =>
                hInc u huΦ ⟨ZFSet.pair e_I R₁, hR₁P, poset.le_refl _ hR₁P, huLe⟩
            refine ⟨(pair_mem_rndOfFinBool_iff vy _ _).mpr ⟨⟨av, hav⟩, rfl, by simp [hvy]⟩,
              fun A _ haA u huA => ?_⟩
            have hAEq : A = apply Φx (zfNat.{u} av) :=
              (apply_eq_of_mem (isFunction_of_isFunc hΦxFunc) haA).symm
            exact hInc u (hAEq ▸ huA)
        by_cases hyIn : s ∈ xorRothTree π₀ y k
        · have hGood1 : rndXorGoodP M.carrier κ hκM hωκ e_I π₀ Φx k s (ZFSet.pair e_I R₁) :=
            ⟨hR₁P, ⟨R₁, hR₁T, rfl⟩, y, hyB,
              fun a ha => hDomS.symm ▸ hDomY ▸ ha, fun a ha => hDomY.symm ▸ hDomS ▸ ha, hDec1, hyIn⟩
          obtain ⟨u, huA0, hComp⟩ := hMax.2.2 _ hR₁P hGood1
          obtain ⟨huP, ⟨Ru, hRuT, rfl⟩, _⟩ := hMax.2.1 u huA0
          have hRuM : Ru ∈ M.carrier := ((TransitiveModel.mem_powersetIn hB).mp hRuT).1
          have hRuPr : rndIsPrunedTree Ru := by
            obtain ⟨_, _, _, _, hEq, _, _, hPrU, _⟩ := (mem_randomPoset_P hκM hωκ).mp huP
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hPrU
          have hPosInter : 0 < rndMeas (R₁ ∩ Ru) := by
            have hC := (randomPoset_compat_iff hκM hωκ hR₁P huP he_IF he_IInj
              (fun _ h => h) (fun _ h => h)).mp hComp
            rwa [rndPullbackTree_self he_IInj hR₁Pr, rndPullbackTree_self he_IInj hRuPr] at hC
          let R₂ := rndPrune (R₁ ∩ Ru)
          have hR₂M : R₂ ∈ M.carrier := rndPrune_mem (TransitiveModel.inter_mem hR₁M hRuM)
          have hR₂Pr : rndIsPrunedTree R₂ :=
            rndPrune_isPrunedTree_of_pos (rndIsTree_inter hR₁Pr.1 hRuPr.1) hPosInter
          have hR₂Pos : 0 < rndMeas R₂ :=
            (rndMeas_rndPrune (rndIsTree_inter hR₁Pr.1 hRuPr.1)).symm ▸ hPosInter
          have hR₂T : R₂ ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨hR₂M, hR₂Pr.1.1⟩
          have hR₂P : ZFSet.pair e_I R₂ ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
            ⟨e_I, he_IF, R₂, hR₂T, rfl, he_IInj, hCovI, hR₂Pr, hR₂Pos⟩
          have hR₂Le1 : poset.Le (ZFSet.pair e_I R₂) (ZFSet.pair e_I R₁) :=
            (randomPoset_le_iff hκM hωκ).mpr ⟨hR₂P, hR₁P, fun _ h => h,
              by rw [rndPullbackTree_self he_IInj hR₁Pr]
                 exact fun t ht => (ZFSet.mem_inter.mp (ZFSet.sep_subset ht)).1⟩
          have hR₂LeU : poset.Le (ZFSet.pair e_I R₂) (ZFSet.pair e_I Ru) :=
            (randomPoset_le_iff hκM hωκ).mpr ⟨hR₂P, huP, fun _ h => h,
              by rw [rndPullbackTree_self he_IInj hRuPr]
                 exact fun t ht => (ZFSet.mem_inter.mp (ZFSet.sep_subset ht)).2⟩
          exact ⟨R₂, hR₂M, hR₂Pr, fun t ht => hR₁Sub (ZFSet.mem_inter.mp (ZFSet.sep_subset ht)).1,
            hR₂Pos, ZFSet.mem_sep.mpr ⟨hR₂P, ⟨R₂, hR₂T, rfl⟩,
              Or.inl ⟨ZFSet.pair e_I Ru, huA0, hR₂LeU⟩⟩⟩
        · exact ⟨R₁, hR₁M, hR₁Pr, hR₁Sub, hR₁Pos, ZFSet.mem_sep.mpr ⟨hR₁P, ⟨R₁, hR₁T, rfl⟩,
            Or.inr ⟨y, hyB, fun a ha => hDomS.symm ▸ hDomY ▸ ha,
              fun a ha => hDomY.symm ▸ hDomS ▸ ha, hDec1, hyIn⟩⟩⟩
      -- By `rnd_predense_of_dense_on_eI`, `E` is predense in `poset`, so its downward closure is
      -- dense!
      have hEPred := fun q (hq : q ∈ poset.P) =>
        rnd_predense_of_dense_on_eI (M := M.carrier) hκM hωκ he_IF he_IInj
          hCovI hEM ZFSet.sep_subset (fun p hp => let ⟨R, _, hEq⟩ :=
            (ZFSet.mem_sep.mp hp).2.1; ⟨R, hEq⟩)
          hEDenseOnI hq
      let D := ZFSet.sep (fun q => ∃ p ∈ E, poset.Le q p) poset.P
      have hDM : D ∈ M.carrier := by
        have hRaw := PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
        have hD1 := hRaw.toDefinable1 (M := M.carrier) [E, poset.le] (by simp [hEM, poset.le_mem])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [poset, ForcingPoset.Le, envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
      have hDDense : poset.IsDense D := fun r hr => by
        obtain ⟨p, hpE, q, hqP, hqr, hqp⟩ := hEPred r hr
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, p, hpE, hqp⟩, hqr⟩
      obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
      obtain ⟨_, p, hpE, hqp⟩ := ZFSet.mem_sep.mp hqD
      have hpG : p ∈ G := hG.toIsFilter.upward hqG (ZFSet.sep_subset hpE) hqp
      rcases (ZFSet.mem_sep.mp hpE).2.2 with ⟨u, huA0, hpu⟩ | ⟨y, hyB, hD1, hD2, hBits, hyOut⟩
      · exact ⟨u, huA0,
          hG.toIsFilter.upward hpG (((mem_antichainsIn poset).mp hMax.1).2.1 huA0) hpu⟩
      · exfalso
        exact hyOut ((rnd_xorRoth_dec_agree M hκM hωκ hΦxFuns hG hxF hΦxRep hs hpG hyB hD2
          hBits).mpr hsIn)
    · rintro ⟨u, huΨ, huG⟩
      obtain ⟨_, _, y, hyB, _, hD2, hBits, hyIn⟩ := hMax.2.1 u huΨ
      exact (rnd_xorRoth_dec_agree M hκM hωκ hΦxFuns hG hxF hΦxRep hs huG hyB hD2 hBits).mp hyIn

/-- Convert an injection `X ↪ A` with `x₀ ∈ X` into a surjection `f : A ↠ X` inside `M`. -/
theorem rnd_surj_of_inj {M : Set ZFSet.{u}} [TransitiveModel M] {A X x₀ : ZFSet.{u}}
    (hAM : A ∈ M) (hXM : X ∈ M) (hx₀X : x₀ ∈ X) (hInj : HasInjectionIn M X A) :
    ∃ f ∈ M, ZFSet.IsFunc A X f ∧ ∀ x ∈ X, ∃ ξ ∈ A, apply f ξ = x := by
  have hx₀M : x₀ ∈ M := TransitiveModel.trans hXM hx₀X
  obtain ⟨gX, hgXM, hgXInj⟩ := hInj
  let f := ZFSet.sep (fun pr => ∃ ξ ∈ A, ∃ x ∈ X, pr = ZFSet.pair ξ x ∧
      (ZFSet.pair x ξ ∈ gX ∨ (x = x₀ ∧ ∀ y ∈ X, ZFSet.pair y ξ ∉ gX))) (ZFSet.prod A X)
  have hfM : f ∈ M := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.pair_mem 0 1 5).or
        ((PureDelta0.eq 0 6).and (PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 6).not)))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, X, gX, x₀] (by simp [hAM, hXM, hgXM, hx₀M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hXM)
  have hfFunc : ZFSet.IsFunc A X f := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hHit : ∃ x ∈ X, ZFSet.pair x ξ ∈ gX
    · obtain ⟨x, hxX, hxg⟩ := hHit
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hxX⟩, ξ, hξ, x, hxX, rfl,
        Or.inl hxg⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, hx'X, hp, hx'g | ⟨_, hNone⟩⟩ := ZFSet.mem_sep.mp hx'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hgXInj.2 x' hx'X x hxX ξ hξ hx'g hxg
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        exact (hNone x hxX hxg).elim
    · push Not at hHit
      refine ⟨x₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hx₀X⟩, ξ, hξ, x₀, hx₀X, rfl,
        Or.inr ⟨rfl, hHit⟩⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, hx'X, hp, hx'g | ⟨rfl, _⟩⟩ := ZFSet.mem_sep.mp hx'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hHit x' hx'X hx'g).elim
      · exact (ZFSet.pair_inj.mp hp).2
  refine ⟨f, hfM, hfFunc, fun x hxX => ?_⟩
  obtain ⟨ξ, hxξ, _⟩ := hgXInj.1.2 x hxX
  have hξA : ξ ∈ A := (ZFSet.pair_mem_prod.mp (hgXInj.1.1 hxξ)).2
  exact ⟨ξ, hξA, apply_eq_of_mem (isFunction_of_isFunc hfFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξA, hxX⟩, ξ, hξA, x, hxX, rfl, Or.inl hxξ⟩)⟩

/-- If `I ∈ M` injects into `ℵ₁^M`, then `I ∪ ω` also injects into `ℵ₁^M`. -/
theorem rnd_union_omega_inj_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M] {I : ZFSet.{u}}
    (hIM : I ∈ M) (hIInj : HasInjectionIn M I (aleph1In M)) :
    HasInjectionIn M (I ∪ ZFSet.omega.{u}) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let J := I ∪ ZFSet.omega.{u}
  have hJM : J ∈ M := TransitiveModel.union_mem hIM hW
  obtain ⟨gI, hgIM, hgIInj⟩ := hIInj
  let injU := ZFSet.sep (fun pr => ∃ c ∈ J,
      (c ∈ I ∧ ∃ η ∈ aleph1In M, pr = ZFSet.pair c (ZFSet.pair η ∅) ∧ ZFSet.pair c η ∈ gI) ∨
      (c ∉ I ∧ c ∈ ZFSet.omega.{u} ∧ pr = ZFSet.pair c (ZFSet.pair c (zfNat.{u} 1))))
    (ZFSet.prod J (ZFSet.prod (aleph1In M) ZFSet.omega.{u}))
  have hInjUM : injU ∈ M := by
    have hRaw := PureDelta0.bex 1 ((((PureDelta0.mem 0 3).and (PureDelta0.bex 4
      (((PureDelta0.bex 6 ((PureDelta0.isPair 1 9 0).and (PureDelta0.isPair 2 0 3))).and
        (PureDelta0.pair_mem 1 0 7))))).or
      (((PureDelta0.mem 0 3).not.and ((PureDelta0.mem 0 8).and
        (PureDelta0.bex 5 ((PureDelta0.isPair 1 10 0).and (PureDelta0.isPair 1 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [J, I, aleph1In M, ZFSet.prod (aleph1In M) ZFSet.omega.{u},
        gI, ∅, ZFSet.omega.{u}, zfNat.{u} 1]
      (by simp [hJM, hIM, hω1M, TransitiveModel.prod_mem hω1M hW, hgIM, h0M, hW, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun c => and_congr_right fun _ => or_congr
        (and_congr_right fun _ => exists_congr fun η => and_congr_right fun hη =>
          and_congr ?_ Iff.rfl)
        (and_congr_right fun _ => and_congr_right fun hcW => ?_)
      · exact ⟨fun ⟨_, _, h1, h2⟩ => h1 ▸ h2,
          fun h => ⟨ZFSet.pair η ∅, ZFSet.pair_mem_prod.mpr ⟨hη, zfNat_mem_omega 0⟩, rfl, h⟩⟩
      · exact ⟨fun ⟨_, _, h1, h2⟩ => h1 ▸ h2,
          fun h => ⟨ZFSet.pair c (zfNat 1), ZFSet.pair_mem_prod.mpr
            ⟨omega_subset_alephNatIn 1 hcW, zfNat_mem_omega 1⟩, rfl, h⟩⟩)
      (TransitiveModel.prod_mem hJM (TransitiveModel.prod_mem hω1M hW))
  refine hasInjectionIn_trans hJM (TransitiveModel.prod_mem hω1M hW) hω1M
    ⟨injU, hInjUM, ⟨ZFSet.sep_subset, fun c hc => ?_⟩, fun c₁ _ c₂ _ y _ h1 h2 => ?_⟩
    (hasInjectionIn_infinite_ord_prod_omega hω1M isOrdinal_aleph1In (omega_subset_alephNatIn 1))
  · by_cases hcI : c ∈ I
    · obtain ⟨η, hcη, hU⟩ := hgIInj.1.2 c hcI
      have hη1 := (ZFSet.pair_mem_prod.mp (hgIInj.1.1 hcη)).2
      refine ⟨ZFSet.pair η ∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hc, ZFSet.pair_mem_prod.mpr ⟨hη1, zfNat_mem_omega 0⟩⟩, c, hc,
        Or.inl ⟨hcI, η, hη1, rfl, hcη⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, ⟨_, η', _, hp, hcη'⟩ | ⟨hNo, _, hp⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rw [hU η' hcη']
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hNo hcI).elim
    · have hcW : c ∈ ZFSet.omega.{u} := (ZFSet.mem_union.mp hc).resolve_left hcI
      refine ⟨ZFSet.pair c (zfNat 1), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hc, ZFSet.pair_mem_prod.mpr ⟨omega_subset_alephNatIn 1 hcW, zfNat_mem_omega 1⟩⟩,
        c, hc, Or.inr ⟨hcI, hcW, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, ⟨hIn, _, _, hp, _⟩ | ⟨_, _, hp⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hcI hIn).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  · obtain ⟨_, _, _, ⟨hc1I, η1, hη1, hp1, hc1η⟩ | ⟨_, _, hp1⟩⟩ := ZFSet.mem_sep.mp h1 <;>
    obtain ⟨_, _, _, ⟨hc2I, η2, hη2, hp2, hc2η⟩ | ⟨_, _, hp2⟩⟩ := ZFSet.mem_sep.mp h2
    · obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hy1.symm.trans hy2)
      exact hgIInj.2 _ hc1I _ hc2I η1 hη1 hc1η hc2η
    · obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp (hy1.symm.trans hy2)).2).elim
    · obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp (hy1.symm.trans hy2)).2.symm).elim
    · obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.pair_inj.mp (hy1.symm.trans hy2)).1

/-- For any `κ ∈ M` with `ℵ₂^M ⊆ κ` and a pairing injection `κ × ω ↪ κ` in `M`, forcing with
`randomPoset M κ` satisfies `¬ MeagreUniformityEqAleph1In`. -/
theorem randomPoset_not_meagreUniformityEqAleph1In (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ) (h2Sub : aleph2In M.carrier ⊆ κ)
    (hProdInj : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    letI := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
    ¬ MeagreUniformityEqAleph1In (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc : HasCCC M.carrier poset := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  obtain ⟨π, hπM, hπInj⟩ := hProdInj
  obtain ⟨π₀, hπ₀M, hπ₀Inj⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  rintro ⟨X, hXMG, hXInj, hXSub, hXNonMeag⟩
  change X ∈ MG at hXMG
  by_cases hXEmp : X = ∅
  · obtain ⟨x, hx, _⟩ := hXNonMeag ∅ (TransitiveModel.empty_mem MG)
      (hasInjectionIn_of_subset (M := MG) (TransitiveModel.empty_mem MG) fun _ h =>
        (ZFSet.notMem_empty _ h).elim)
      (fun _ h => (ZFSet.notMem_empty _ h).elim)
    exact ZFSet.notMem_empty x (hXEmp ▸ hx)
  have hXNE : ∃ x₀, x₀ ∈ X := by
    by_contra hNo; push Not at hNo; exact hXEmp (ZFSet.ext fun z => by simp [hNo z])
  obtain ⟨x₀, hx₀X⟩ := hXNE
  obtain ⟨f, hfMG, hfFunc, hfSurj⟩ :=
    rnd_surj_of_inj (M := MG) (hSubMG hω1M) hXMG hx₀X (h1Eq ▸ hXInj)
  let DomX := ZFSet.prod (aleph1In M.carrier) ZFSet.omega.{u}
  have hDomXM : DomX ∈ M.carrier := TransitiveModel.prod_mem hω1M hW
  let RX := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M.carrier, ∃ a ∈ ZFSet.omega.{u},
      pr = ZFSet.pair ξ a ∧ ∃ x ∈ X, ZFSet.pair ξ x ∈ f ∧ ZFSet.pair a (zfNat.{u} 1) ∈ x) DomX
  have hRXMG : RX ∈ MG := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 8 0)))))
    have hD1 := hRaw.toDefinable1 (M := MG) [aleph1In M.carrier, ZFSet.omega.{u}, X, f, zfNat.{u} 1]
      (by simp [hSubMG hω1M, hWMG, hXMG, hfMG, hSubMG h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMG hDomXM)
  obtain ⟨τ, hτM, hτName, hRXEq⟩ := hRXMG
  obtain ⟨ΦX, hΦXFuns, _, hΦXIff⟩ := ccc_nice_antichain_map M poset hDomXM hτM hτName
  obtain ⟨hΦXM, hΦXFunc⟩ := (TransitiveModel.mem_funsIn hDomXM (antichainsIn_mem poset)).mp hΦXFuns
  have hDomXInj1 : HasInjectionIn M.carrier DomX (aleph1In M.carrier) :=
    hasInjectionIn_infinite_ord_prod_omega hω1M isOrdinal_aleph1In (omega_subset_alephNatIn 1)
  obtain ⟨hIallM, hIallInj⟩ := randomPoset_support_card_le (M := M.carrier) hκM hωκ hDomXM hω1M
    isOrdinal_aleph1In (omega_subset_alephNatIn 1) hDomXInj1 hΦXFuns
  let ESet := TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  let Iall := ZFSet.sep (fun c => ∃ pr ∈ DomX, ∃ u ∈ apply ΦX pr,
      ∃ e_u ∈ ESet, ∃ T_u ∈ TSet, u = ZFSet.pair e_u T_u ∧
        ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i c ∈ e_u) κ
  let Jall := Iall ∪ ZFSet.omega.{u}
  have hJallM : Jall ∈ M.carrier := TransitiveModel.union_mem hIallM hW
  have hJallInj1 : HasInjectionIn M.carrier Jall (aleph1In M.carrier) :=
    rnd_union_omega_inj_aleph1 hIallM hIallInj
  obtain ⟨_, hBadInj1⟩ := rnd_bad_coords_inj (M := M.carrier) hκM hπM hπInj
    aleph2In_mem hJallM hω1M hJallInj1
  let Bad := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ∃ y ∈ Jall, ZFSet.pair pa y ∈ π) (aleph2In M.carrier)
  have hExFresh : ∃ α₀ ∈ aleph2In M.carrier, α₀ ∉ Bad := by
    by_contra hAll; push Not at hAll
    have hEq : aleph2In M.carrier = Bad :=
      ZFSet.ext fun z => ⟨fun hz => hAll z hz, fun hz => ZFSet.sep_subset hz⟩
    exact not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier) (hEq.symm ▸ hBadInj1)
  obtain ⟨α₀, hα₀2, hα₀NotBad⟩ := hExFresh
  have hα₀κ : α₀ ∈ κ := h2Sub hα₀2
  have hDisjAll : ∀ n ∈ ZFSet.omega.{u}, apply π (ZFSet.pair α₀ n) ∉ Jall := fun n hn hyJ => by
    have hpa := ZFSet.pair_mem_prod.mpr ⟨hα₀κ, hn⟩
    have hπy := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸
      hpa)
    exact hα₀NotBad (ZFSet.mem_sep.mpr ⟨hα₀2, n, hn, _, hpa, rfl, _, hyJ, hπy⟩)
  -- Take `r = rndReal α₀` and the countable nowhere-dense family `ℱ = { xorRothTree π₀ r k | k ∈
  -- ω }`.
  let r := rndReal M hκM hωκ π G α₀
  have hrC : r ∈ cantorRealsIn MG := (rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hα₀κ hG).1
  obtain ⟨hrMG, hrF⟩ := (mem_cantorRealsIn (M := MG)).mp hrC
  obtain ⟨cr, hcrMG, hcrFunc, _, hcrApp⟩ := exists_xorRothCode (M :=
    MG) (hSubMG hπ₀M) hπ₀Inj hrMG hrF
  let ℱ := ran cr
  have hℱMG : ℱ ∈ MG := ran_mem hcrMG
  have hℱCnt : IsCountableIn MG ℱ := isCountableIn_of_hasSurjectionIn hℱMG hWMG
    ⟨cr, hcrMG, ⟨fun pr hpr => let ⟨k, hk, _, _, hE⟩ := ZFSet.mem_prod.mp (hcrFunc.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hE ▸ hpr⟩⟩, hcrFunc.2⟩,
     fun T hT => let ⟨k, hkT⟩ := mem_ran.mp hT
        ⟨k, (ZFSet.pair_mem_prod.mp (hcrFunc.1 hkT)).1, hkT⟩⟩ isCountableIn_omega
  have hℱNwd : ∀ T ∈ ℱ, IsNowhereDenseTree T := fun T hT => by
    obtain ⟨kW, hkT⟩ := mem_ran.mp hT
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcrFunc.1 hkT)).1
    have hTEq : T = xorRothTree π₀ r (zfNat.{u} k) :=
      (apply_eq_of_mem (isFunction_of_isFunc hcrFunc) hkT).symm.trans (hcrApp k)
    exact hTEq ▸ xorRothTree_isNowhereDense hπ₀Inj hrF (zfNat_mem_omega k)
  -- By `hXNonMeag`, pick `x ∈ X` missing every `T ∈ ℱ`, then derive a contradiction!
  obtain ⟨x, hxX, hxMiss⟩ := hXNonMeag ℱ hℱMG hℱCnt hℱNwd
  obtain ⟨ξ, hξ1, hfξ⟩ := hfSurj x hxX
  have hξM : ξ ∈ M.carrier := TransitiveModel.trans hω1M hξ1
  obtain ⟨hxMG, hxF⟩ := (mem_cantorRealsIn (M := MG)).mp (hXSub hxX)
  -- Slice `Φξ : ω → A(P)` from `ΦX` at `ξ`, supported on a countable subset `Iξ ⊆ Iall`.
  let Ant := antichainsIn M.carrier poset
  have hAntM : Ant ∈ M.carrier := antichainsIn_mem poset
  let Φξ := ZFSet.sep (fun pr => ∃ a ∈ ZFSet.omega.{u}, ∃ A ∈ Ant, pr = ZFSet.pair a A ∧
      ∃ xa ∈ DomX, xa = ZFSet.pair ξ a ∧ ZFSet.pair xa A ∈ ΦX) (ZFSet.prod ZFSet.omega.{u} Ant)
  have hΦξM : Φξ ∈ M.carrier := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.isPair 7 2 0).and (PureDelta0.pair_mem 0 1 8)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, Ant, DomX, ξ, ΦX]
      (by simp [hW, hAntM, hDomXM, hξM, hΦXM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hW hAntM)
  have hΦξFunc : ZFSet.IsFunc ZFSet.omega.{u} Ant Φξ := by
    refine ⟨ZFSet.sep_subset, fun a ha => ?_⟩
    have hxa : ZFSet.pair ξ a ∈ DomX := ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩
    have hPair :=
      pair_apply_mem (isFunction_of_isFunc hΦXFunc) ((dom_eq_of_isFunc hΦXFunc).symm ▸ hxa)
    have hAAnt := apply_mem_codomain hΦXFunc hxa
    refine ⟨apply ΦX (ZFSet.pair ξ a), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hAAnt⟩,
      a, ha, _, hAAnt, rfl, _, hxa, rfl, hPair⟩, fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, _, _, rfl, hPair'⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (isFunction_of_isFunc hΦXFunc).2 _ _ _ hPair' hPair
  have hΦξApp : ∀ a ∈ ZFSet.omega.{u}, apply Φξ a = apply ΦX (ZFSet.pair ξ a) := fun a ha => by
    have hxa : ZFSet.pair ξ a ∈ DomX := ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩
    have hPair :=
      pair_apply_mem (isFunction_of_isFunc hΦXFunc) ((dom_eq_of_isFunc hΦXFunc).symm ▸ hxa)
    exact apply_eq_of_mem (isFunction_of_isFunc hΦξFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, apply_mem_codomain hΦXFunc hxa⟩, a, ha, _,
        apply_mem_codomain hΦXFunc hxa, rfl, _, hxa, rfl, hPair⟩)
  have hΦξFuns : Φξ ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} Ant :=
    (TransitiveModel.mem_funsIn hW hAntM).mpr ⟨hΦξM, hΦξFunc⟩
  obtain ⟨hIξM, hIξCnt⟩ := randomPoset_support_card_le (M := M.carrier) hκM hωκ hW hW
    isOrdinal_omega (fun _ h => h) isCountableIn_omega hΦξFuns
  let Iξ := ZFSet.sep (fun c => ∃ a ∈ ZFSet.omega.{u}, ∃ u ∈ apply Φξ a,
      ∃ e_u ∈ ESet, ∃ T_u ∈ TSet, u = ZFSet.pair e_u T_u ∧
        ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i c ∈ e_u) κ
  let Iξ' := Iξ ∪ ZFSet.omega.{u}
  have hIξ'Sub : Iξ' ⊆ Jall := fun c hc => by
    rcases ZFSet.mem_union.mp hc with h1 | h2
    · obtain ⟨hcκ, a, ha, u, hu, eu, heu, Tu, hTu, rfl, i, hi, hic⟩ := ZFSet.mem_sep.mp h1
      exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr
        ⟨hcκ, ZFSet.pair ξ a, ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩, _,
          hΦξApp a ha ▸ hu, eu, heu, Tu, hTu, rfl, i, hi, hic⟩))
    · exact ZFSet.mem_union.mpr (Or.inr h2)
  obtain ⟨e_I, he_IF, he_IInj, hRanI⟩ := rnd_exists_enum_of_isCountableIn (M := M.carrier) hκM
    (TransitiveModel.union_mem hIξM hW)
    (fun _ h => ZFSet.mem_union.mpr (Or.inr h))
    (fun c hc => (ZFSet.mem_union.mp hc).elim (fun h => ZFSet.sep_subset h) (fun h => hωκ h))
    (isCountableIn_union hIξM hW hIξCnt isCountableIn_omega)
  have hΦξSupp : ∀ a ∈ ZFSet.omega.{u}, ∀ u ∈ apply Φξ a,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I := fun a ha u hu => by
    have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain hΦξFunc ha)).2.1 hu
    obtain ⟨eu, heuF, Tu, hTuP, rfl, heuInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp huP
    refine ⟨eu, Tu, rfl, fun c hc =>
      hRanI.symm ▸ ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ?_))⟩
    obtain ⟨i, hic⟩ := mem_ran.mp hc
    exact ⟨(ZFSet.pair_mem_prod.mp (heuInj.1.1 hic)).2, a, ha, _, hu, eu, heuF, Tu, hTuP, rfl,
      i, (ZFSet.pair_mem_prod.mp (heuInj.1.1 hic)).1, hic⟩
  have hΦξRep : ∀ a ∈ ZFSet.omega.{u},
      ZFSet.pair a (zfNat.{u} 1) ∈ x ↔ ∃ u ∈ apply Φξ a, u ∈ G := fun a ha => by
    rw [hΦξApp a ha, ← hΦXIff _ (ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩) G hG, hRXEq, ZFSet.mem_sep]
    have hPairF := hfξ ▸ pair_apply_mem (isFunction_of_isFunc hfFunc)
      ((dom_eq_of_isFunc hfFunc).symm ▸ hξ1)
    constructor
    · intro h1x
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, ha⟩, ξ, hξ1, a, ha, rfl, x, hxX, hPairF, h1x⟩
    · rintro ⟨_, _, _, _, _, hp, x', _, hξx', h1x'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ((isFunction_of_isFunc hfFunc).2 ξ x' x hξx' hPairF) ▸ h1x'
  -- Build nice antichain map `Ψ` for `c_x(k) = xorRothTree π₀ x k` supported on `ran e_I`!
  obtain ⟨Ψ, hΨFuns, hΨSupp, hΨRep⟩ := rnd_xorRoth_nice_map M hκM hωκ he_IF he_IInj
    (hRanI.symm ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)) hπ₀M hΦξFuns hΦξSupp hG hxF hΦξRep
  obtain ⟨cx, _, _, hcxNull, hcxApp⟩ := exists_xorRothCode (M := MG) (hSubMG hπ₀M) hπ₀Inj hxMG hxF
  have hNotNull : ¬ InNullCode r cx := rndReal_avoids_nullCode M hκM hωκ hπM hπInj hα₀κ
    he_IF he_IInj (hRanI.symm ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h))
    (fun n hn hmem => hDisjAll n hn (hIξ'Sub (by
      change apply π (ZFSet.pair α₀ n) ∈ Iξ ∪ ZFSet.omega.{u}; rwa [← hRanI])))
    hΨFuns hΨSupp hG hcxNull (fun k hk s hs => by
      obtain ⟨kv, rfl⟩ := mem_omega_iff.mp hk
      rw [hcxApp kv]; exact hΨRep (zfNat kv) (zfNat_mem_omega kv) s hs)
  have hExK : ∃ k : ℕ, InTreeBody r (apply cx (zfNat.{u} k)) := by
    by_contra hAll; push Not at hAll; exact hNotNull hAll
  obtain ⟨k, hkBody⟩ := hExK
  rw [hcxApp k] at hkBody
  have hxBody : InTreeBody x (xorRothTree π₀ r (zfNat.{u} k)) :=
    xorRothTree_inTreeBody_symm hrF hxF hkBody
  have hMemℱ : xorRothTree π₀ r (zfNat.{u} k) ∈ ℱ := by
    rw [← hcrApp k]
    exact mem_ran.mpr ⟨zfNat k, pair_apply_mem (isFunction_of_isFunc hcrFunc)
      ((dom_eq_of_isFunc hcrFunc).symm ▸ zfNat_mem_omega k)⟩
  exact hxMiss _ hMemℱ hxBody

/-- Forcing with `randomPoset M κ` for `ℵ₂^M ⊆ κ` satisfies `¬ ExistsLuzinSetIn`. -/
theorem randomPoset_not_existsLuzinSetIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ) (h2Sub : aleph2In M.carrier ⊆ κ)
    (hProdInj : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    letI := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
    ¬ ExistsLuzinSetIn (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier := by
  have : TransitiveModel (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier :=
    (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
  exact fun hLuz => randomPoset_not_meagreUniformityEqAleph1In M hκM hωκ h2Sub hProdInj hG
    (existsLuzinSetIn_implies_meagreUniformityEqAleph1In hLuz)

end RandomNonMeagre

end TopologyByExample.Forcing
