/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Random forcing has the countable chain condition

Among conditions of measure at least `1 / (k + 1)` there are at most `k + 1` which are pairwise
incompatible, so random forcing satisfies the ccc. Under GCH the poset for `ω₂` random reals has
size at most `ℵ₂`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Finite Bonferroni/inclusion-exclusion cardinality inequality for a finite family of finsets. -/
private theorem rnd_finset_bonferroni {α ι : Type*} [DecidableEq α] [DecidableEq ι]
    (I : Finset ι) (B : ι → Finset α) :
    ∑ i ∈ I, (B i).card ≤ (I.biUnion B).card +
      ∑ i ∈ I, ∑ j ∈ I.erase i, (B i ∩ B j).card := by
  induction I using Finset.induction_on with
  | empty => simp only [Finset.sum_empty, Finset.biUnion_empty, Finset.card_empty,
      Finset.notMem_empty, not_false_eq_true, Finset.erase_eq_of_notMem, Finset.sum_const_zero,
      add_zero, Std.le_refl]
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.biUnion_insert, Finset.sum_insert ha, Finset.erase_insert ha]
    have hUnion : (B a).card + (s.biUnion B).card =
        (B a ∪ s.biUnion B).card + (B a ∩ s.biUnion B).card :=
      (Finset.card_union_add_card_inter (B a) (s.biUnion B)).symm
    have hInter : (B a ∩ s.biUnion B).card ≤ ∑ j ∈ s, (B a ∩ B j).card := by
      have hEq : B a ∩ s.biUnion B = s.biUnion fun j => B a ∩ B j := Finset.inter_biUnion _ _ _
      rw [hEq]; exact Finset.card_biUnion_le
    have hTail : ∑ i ∈ s, ∑ j ∈ s.erase i, (B i ∩ B j).card ≤
        ∑ i ∈ s, ∑ j ∈ (insert a s).erase i, (B i ∩ B j).card := by
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum_of_subset ?_
      intro j hj
      exact Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hj).1,
        Finset.mem_insert_of_mem (Finset.mem_erase.mp hj).2⟩
    omega

/-- No `k + 2` pairwise incompatible conditions in `randomPoset` can all have
measure `≥ 1/(k+1)`. -/
theorem rnd_no_k_plus_2_antichain {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (k : ℕ) (p : Fin (k + 2) → ZFSet.{u})
    (hpP : ∀ i, p i ∈ (randomPoset M κ hκM hωκ).P)
    (hpMeas : ∀ i, ∃ e T, p i = ZFSet.pair e T ∧ (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T)
    (hpIncompat : ∀ i j, i ≠ j → ¬ (randomPoset M κ hκM hωκ).Compat (p i) (p j)) : False := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let eOf (i : Fin (k + 2)) : ZFSet.{u} := Classical.choose (hpMeas i)
  let TOf (i : Fin (k + 2)) : ZFSet.{u} := Classical.choose (Classical.choose_spec (hpMeas i))
  have hpEq : ∀ i, p i = ZFSet.pair (eOf i) (TOf i) :=
    fun i => (Classical.choose_spec (Classical.choose_spec (hpMeas i))).1
  have hTMeas : ∀ i, (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas (TOf i) :=
    fun i => (Classical.choose_spec (Classical.choose_spec (hpMeas i))).2
  have hProps : ∀ i, eOf i ∈ M ∧ IsInjection ZFSet.omega.{u} κ (eOf i) ∧
      ZFSet.omega.{u} ⊆ ran (eOf i) ∧ rndIsPrunedTree (TOf i) := fun i => by
    obtain ⟨e', heF, T', _, hEq, heInj, hCov, hPr, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hpP i)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hpEq i).symm.trans hEq)
    exact ⟨((TransitiveModel.mem_funsIn hW hκM).mp heF).1, heInj, hCov, hPr⟩
  -- Merge the finitely many countable supports `ran (eOf i)` into a single `e : ω ↪ κ`.
  have hMerge : ∀ (s : Finset (Fin (k + 2))), s.Nonempty →
      ∃ U ∈ M, ZFSet.omega.{u} ⊆ U ∧ U ⊆ κ ∧ IsCountableIn M U ∧
        ∀ i ∈ s, ran (eOf i) ⊆ U := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro h; exact (Finset.not_nonempty_empty h).elim
    | insert a s ha ih =>
      intro _
      have hRanAM : ran (eOf a) ∈ M := ran_mem (hProps a).1
      have hRanACnt : IsCountableIn M (ran (eOf a)) := by
        refine isCountableIn_of_hasSurjectionIn hRanAM hW ⟨eOf a, (hProps a).1,
          ⟨fun pr hpr => by
            obtain ⟨idx, hidx, y, _, rfl⟩ := ZFSet.mem_prod.mp ((hProps a).2.1.1.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hidx, mem_ran.mpr ⟨idx, hpr⟩⟩,
           (hProps a).2.1.1.2⟩, fun y hy => ?_⟩ isCountableIn_omega
        obtain ⟨idx, hiy⟩ := mem_ran.mp hy
        exact ⟨idx, (ZFSet.pair_mem_prod.mp ((hProps a).2.1.1.1 hiy)).1, hiy⟩
      have hRanAκ : ran (eOf a) ⊆ κ := fun x hx => by
        obtain ⟨idx, hix⟩ := mem_ran.mp hx
        exact (ZFSet.pair_mem_prod.mp ((hProps a).2.1.1.1 hix)).2
      by_cases hs : s.Nonempty
      · obtain ⟨U', hU'M, hωU', hU'κ, hU'Cnt, hCov'⟩ := ih hs
        refine ⟨ran (eOf a) ∪ U', TransitiveModel.union_mem hRanAM hU'M,
          fun x hx => ZFSet.mem_union.mpr (Or.inr (hωU' hx)),
          fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hRanAκ h) (fun h => hU'κ h),
          isCountableIn_union hRanAM hU'M hRanACnt hU'Cnt, fun i hi => ?_⟩
        rcases Finset.mem_insert.mp hi with rfl | his
        · exact fun _ h => ZFSet.mem_union.mpr (Or.inl h)
        · exact fun _ h => ZFSet.mem_union.mpr (Or.inr (hCov' i his h))
      · rw [Finset.not_nonempty_iff_eq_empty] at hs
        subst hs
        refine ⟨ran (eOf a), hRanAM, (hProps a).2.2.1, hRanAκ, hRanACnt, fun i hi => ?_⟩
        rw [Finset.mem_singleton.mp hi]
  obtain ⟨U, hUM, hωU, hUκ, hUCnt, hUCov⟩ :=
    hMerge Finset.univ ⟨⟨0, by omega⟩, Finset.mem_univ _⟩
  obtain ⟨e, heFuns, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM hωU hUκ hUCnt
  let S : Fin (k + 2) → ZFSet.{u} := fun i => rndPullbackTree (eOf i) e (TOf i)
  have hSRan : ∀ i, ran (eOf i) ⊆ ran e := fun i => hRanE ▸ hUCov i (Finset.mem_univ i)
  have hSMeas : ∀ i, (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas (S i) := fun i => by
    rw [rndMeas_rndPullbackTree (hProps i).2.1 heInj (hSRan i) (hProps i).2.2.2]
    exact hTMeas i
  have hSTree : ∀ i, rndIsTree (S i) :=
    fun i => (rndPullbackTree_isPrunedTree (hProps i).2.1 heInj (hProps i).2.2.2).1
  have hInterZero : ∀ i j, i ≠ j → rndMeas (S i ∩ S j) = 0 := fun i j hij => by
    have hNotPos : ¬ 0 < rndMeas (S i ∩ S j) := fun hPos =>
      hpIncompat i j hij ((hpEq i).symm ▸ (hpEq j).symm ▸
        (randomPoset_compat_iff hκM hωκ (hpEq i ▸ hpP i) (hpEq j ▸ hpP j)
          heFuns heInj (hSRan i) (hSRan j)).mpr hPos)
    exact le_antisymm (not_lt.mp hNotPos) (le_rndMeas_iff.mpr fun n => rndDensity_nonneg _ n)
  let ε : ℝ := 1 / (((k : ℝ) + 2) ^ 2 * ((k : ℝ) + 1))
  have hεPos : 0 < ε := by positivity
  have hSmall : ∀ p : Fin (k + 2) × Fin (k + 2), p.1 ≠ p.2 →
      ∃ N : ℕ, rndDensity (S p.1 ∩ S p.2) N < ε := fun p hp =>
    exists_rndDensity_lt (by rw [hInterZero p.1 p.2 hp]; exact hεPos)
  let nOf (p : Fin (k + 2) × Fin (k + 2)) : ℕ :=
    if h : p.1 ≠ p.2 then Classical.choose (hSmall p h) else 0
  let N : ℕ := Finset.univ.sup nOf
  have hPairLt : ∀ i j : Fin (k + 2), i ≠ j → rndDensity (S i ∩ S j) N < ε := fun i j hij => by
    have hTreeInter : rndIsTree (S i ∩ S j) :=
      ⟨fun s hs => (hSTree i).1 (ZFSet.mem_inter.mp hs).1,
       fun s hs m hm hSub => ZFSet.mem_inter.mpr
         ⟨(hSTree i).2 s (ZFSet.mem_inter.mp hs).1 m hm hSub,
          (hSTree j).2 s (ZFSet.mem_inter.mp hs).2 m hm hSub⟩⟩
    have hLe : nOf (i, j) ≤ N := Finset.le_sup (Finset.mem_univ (i, j))
    have hEq : nOf (i, j) = Classical.choose (hSmall (i, j) hij) := by
      dsimp only [nOf]
      split_ifs
      rfl
    exact lt_of_le_of_lt (rndDensity_antitone hTreeInter (hEq ▸ hLe))
      (Classical.choose_spec (hSmall (i, j) hij))
  let B : Fin (k + 2) → Finset (Fin N → Bool) := fun i => rndLevelSet (S i) N
  have hBonf := rnd_finset_bonferroni Finset.univ B
  have hBiInter : ∀ i j, B i ∩ B j = rndLevelSet (S i ∩ S j) N := fun i j => by
    ext v; simp only [B, Finset.mem_inter, mem_rndLevelSet, ZFSet.mem_inter]
  have hUnionLe : (Finset.univ.biUnion B).card ≤ 2 ^ N := by
    calc (Finset.univ.biUnion B).card
        ≤ (Finset.univ : Finset (Fin N → Bool)).card := Finset.card_le_card (Finset.subset_univ _)
      _ = 2 ^ N := by simp only [Finset.card_univ, Fintype.card_pi, Fintype.card_bool,
          Finset.prod_const, Fintype.card_fin]
  have hRealBonf : ∑ i : Fin (k + 2), rndDensity (S i) N ≤
      1 + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, rndDensity (S i ∩ S j) N := by
    have h2Pos : (0 : ℝ) < (2 : ℝ) ^ N := by positivity
    have hNat : ∑ i : Fin (k + 2), (B i).card ≤
        2 ^ N + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
          (rndLevelSet (S i ∩ S j) N).card := by
      calc ∑ i : Fin (k + 2), (B i).card
          ≤ (Finset.univ.biUnion B).card +
              ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, (B i ∩ B j).card := hBonf
        _ = (Finset.univ.biUnion B).card +
              ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
                (rndLevelSet (S i ∩ S j) N).card := by simp only [hBiInter]
        _ ≤ 2 ^ N + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
              (rndLevelSet (S i ∩ S j) N).card := by omega
    have hCast : (∑ i : Fin (k + 2), ((B i).card : ℝ)) ≤
        (2 : ℝ) ^ N + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
          (((rndLevelSet (S i ∩ S j) N).card : ℝ)) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hNat
      push_cast at hC
      exact hC
    have hDiv := div_le_div_of_nonneg_right hCast h2Pos.le
    rw [Finset.sum_div, add_div, Finset.sum_div] at hDiv
    have h1 : (2 : ℝ) ^ N / (2 : ℝ) ^ N = 1 := div_self (ne_of_gt h2Pos)
    rw [h1] at hDiv
    simpa only [rndDensity, B, Finset.sum_div] using hDiv
  have hLHS : ((k : ℝ) + 2) / ((k : ℝ) + 1) ≤ ∑ i : Fin (k + 2), rndDensity (S i) N := by
    calc ((k : ℝ) + 2) / ((k : ℝ) + 1)
        = ∑ _i : Fin (k + 2), (1 : ℝ) / ((k : ℝ) + 1) := by
          rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul]; push_cast; ring
      _ ≤ ∑ i : Fin (k + 2), rndDensity (S i) N :=
          Finset.sum_le_sum fun i _ => le_trans (hSMeas i) (rndMeas_le_density (S i) N)
  have hRHS : ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, rndDensity (S i ∩ S j) N <
      1 / ((k : ℝ) + 2) := by
    have hStrict : ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, rndDensity (S i ∩ S j) N <
        ∑ i : Fin (k + 2), ∑ _j ∈ Finset.univ.erase i, ε := by
      refine Finset.sum_lt_sum_of_nonempty ⟨⟨0, by omega⟩, Finset.mem_univ _⟩ fun i _ => ?_
      have hEraseNe : (Finset.univ.erase i).Nonempty := by
        by_cases hi : i.val = 0
        · exact ⟨⟨1, by omega⟩, Finset.mem_erase.mpr
            ⟨fun h => by have hv := congrArg Fin.val h; exact absurd (hv.trans hi) (by simp),
              Finset.mem_univ _⟩⟩
        · exact ⟨⟨0, by omega⟩, Finset.mem_erase.mpr
            ⟨fun h => hi (congrArg Fin.val h).symm, Finset.mem_univ _⟩⟩
      exact Finset.sum_lt_sum_of_nonempty hEraseNe fun j hj =>
        hPairLt i j (Ne.symm (Finset.mem_erase.mp hj).1)
    have hEval : (∑ i : Fin (k + 2), ∑ _j ∈ Finset.univ.erase i, ε) = 1 / ((k : ℝ) + 2) := by
      simp only [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_fin,
        nsmul_eq_mul, ε]
      have hk1 : ((k : ℝ) + 1) ≠ 0 := by positivity
      have hk2 : ((k : ℝ) + 2) ≠ 0 := by positivity
      push_cast; field_simp
    exact hEval ▸ hStrict
  have hGap : (1 : ℝ) + 1 / ((k : ℝ) + 2) < ((k : ℝ) + 2) / ((k : ℝ) + 1) := by
    have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
    have hk2 : (0 : ℝ) < (k : ℝ) + 2 := by positivity
    have hDiff : ((k : ℝ) + 2) / ((k : ℝ) + 1) - (1 + 1 / ((k : ℝ) + 2)) =
        1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by field_simp; ring
    have hPos : (0 : ℝ) < 1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by positivity
    linarith
  linarith

/-- Level-`k` lower-measure predicate for a condition `p = (e, T)` in `randomPoset M κ`. -/
def rndHasK (M : Set ZFSet.{u}) [TransitiveModel M] (κ p k : ZFSet.{u}) : Prop :=
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} WSet)
  ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
    ∀ n ∈ ZFSet.omega.{u}, ∃ f ∈ FSet,
      (∀ pr ∈ f, ∃ s ∈ rndBinSeqs, ∃ y ∈ WSet, pr = ZFSet.pair s y ∧ dom s = n ∧
        ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
      (∀ s ∈ rndBinSeqs, dom s = n → ∃ y ∈ WSet, ZFSet.pair s y ∈ f) ∧
      (∀ s ∈ rndBinSeqs, ∀ y₁ ∈ WSet, ∀ y₂ ∈ WSet,
        ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
      (∀ s₁ ∈ rndBinSeqs, ∀ s₂ ∈ rndBinSeqs, ∀ y ∈ WSet,
        ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)

/-- Decompose a set `A ∈ M` of conditions into the countable family of level-`k` slices
`{ p ∈ A | rndHasK M κ p k }` inside `M`. -/
theorem rnd_ccc_slice_family {κ A : ZFSet.{u}} (hκM : κ ∈ M) (hAM : A ∈ M) :
    let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
      (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
      (TransitiveModel.powersetIn M A)
    Fam ∈ M ∧ IsCountableIn M Fam ∧
      ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun p => rndHasK M κ p k) A ∈ Fam := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} WSet)
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hWSetM)
  have hSliceM : ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun p => rndHasK M κ p k) A ∈ M := by
    intro k hkW
    have hkM := TransitiveModel.trans hW hkW
    let sh : ℕ → ℕ := fun i => match i with | 0 => 9 | 1 => 0 | 2 => 5 | 3 => 6 | 4 => 7 | _ => 8
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∀ n ∈ ρ 3, ∃ f ∈ ρ 6,
            (∀ pr ∈ f, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = n ∧
              ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ ρ 7 ∨ a = ρ 7) ∧ dom t = n) ∧
            (∀ s ∈ ρ 4, dom s = n → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ f) ∧
            (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
              ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_hasK.reindex sh)))
    have hD1 := hRaw.toDefinable1 (M := M) [ESet, TSet, ZFSet.omega.{u}, rndBinSeqs, WSet, FSet, k]
      (by simp [hESetM, hTSetM, hW, hB, hWSetM, hFSetM, hkM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [rndHasK, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) hAM
  let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
    (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
    (TransitiveModel.powersetIn M A)
  have hPowAM : TransitiveModel.powersetIn M A ∈ M := TransitiveModel.powersetIn_mem hAM
  have hFamM : Fam ∈ M := by
    let sh : ℕ → ℕ := fun i => match i with | 0 => 3 | 1 => 0 | 2 => 7 | 3 => 8 | 4 => 9 | _ => 10
    have hHasKAt : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        ∃ e ∈ τ 3, ∃ T ∈ τ 4, τ 0 = ZFSet.pair e T ∧
          ∀ n ∈ τ 5, ∃ f ∈ τ 8,
            (∀ pr ∈ f, ∃ s ∈ τ 6, ∃ y ∈ τ 7, pr = ZFSet.pair s y ∧ dom s = n ∧
              ∃ a ∈ τ 5, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ τ 1 ∨ a = τ 1) ∧ dom t = n) ∧
            (∀ s ∈ τ 6, dom s = n → ∃ y ∈ τ 7, ZFSet.pair s y ∈ f) ∧
            (∀ s ∈ τ 6, ∀ y₁ ∈ τ 7, ∀ y₂ ∈ τ 7,
              ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ τ 6, ∀ s₂ ∈ τ 6, ∀ y ∈ τ 7,
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
      PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_hasK.reindex sh)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 3,
          (∀ p ∈ ρ 0, ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, p = ZFSet.pair e T ∧
            ∀ n ∈ ρ 3, ∃ f ∈ ρ 6,
              (∀ pr ∈ f, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = n ∧
                ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
              (∀ s ∈ ρ 4, dom s = n → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ f) ∧
              (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
                ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
              (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
                ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) ∧
          (∀ p ∈ ρ 7, (∃ e ∈ ρ 1, ∃ T ∈ ρ 2, p = ZFSet.pair e T ∧
            ∀ n ∈ ρ 3, ∃ f ∈ ρ 6,
              (∀ pr ∈ f, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = n ∧
                ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
              (∀ s ∈ ρ 4, dom s = n → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ f) ∧
              (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
                ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
              (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
                ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) → p ∈ ρ 0)) :=
      PureDelta0.bex 3 ((PureDelta0.ball 1 hHasKAt).and
        (PureDelta0.ball 8 (hHasKAt.imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ESet, TSet, ZFSet.omega.{u}, rndBinSeqs, WSet, FSet, A]
      (by simp [hESetM, hTSetM, hW, hB, hWSetM, hFSetM, hAM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [rndHasK, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) hPowAM
  have hSkMem : ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun p => rndHasK M κ p k) A ∈ Fam := fun k hk =>
    ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn hAM).mpr ⟨hSliceM k hk, ZFSet.sep_subset⟩,
        k, hk, fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hpA hpK => ZFSet.mem_sep.mpr ⟨hpA, hpK⟩⟩
  have hFamCnt : IsCountableIn M Fam := by
    let sur := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ S ∈ Fam, pr = ZFSet.pair k S ∧
      (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
      (ZFSet.prod ZFSet.omega.{u} Fam)
    have hSurM : sur ∈ M := by
      let sh : ℕ → ℕ := fun i =>
        match i with | 0 => 4 | 1 => 0 | 2 => 6 | 3 => 10 | 4 => 11 | _ => 12
      have hHasKAt : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
          ∃ e ∈ τ 6, ∃ T ∈ τ 7, τ 0 = ZFSet.pair e T ∧
            ∀ n ∈ τ 4, ∃ f ∈ τ 10,
              (∀ pr ∈ f, ∃ s ∈ τ 8, ∃ y ∈ τ 9, pr = ZFSet.pair s y ∧ dom s = n ∧
                ∃ a ∈ τ 4, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ τ 2 ∨ a = τ 2) ∧ dom t = n) ∧
              (∀ s ∈ τ 8, dom s = n → ∃ y ∈ τ 9, ZFSet.pair s y ∈ f) ∧
              (∀ s ∈ τ 8, ∀ y₁ ∈ τ 9, ∀ y₂ ∈ τ 9,
                ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
              (∀ s₁ ∈ τ 8, ∀ s₂ ∈ τ 8, ∀ y ∈ τ 9,
                ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
        PureDelta0.bex 6 (PureDelta0.bex 8
          ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_hasK.reindex sh)))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair k S ∧
            (∀ p ∈ S, ∃ e ∈ ρ 3, ∃ T ∈ ρ 4, p = ZFSet.pair e T ∧
              ∀ n ∈ ρ 1, ∃ f ∈ ρ 7,
                (∀ pr ∈ f, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, pr = ZFSet.pair s y ∧ dom s = n ∧
                  ∃ a ∈ ρ 1, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
                (∀ s ∈ ρ 5, dom s = n → ∃ y ∈ ρ 6, ZFSet.pair s y ∈ f) ∧
                (∀ s ∈ ρ 5, ∀ y₁ ∈ ρ 6, ∀ y₂ ∈ ρ 6,
                  ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
                (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ ρ 6,
                  ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) ∧
            (∀ p ∈ ρ 8, (∃ e ∈ ρ 3, ∃ T ∈ ρ 4, p = ZFSet.pair e T ∧
              ∀ n ∈ ρ 1, ∃ f ∈ ρ 7,
                (∀ pr ∈ f, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, pr = ZFSet.pair s y ∧ dom s = n ∧
                  ∃ a ∈ ρ 1, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
                (∀ s ∈ ρ 5, dom s = n → ∃ y ∈ ρ 6, ZFSet.pair s y ∈ f) ∧
                (∀ s ∈ ρ 5, ∀ y₁ ∈ ρ 6, ∀ y₂ ∈ ρ 6,
                  ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
                (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ ρ 6,
                  ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) → p ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 hHasKAt).and
            (PureDelta0.ball 10 (hHasKAt.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega.{u}, Fam, ESet, TSet, rndBinSeqs, WSet, FSet, A]
        (by simp [hW, hFamM, hESetM, hTSetM, hB, hWSetM, hFSetM, hAM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [rndHasK, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]; rfl) (TransitiveModel.prod_mem hW hFamM)
    refine isCountableIn_of_hasSurjectionIn hFamM hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun k hk => ?_⟩, fun S hSF => ?_⟩ isCountableIn_omega
    · let Sk := ZFSet.sep (fun p => rndHasK M κ p k) A
      have hSkFam : Sk ∈ Fam := hSkMem k hk
      refine ⟨Sk, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hSkFam⟩, k, hk, Sk, hSkFam, rfl,
        fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hpA hpK => ZFSet.mem_sep.mpr ⟨hpA, hpK⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, k', _, S'', hS''F, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hS''Sub := ((TransitiveModel.mem_powersetIn hAM).mp (ZFSet.mem_sep.mp hS''F).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hS''Sub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, k, hk, h1, h2⟩ := ZFSet.mem_sep.mp hSF
      exact ⟨k, hk, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hSF⟩, k, hk, S, hSF, rfl, h1, h2⟩⟩
  exact ⟨hFamM, hFamCnt, hSkMem⟩

/-- Random-real forcing has the countable chain condition (ccc) in `M`: for any `κ ∈ M` with `ω ⊆
κ`, every antichain in `randomPoset M κ` is countable in `M`. -/
theorem randomPoset_hasCCC {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) :
    HasCCC M (randomPoset M κ hκM hωκ) := by
  intro A hAM hAnti
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
    (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
    (TransitiveModel.powersetIn M A)
  obtain ⟨hFamM, hFamCnt, hSkMem⟩ := rnd_ccc_slice_family (M := M) hκM hAM
  -- Every slice `S ∈ Fam` has `< k + 2` elements, hence is countable in `M`.
  have hEachCnt : ∀ S ∈ Fam, IsCountableIn M S := by
    intro S hSF
    obtain ⟨hSPow, kW, hkW, hS1, _⟩ := ZFSet.mem_sep.mp hSF
    obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn hAM).mp hSPow
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    obtain ⟨θ, hθM, hθOrd, b, hbM, hbBij⟩ := exists_hasBijectionIn_ordinal hSM
    have hNotSub : ¬ (zfNat.{u} (k + 2) ⊆ θ) := by
      intro hSub
      let p : Fin (k + 2) → ZFSet.{u} := fun i => apply b (zfNat.{u} i.val)
      have hpS : ∀ i, p i ∈ S := fun i =>
        apply_mem_codomain hbBij.1.1 (hSub (zfNat_mem_iff.mpr i.isLt))
      have hpP : ∀ i, p i ∈ (randomPoset M κ hκM hωκ).P := fun i => hAnti.1 (hSSub (hpS i))
      have hpMeas : ∀ i, ∃ e T, p i = ZFSet.pair e T ∧ (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T := by
        intro i
        obtain ⟨e, _, T, hTT, hEq, hAll⟩ := hS1 (p i) (hpS i)
        obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
        refine ⟨e, T, hEq, le_rndMeas_iff.mpr fun n => ?_⟩
        have hInjN : HasInjectionIn M (rndLevel (zfNat.{u} n))
            (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) := by
          obtain ⟨f, hfPow, hC1, hC2, hC3, hC4⟩ := hAll (zfNat n) (zfNat_mem_omega n)
          obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn
            (TransitiveModel.prod_mem hB hWSetM)).mp hfPow
          refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun s hs => ?_⟩, fun s₁ _ s₂ _ y _ h1 h2 => ?_⟩
          · obtain ⟨s, hsB, y, _, rfl, hDomS, a, _, t, htT, rfl, hak, hDomT⟩ := hC1 pr hpr
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩,
              ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hak.symm,
                ZFSet.mem_inter.mpr ⟨htT, ZFSet.mem_sep.mpr ⟨hTSub htT, hDomT⟩⟩⟩⟩
          · obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hs
            obtain ⟨y, hyW, hsy⟩ := hC2 s hsB hDomS
            refine ⟨y, hsy, fun y' hy' => ?_⟩
            obtain ⟨_, _, y'', hy''W, hp, _⟩ := hC1 _ hy'
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
            exact hC3 s hsB y' hy''W y hyW hy' hsy
          · obtain ⟨s₁', hs₁'B, y', hy'W, hp1, _⟩ := hC1 _ h1
            obtain ⟨s₂', hs₂'B, _, _, hp2, _⟩ := hC1 _ h2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
            exact hC4 s₁ hs₁'B s₂ hs₂'B y hy'W h1 h2
        have hCard := (rnd_level_inj_iff (M := M) hTM k n).mp hInjN
        unfold rndDensity
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have hR : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
          exact_mod_cast hCard
        push_cast at hR; linarith
      have hpInc : ∀ i j, i ≠ j → ¬ (randomPoset M κ hκM hωκ).Compat (p i) (p j) := by
        intro i j hij
        refine hAnti.2 (p i) (hSSub (hpS i)) (p j) (hSSub (hpS j))
          fun hEq => hij (Fin.ext (zfNat_injective ?_))
        exact hbBij.1.apply_inj (hSub (zfNat_mem_iff.mpr i.isLt))
          (hSub (zfNat_mem_iff.mpr j.isLt)) hEq
      exact rnd_no_k_plus_2_antichain hκM hωκ k p hpP hpMeas hpInc
    have hθMem : θ ∈ zfNat.{u} (k + 2) := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hθOrd (isOrdinal_zfNat (k + 2)) with h | rfl | h
      · exact h
      · exact (hNotSub fun _ hx => hx).elim
      · exact (hNotSub fun x hx => hθOrd.isTransitive _ h hx).elim
    have hθSubW : θ ⊆ ZFSet.omega.{u} := fun x hx =>
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 2))
        ((isOrdinal_zfNat (k + 2)).isTransitive _ hθMem hx)
    obtain ⟨bInv, hbInvM, hbInvBij⟩ := hasBijectionIn_symm hθM hSM ⟨b, hbM, hbBij⟩
    exact hasInjectionIn_trans hSM hθM hW ⟨bInv, hbInvM, hbInvBij.1⟩
      (hasInjectionIn_of_subset hθM hθSubW)
  -- Finally `A ⊆ ⋃₀ Fam`, so `A` is countable in `M`.
  refine isCountableIn_of_subset hAM (TransitiveModel.sUnion_mem hFamM) (fun p hpA => ?_)
    (isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt hEachCnt)
  obtain ⟨e, heF, T, hTT, rfl, _, _, _, hPos⟩ := (mem_randomPoset_P hκM hωκ).mp (hAnti.1 hpA)
  obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
  obtain ⟨k, hkW, hkAll⟩ := (rnd_posMeas_iff_delta0 hTM hTSub).mp hPos
  exact ZFSet.mem_sUnion.mpr
    ⟨ZFSet.sep (fun q => rndHasK M κ q k) A, hSkMem k hkW,
      ZFSet.mem_sep.mpr ⟨hpA, e, heF, T, hTT, rfl, hkAll⟩⟩

/-- Under `GCHIn M`, `randomPoset M (aleph2In M)` has size `≤ ℵ₂` in `M`. -/
theorem randomPoset_P_inj_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M
      (randomPoset M (aleph2In M) aleph2In_mem (omega_subset_alephNatIn 2)).P (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} (aleph2In M)
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hEM : ESet ∈ M := TransitiveModel.funsIn_mem hW h2M
  have hTM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hETo2 : HasInjectionIn M ESet (aleph2In M) := hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH
  have hTToW : HasInjectionIn M TSet (TransitiveModel.powersetIn M ZFSet.omega.{u}) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn hB hW isCountableIn_rndBinSeqs
  have hTTo1 : HasInjectionIn M TSet (aleph1In M) :=
    hasInjectionIn_trans hTM (TransitiveModel.powersetIn_mem hW) h1M hTToW (gchIn_implies_chIn hGCH)
  have hTTo2 : HasInjectionIn M TSet (aleph2In M) :=
    hasInjectionIn_trans hTM h1M h2M hTTo1
      (hasInjectionIn_of_subset h1M (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  have hProdTo2 : HasInjectionIn M (ZFSet.prod ESet TSet) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hEM hTM)
      (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map hEM hTM h2M h2M hETo2 hTTo2)
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hPSub : (randomPoset M (aleph2In M) h2M (omega_subset_alephNatIn 2)).P ⊆
      ZFSet.prod ESet TSet := by
    change rndPosetP M (aleph2In M) ⊆ ZFSet.prod ESet TSet
    unfold rndPosetP; exact ZFSet.sep_subset
  exact hasInjectionIn_trans (randomPoset M (aleph2In M) h2M (omega_subset_alephNatIn 2)).P_mem
    (TransitiveModel.prod_mem hEM hTM) h2M
    (hasInjectionIn_of_subset (randomPoset M (aleph2In M) h2M (omega_subset_alephNatIn 2)).P_mem
      hPSub) hProdTo2

end RandomForcingTrees

end TopologyByExample.Forcing
