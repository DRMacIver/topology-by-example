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
public import TopologyByExample.Forcing.Random.SouslinTrees
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp

/-!
# Dense sets on a fixed support

A family which is dense among the conditions on one support is predense in the whole poset. We can
shrink a condition on a support so that it decides finitely many statements.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section NullCodeAvoidance

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Any dense family on a fixed support `e_I` is predense in all of `randomPoset M κ`. -/
theorem rnd_predense_of_dense_on_eI {κ e_I S : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hSM : S ∈ M) (hSSub : S ⊆ (randomPoset M κ hκM hωκ).P)
    (hSOnE : ∀ p ∈ S, ∃ R, p = ZFSet.pair e_I R)
    (hSDense : ∀ R₀ ∈ M, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
      ∃ R ∈ M, rndIsPrunedTree R ∧ R ⊆ R₀ ∧ 0 < rndMeas R ∧ ZFSet.pair e_I R ∈ S)
    {q : ZFSet.{u}} (hqP : q ∈ (randomPoset M κ hκM hωκ).P) :
    ∃ p ∈ S, (randomPoset M κ hκM hωκ).Compat q p := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  obtain ⟨e_q, he_qF, T_q, _, rfl, he_qInj, hCovq, hPrq, hPosq⟩ :=
    (mem_randomPoset_P hκM hωκ).mp hqP
  have he_qM : e_q ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_qF).1
  obtain ⟨j, R, _, hRPr, hRS, hRDisj, hUGt⟩ := rnd_exhaustion_on_eI hκM hωκ he_IF he_IInj hCovI
    hSM hSSub hSOnE hSDense (δ := rndMeas T_q / 2) (by linarith)
  have hRanCnt : ∀ f ∈ M, IsInjection ZFSet.omega.{u} κ f → IsCountableIn M (ran f) :=
    fun f hfM hfInj => isCountableIn_of_hasSurjectionIn (ran_mem hfM) hW ⟨f, hfM,
      ⟨fun pr hpr => let ⟨i, hi, _, _, hE⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hE ▸ hpr⟩⟩, hfInj.1.2⟩,
      fun y hy => let ⟨i, hiy⟩ := mem_ran.mp hy
        ⟨i, (ZFSet.pair_mem_prod.mp (hfInj.1.1 hiy)).1, hiy⟩⟩ isCountableIn_omega
  let U := ran e_q ∪ ran e_I
  have hUM : U ∈ M := TransitiveModel.union_mem (ran_mem he_qM) (ran_mem he_IM)
  have hUκ : U ⊆ κ := fun x hx => (ZFSet.mem_union.mp hx).elim
    (fun h => let ⟨_, hix⟩ := mem_ran.mp h; (ZFSet.pair_mem_prod.mp (he_qInj.1.1 hix)).2)
    (fun h => let ⟨_, hix⟩ := mem_ran.mp h; (ZFSet.pair_mem_prod.mp (he_IInj.1.1 hix)).2)
  obtain ⟨e, heF, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => ZFSet.mem_union.mpr (Or.inl (hCovq hx))) hUκ
    (isCountableIn_union (ran_mem he_qM) (ran_mem he_IM)
      (hRanCnt e_q he_qM he_qInj) (hRanCnt e_I he_IM he_IInj))
  have hRanQ : ran e_q ⊆ ran e := hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inl h)
  have hRanI : ran e_I ⊆ ran e := hRanE ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)
  let Sq := rndPullbackTree e_q e T_q
  let SU := rndFinUnion (fun i : Fin j => rndPullbackTree e_I e (R i))
  have hSqPr := rndPullbackTree_isPrunedTree he_qInj heInj hPrq
  have hSqM : rndMeas Sq = rndMeas T_q := rndMeas_rndPullbackTree he_qInj heInj hRanQ hPrq
  have hPullDisj : ∀ a b : Fin j, a ≠ b →
      rndMeas (rndPullbackTree e_I e (R a) ∩ rndPullbackTree e_I e (R b)) = 0 := by
    intro a b hab
    apply le_antisymm _ (rndMeas_nonneg _)
    by_contra hPos; push Not at hPos
    have hComp := (randomPoset_compat_iff hκM hωκ (hSSub (hRS a)) (hSSub (hRS b)) heF heInj
      hRanI hRanI).mpr hPos
    have hPos0 := (randomPoset_compat_iff hκM hωκ (hSSub (hRS a)) (hSSub (hRS b)) he_IF he_IInj
      (fun _ h => h) (fun _ h => h)).mp hComp
    rw [rndPullbackTree_self he_IInj (hRPr a), rndPullbackTree_self he_IInj (hRPr b)] at hPos0
    linarith [hRDisj a b hab]
  have hSUMeas : rndMeas SU = rndMeas (rndFinUnion R) := by
    rw [rndMeas_rndFinUnion_eq_sum
        (fun i => (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr i)).1) hPullDisj,
      rndMeas_rndFinUnion_eq_sum (fun i => (hRPr i).1) hRDisj]
    exact Finset.sum_congr rfl fun i _ => rndMeas_rndPullbackTree he_IInj heInj hRanI (hRPr i)
  have hInterPos : 0 < rndMeas (Sq ∩ SU) := by
    have hGe := rndMeas_inter_ge hSqPr.1
      (rndFinUnion_isTree fun i => (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr i)).1)
    linarith
  have hInterEq : Sq ∩ SU = rndFinUnion (fun i : Fin j => Sq ∩ rndPullbackTree e_I e (R i)) := by
    ext s; simp only [SU, ZFSet.mem_inter, mem_rndFinUnion]
    exact ⟨fun ⟨h1, i, h2⟩ => ⟨i, h1, h2⟩, fun ⟨i, h1, h2⟩ => ⟨h1, i, h2⟩⟩
  have hExI : ∃ i : Fin j, 0 < rndMeas (Sq ∩ rndPullbackTree e_I e (R i)) := by
    by_contra hAll; push Not at hAll
    have hSumLe : ∑ i : Fin j, rndMeas (Sq ∩ rndPullbackTree e_I e (R i)) ≤ 0 :=
      Finset.sum_nonpos fun i _ => hAll i
    have hLe := rndMeas_rndFinUnion_le (f := fun i : Fin j => Sq ∩ rndPullbackTree e_I e (R i))
      fun i => rndIsTree_inter hSqPr.1 (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr i)).1
    rw [← hInterEq] at hLe; linarith
  obtain ⟨i, hiPos⟩ := hExI
  exact ⟨ZFSet.pair e_I (R i), hRS i,
    (randomPoset_compat_iff hκM hωκ hqP (hSSub (hRS i)) heF heInj hRanQ hRanI).mpr hiPos⟩

/-- Shrinking on `e_I`: given a finite list of elements `xs : Fin m → Dom` and a nice antichain map
`Φ : Dom → antichainsIn M poset` supported inside `ran e_I`, every positive-measure pruned tree
`R₀ ∈ M` has a positive-measure pruned subtree `R ⊆ R₀` in `M` deciding every `xs i`. -/
theorem rnd_shrink_decide_fin {κ Dom e_I Φ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hDomM : Dom ∈ M)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M Dom (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ Dom, ∀ u ∈ apply Φ x, ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) :
    ∀ {m : ℕ} (xs : Fin m → ZFSet.{u}), (∀ i, xs i ∈ Dom) →
      ∀ R₀ ∈ M, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
        ∃ R ∈ M, rndIsPrunedTree R ∧ R ⊆ R₀ ∧ 0 < rndMeas R ∧
          ∀ i : Fin m,
            (∃ u ∈ apply Φ (xs i), (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I R) u) ∨
            (∀ u ∈ apply Φ (xs i), ¬ (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e_I R) u) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  intro m; induction m with
  | zero =>
    intro _ _ R₀ hR₀M hR₀Pr hR₀Pos
    exact ⟨R₀, hR₀M, hR₀Pr, fun _ h => h, hR₀Pos, fun i => Fin.elim0 i⟩
  | succ m ih =>
    intro xs hxs R₀ hR₀M hR₀Pr hR₀Pos
    obtain ⟨R₁, hR₁M, hR₁Pr, hR₁Sub, hR₁Pos, hR₁Dec⟩ :=
      ih (fun i => xs i.succ) (fun i => hxs i.succ) R₀ hR₀M hR₀Pr hR₀Pos
    have hp₁P : ZFSet.pair e_I R₁ ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e_I, he_IF, R₁, (TransitiveModel.mem_powersetIn hB).mpr ⟨hR₁M, hR₁Pr.1.1⟩, rfl,
       he_IInj, hCovI, hR₁Pr, hR₁Pos⟩
    by_cases hComp : ∃ u ∈ apply Φ (xs 0), poset.Compat (ZFSet.pair e_I R₁) u
    · obtain ⟨u, huΦ, huComp⟩ := hComp
      obtain ⟨e_u, T_u, rfl, hRanU⟩ := hΦSupp (xs 0) (hxs 0) u huΦ
      have huP : ZFSet.pair e_u T_u ∈ poset.P :=
        ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc (hxs 0))).2.1 huΦ
      obtain ⟨_, he_uF, _, hT_uP, hEq, he_uInj, _, hPrU, _⟩ := (mem_randomPoset_P hκM hωκ).mp huP
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have he_uM : e_u ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_uF).1
      have hT_uM : T_u ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT_uP).1
      have hPosInter : 0 < rndMeas (R₁ ∩ rndPullbackTree e_u e_I T_u) := by
        have hc := (randomPoset_compat_iff hκM hωκ hp₁P huP he_IF he_IInj
          (fun _ h => h) hRanU).mp huComp
        rwa [rndPullbackTree_self he_IInj hR₁Pr] at hc
      let S := R₁ ∩ rndPullbackTree e_u e_I T_u
      have hSTree : rndIsTree S :=
        rndIsTree_inter hR₁Pr.1 (rndPullbackTree_isPrunedTree he_uInj he_IInj hPrU).1
      have hSM : S ∈ M := TransitiveModel.inter_mem hR₁M (rndPullbackTree_mem he_uM he_IM hT_uM)
      let R := rndPrune S
      have hRM : R ∈ M := rndPrune_mem hSM
      have hRPr : rndIsPrunedTree R := rndPrune_isPrunedTree_of_pos hSTree hPosInter
      have hRPos : 0 < rndMeas R := (rndMeas_rndPrune hSTree).symm ▸ hPosInter
      have hRSub1 : R ⊆ R₁ := fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1
      have hRSubU : R ⊆ rndPullbackTree e_u e_I T_u :=
        fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2
      have hpP : ZFSet.pair e_I R ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
        ⟨e_I, he_IF, R, (TransitiveModel.mem_powersetIn hB).mpr ⟨hRM, hRPr.1.1⟩, rfl,
         he_IInj, hCovI, hRPr, hRPos⟩
      have hLe1 : poset.Le (ZFSet.pair e_I R) (ZFSet.pair e_I R₁) :=
        (randomPoset_le_iff hκM hωκ).mpr
          ⟨hpP, hp₁P, fun _ h => h, (rndPullbackTree_self he_IInj hR₁Pr).symm ▸ hRSub1⟩
      have hLeU : poset.Le (ZFSet.pair e_I R) (ZFSet.pair e_u T_u) :=
        (randomPoset_le_iff hκM hωκ).mpr ⟨hpP, huP, hRanU, hRSubU⟩
      refine ⟨R, hRM, hRPr, fun s hs => hR₁Sub (hRSub1 hs), hRPos, fun i => ?_⟩
      refine Fin.cases (Or.inl ⟨ZFSet.pair e_u T_u, huΦ, hLeU⟩) (fun j => ?_) i
      rcases hR₁Dec j with ⟨v, hvΦ, hvLe⟩ | hInc
      · exact Or.inl ⟨v, hvΦ, poset.le_trans hLe1 hvLe⟩
      · exact Or.inr fun v hvΦ ⟨w, hwP, hwR, hwv⟩ =>
          hInc v hvΦ ⟨w, hwP, poset.le_trans hwR hLe1, hwv⟩
    · push Not at hComp
      exact ⟨R₁, hR₁M, hR₁Pr, hR₁Sub, hR₁Pos, Fin.cases (Or.inr hComp) hR₁Dec⟩

/-- Eventual level-subset implies `rndMeas` monotonicity. -/
theorem rndMeas_le_of_eventually_level_sub {A B : ZFSet.{u}}
    (hB : rndIsTree B) {L₀ : ℕ}
    (hEv : ∀ L ≥ L₀, rndLevelSet A L ⊆ rndLevelSet B L) :
    rndMeas A ≤ rndMeas B := by
  refine le_rndMeas_iff.mpr fun n => ?_
  let L := max n L₀
  have h1 : rndMeas A ≤ rndDensity A L := rndMeas_le_density A L
  have h2 : rndDensity A L ≤ rndDensity B L := by
    unfold rndDensity
    exact div_le_div_of_nonneg_right
      (by exact_mod_cast Finset.card_le_card (hEv L (le_max_right _ _))) (by positivity)
  have h3 : rndDensity B L ≤ rndDensity B n := rndDensity_antitone hB (le_max_left _ _)
  linarith

end NullCodeAvoidance

end TopologyByExample.Forcing
