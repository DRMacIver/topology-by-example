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
public import TopologyByExample.Forcing.Preservation.PropertyK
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
import TopologyByExample.Forcing.Cardinals.AlephOne
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Random forcing has property (K)

Among conditions of measure at least `1 / (k + 1)` there are at most `k + 1` which are pairwise
incompatible. Therefore every sequence of `ω₁` conditions has an uncountable subsequence of pairwise
compatible conditions, and random forcing is ccc. Under GCH the poset for `ω₂` random reals has size
at most `ℵ₂`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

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

/-- A tree `T` has measure at least `1 / (k + 1)` if and only if the `n`-th level of the full binary
tree embeds in `k + 1` copies of the `n`-th level of `T`, for all `n`. -/
theorem le_rndMeas_iff_hasInjectionIn {T : ZFSet.{u}} (hT : T ∈ M) (k : ℕ) :
    (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T ↔ ∀ n ∈ ZFSet.omega.{u}, HasInjectionIn M (rndLevel n)
      (ZFSet.prod (insert (zfNat k) (zfNat k)) (T ∩ rndLevel n)) := by
  rw [le_rndMeas_iff, forall_mem_omega]
  refine forall_congr' fun n ↦ ?_
  rw [show insert (zfNat.{u} k) (zfNat k) = zfNat (k + 1) from rfl, rnd_level_inj_iff hT k n,
    rndDensity, div_le_div_iff₀ (by positivity) (by positivity), ← Nat.cast_le (α := ℝ)]
  push_cast
  constructor <;> intro h <;> linarith

/-- Random forcing has property (K). -/
theorem randomPoset_hasPropertyK {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) :
    HasPropertyKIn M (randomPoset M κ hκM hωκ) := by
  intro ρ hρ hρf
  have hO := aleph1In_mem (M := M)
  have hB := rndBinSeqs_mem (M := M)
  have hi := definable_hasInjectionIn (V := M)
  have hPM := (randomPoset M κ hκM hωκ).P_mem
  have hle := (randomPoset M κ hκM hωκ).le_mem
  have hP {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) := apply_mem_codomain hρf hξ
  -- the trees of uncountably many conditions have measure at least `1 / (k + 1)`
  obtain ⟨k, hk, hu⟩ := exists_uncountable_fibre (R := fun k ξ ↦ ∃ e ∈ funsIn M ZFSet.omega κ,
      ∃ T ∈ powersetIn M rndBinSeqs, apply ρ ξ = ZFSet.pair e T ∧ ∀ n ∈ ZFSet.omega,
        HasInjectionIn M (rndLevel n) (ZFSet.prod (insert k k) (T ∩ rndLevel n)))
    hO omega_mem not_isCountableIn_aleph1In isCountableIn_omega (by unfold rndLevel; zfdef [hi])
    fun ξ hξ ↦ by
      obtain ⟨e, he, T, hT, h, -, -, -, hpos⟩ := (mem_randomPoset_P hκM hωκ).mp (hP hξ)
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
      exact ⟨zfNat k, zfNat_mem_omega k, e, he, T, hT, h,
        (le_rndMeas_iff_hasInjectionIn ((mem_powersetIn hB).mp hT).1 k).mp hk.le⟩
  have hkM : k ∈ M := trans omega_mem hk
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  -- among `k + 2` of them two are compatible
  obtain ⟨A, hA, hAs, hAc, hAl⟩ := exists_uncountable_linked
    (R := fun ξ η ↦ (randomPoset M κ hκM hωκ).Compat (apply ρ ξ) (apply ρ η))
    (by unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) (fun _ _ h ↦ h.symm) (k + 1)
    (sep_mem_of_definable (by unfold rndLevel; zfdef [hi]) hO) hu fun S hS hSW ↦ by
      by_contra! hno
      let c := S.equivFinOfCardEq hS
      have hc (i : Fin (k + 2)) := ZFSet.mem_sep.mp (hSW _ (c.symm i).property)
      refine rnd_no_k_plus_2_antichain hκM hωκ k (fun i ↦ apply ρ (c.symm i))
        (fun i ↦ hP (hc i).1) (fun i ↦ ?_) fun i j hij ↦ hno _ (c.symm i).property _
          (c.symm j).property fun h ↦ hij (c.symm.injective (Subtype.ext h))
      obtain ⟨e, -, T, hT, h, hm⟩ := (hc i).2
      exact ⟨e, T, h, (le_rndMeas_iff_hasInjectionIn ((mem_powersetIn hB).mp hT).1 k).mpr hm⟩
  refine ⟨A, hA, fun ξ hξ ↦ (ZFSet.mem_sep.mp (hAs hξ)).1, hAc, fun ξ hξ η hη ↦ ?_⟩
  by_cases he : ξ = η
  · subst he
    exact .refl (hP (ZFSet.mem_sep.mp (hAs hξ)).1)
  · exact hAl ξ hξ η hη he

/-- Random forcing has the countable chain condition. -/
theorem randomPoset_hasCCC {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) :
    HasCCC M (randomPoset M κ hκM hωκ) :=
  (randomPoset_hasPropertyK hκM hωκ).hasCCC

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
