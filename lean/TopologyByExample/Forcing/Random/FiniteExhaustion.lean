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
public import TopologyByExample.Forcing.Random.MeasureAlgebra
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Finite families which nearly exhaust a dense set

For a dense set of conditions on a fixed support, finitely many pairwise incompatible members
cover the whole space up to a small measure.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

/-! ### Finite Pairwise-Incompatible Exhaustion on a Fixed Support `e_I` -/

/-- If `e_I : ω ↪ κ` (`ω ⊆ ran e_I`) and `S ∈ M` is a subset of `{ (e_I, R) ∈ (randomPoset M κ).P
}` that is dense among all conditions on `e_I` (every positive-measure pruned tree `R₀ ∈ M` has a
positive-measure pruned subtree `R ⊆ R₀` with `(e_I, R) ∈ S`), then for every `δ > 0` there is a
finite pairwise-incompatible family `R : Fin j → ZFSet` of pruned trees in `M` with `(e_I, R i) ∈
S` and `1 - δ < rndMeas (rndFinUnion R)`. -/
theorem rnd_exhaustion_on_eI {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ e_I S : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (_hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hSM : S ∈ M) (hSSub : S ⊆ (randomPoset M κ hκM hωκ).P)
    (hSOnE : ∀ p ∈ S, ∃ R, p = ZFSet.pair e_I R)
    (hSDense : ∀ R₀ ∈ M, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
      ∃ R ∈ M, rndIsPrunedTree R ∧ R ⊆ R₀ ∧ 0 < rndMeas R ∧ ZFSet.pair e_I R ∈ S)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ (j : ℕ) (R : Fin j → ZFSet.{u}),
      (∀ i, R i ∈ M) ∧ (∀ i, rndIsPrunedTree (R i)) ∧
      (∀ i, ZFSet.pair e_I (R i) ∈ S) ∧
      (∀ a b, a ≠ b → rndMeas (R a ∩ R b) = 0) ∧
      1 - δ < rndMeas (rndFinUnion R) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  -- Take a maximal antichain `A ⊆ S` in `poset`; `A` is countable in `M`.
  obtain ⟨A, hAAnti, hASub, hAMax⟩ := exists_max_antichain_in_subset poset hSM hSSub
  obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAAnti
  have hACnt : IsCountableIn M A := randomPoset_hasCCC hκM hωκ A hAM hAnti
  -- `A` is nonempty (since `rndBinSeqs` has measure 1).
  obtain ⟨R₀, hR₀M, _, _, _, hp₀S⟩ :=
    hSDense rndBinSeqs hB rndBinSeqs_isPrunedTree (by rw [rndMeas_rndBinSeqs]; norm_num)
  obtain ⟨q₀, hq₀A, _⟩ := hAMax _ hp₀S
  obtain ⟨enum, hEnumM, hEnumFunc, hEnumSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hAM hW hq₀A hACnt
  -- Build the increasing union sequence `U : ω → 𝒫(rndBinSeqs)` with
  -- `U(j) = ⋃_{i < j} snd(enum(i))`.
  let U := ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u},
      ∃ V ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, pr = ZFSet.pair j V ∧
      (∀ s ∈ V, ∃ i ∈ j, ∃ p ∈ A, ZFSet.pair i p ∈ enum ∧
        ∃ R ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, p = ZFSet.pair e_I R ∧ s ∈ R) ∧
      (∀ i ∈ j, ∀ p ∈ A, ZFSet.pair i p ∈ enum →
        ∀ R ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, p = ZFSet.pair e_I R → ∀ s ∈ R, s ∈ V))
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j ∈ ρ 1, ∃ V ∈ ρ 2, ρ 0 = ZFSet.pair j V ∧
          (∀ s ∈ V, ∃ i ∈ j, ∃ p ∈ ρ 3, ZFSet.pair i p ∈ ρ 4 ∧ ∃ R ∈ ρ 2,
            p = ZFSet.pair (ρ 5) R ∧ s ∈ R) ∧
          (∀ i ∈ j, ∀ p ∈ ρ 3, ZFSet.pair i p ∈ ρ 4 → ∀ R ∈ ρ 2,
            p = ZFSet.pair (ρ 5) R → ∀ s ∈ R, s ∈ V)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
          (PureDelta0.bex 7 ((PureDelta0.isPair 11 0 1).and (PureDelta0.mem 3 0))))))).and
         (PureDelta0.ball 1 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 8).imp
           (PureDelta0.ball 6 ((PureDelta0.isPair 10 0 1).imp
             (PureDelta0.ball 0 (PureDelta0.mem 0 4))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn M rndBinSeqs.{u}, A, enum, e_I]
      (by simp [hW, hPowBM, hAM, hEnumM, he_IM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hW hPowBM)
  -- Define the concrete `R_i` for each `i : ℕ`.
  have hRSpec : ∀ i : ℕ, ∃ R ∈ M, rndIsPrunedTree R ∧ 0 < rndMeas R ∧
      apply enum (zfNat.{u} i) = ZFSet.pair e_I R ∧ ZFSet.pair e_I R ∈ A := fun i => by
    have hpA : apply enum (zfNat.{u} i) ∈ A := apply_mem_codomain hEnumFunc (zfNat_mem_omega i)
    obtain ⟨R, hEq⟩ := hSOnE _ (hASub hpA)
    obtain ⟨_, _, _, hRPow, hEq', _, _, hRPr, hRPos⟩ :=
      (mem_randomPoset_P hκM hωκ).mp (hSSub (hASub hpA))
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hEq')
    exact ⟨R, ((TransitiveModel.mem_powersetIn hB).mp hRPow).1, hRPr, hRPos, hEq, hEq ▸ hpA⟩
  let Rseq (i : ℕ) : ZFSet.{u} := Classical.choose (hRSpec i)
  have hRseqM : ∀ i, Rseq i ∈ M := fun i => (Classical.choose_spec (hRSpec i)).1
  have hRseqPr : ∀ i, rndIsPrunedTree (Rseq i) := fun i => (Classical.choose_spec (hRSpec i)).2.1
  have hRseqApp : ∀ i, apply enum (zfNat.{u} i) = ZFSet.pair e_I (Rseq i) :=
    fun i => (Classical.choose_spec (hRSpec i)).2.2.2.1
  have hRseqA : ∀ i, ZFSet.pair e_I (Rseq i) ∈ A :=
    fun i => (Classical.choose_spec (hRSpec i)).2.2.2.2
  have hUFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}) U ∧
      ∀ j : ℕ, apply U (zfNat.{u} j) = rndFinUnion (fun i : Fin j => Rseq i.val) := by
    have hPairMem : ∀ j : ℕ,
        ZFSet.pair (zfNat.{u} j) (rndFinUnion (fun i : Fin j => Rseq i.val)) ∈ U := by
      intro j
      have hVM : rndFinUnion (fun i : Fin j => Rseq i.val) ∈ M :=
        rndFinUnion_mem fun i => hRseqM i.val
      have hVSub : rndFinUnion (fun i : Fin j => Rseq i.val) ⊆ rndBinSeqs.{u} :=
        (rndFinUnion_isTree fun i => (hRseqPr i.val).1).1
      have hVPow := (TransitiveModel.mem_powersetIn hB).mpr ⟨hVM, hVSub⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, hVPow⟩,
        zfNat j, zfNat_mem_omega j, _, hVPow, rfl, fun s hs => ?_,
        fun i hi p hpA hip R _ hpEq s hs => ?_⟩
      · obtain ⟨i, hi⟩ := mem_rndFinUnion.mp hs
        have hpEq := hRseqApp i.val
        have hip := hpEq ▸ pair_apply_mem (isFunction_of_isFunc hEnumFunc)
          ((dom_eq_of_isFunc hEnumFunc).symm ▸ zfNat_mem_omega i.val)
        exact ⟨zfNat i.val, zfNat_mem_iff.mpr i.isLt, ZFSet.pair e_I (Rseq i.val), hRseqA i.val,
          hip, Rseq i.val,
          (TransitiveModel.mem_powersetIn hB).mpr ⟨hRseqM i.val, (hRseqPr i.val).1.1⟩, rfl, hi⟩
      · obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hi)
        have hiv : iv < j := zfNat_mem_iff.mp hi
        have hEqp := (apply_eq_of_mem (isFunction_of_isFunc hEnumFunc) hip).symm.trans (hRseqApp iv)
        have hREq : R = Rseq iv := (ZFSet.pair_inj.mp (hpEq.symm.trans hEqp)).2
        exact mem_rndFinUnion.mpr ⟨⟨iv, hiv⟩, hREq ▸ hs⟩
    have hFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}) U := by
      refine ⟨ZFSet.sep_subset, fun jW hjW => ?_⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjW
      refine ⟨rndFinUnion (fun i : Fin j => Rseq i.val), hPairMem j, fun V' hV' => ?_⟩
      obtain ⟨_, _, _, _, hV'P, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hV'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext s; constructor
      · intro hsV'
        obtain ⟨i, hi, p, _, hip, R, _, hpEq, hsR⟩ := h1 s hsV'
        obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hi)
        have hEqp := (apply_eq_of_mem (isFunction_of_isFunc hEnumFunc) hip).symm.trans (hRseqApp iv)
        have hREq : R = Rseq iv := (ZFSet.pair_inj.mp (hpEq.symm.trans hEqp)).2
        exact mem_rndFinUnion.mpr ⟨⟨iv, zfNat_mem_iff.mp hi⟩, hREq ▸ hsR⟩
      · intro hsU
        obtain ⟨i, hi⟩ := mem_rndFinUnion.mp hsU
        have hpEq := hRseqApp i.val
        have hip := hpEq ▸ pair_apply_mem (isFunction_of_isFunc hEnumFunc)
          ((dom_eq_of_isFunc hEnumFunc).symm ▸ zfNat_mem_omega i.val)
        exact h2 (zfNat i.val) (zfNat_mem_iff.mpr i.isLt) _ (hRseqA i.val) hip (Rseq i.val)
          ((TransitiveModel.mem_powersetIn hB).mpr ⟨hRseqM i.val, (hRseqPr i.val).1.1⟩) rfl s hi
    exact ⟨hFunc, fun j => apply_eq_of_mem (isFunction_of_isFunc hFunc) (hPairMem j)⟩
  -- Apply `rnd_tree_exhaustion_approx` to `S₀ = rndBinSeqs` and `U`!
  obtain ⟨j, hjGt⟩ := rnd_tree_exhaustion_approx hB rndBinSeqs_isPrunedTree
    ((TransitiveModel.mem_funsIn hW hPowBM).mpr ⟨hUM, hUFunc.1⟩)
    (fun j => hUFunc.2 j ▸ rndFinUnion_isTree fun i => (hRseqPr i.val).1)
    (fun j s hs => by
      rw [hUFunc.2 j] at hs; rw [hUFunc.2 (j + 1)]
      obtain ⟨i, hi⟩ := mem_rndFinUnion.mp hs
      exact mem_rndFinUnion.mpr ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, hi⟩)
    (fun R₀ hR₀M hR₀Pr _ hR₀Pos => by
      obtain ⟨R, hRM, hRPr, hRSub, hRPos, hpS⟩ := hSDense R₀ hR₀M hR₀Pr hR₀Pos
      obtain ⟨q, hqA, hComp⟩ := hAMax _ hpS
      obtain ⟨iW, hiW, hiq⟩ := hEnumSurj q hqA
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiW
      have hqEq : q = ZFSet.pair e_I (Rseq i) :=
        (apply_eq_of_mem (isFunction_of_isFunc hEnumFunc) hiq).symm.trans (hRseqApp i)
      have hPosInter : 0 < rndMeas (R ∩ Rseq i) := by
        have hc := (randomPoset_compat_iff hκM hωκ (hSSub hpS) (hSSub (hASub (hqEq ▸ hqA)))
          he_IF he_IInj (fun _ h => h) (fun _ h => h)).mp (hqEq ▸ hComp)
        rwa [rndPullbackTree_self he_IInj hRPr, rndPullbackTree_self he_IInj (hRseqPr i)] at hc
      refine ⟨i + 1, lt_of_lt_of_le hPosInter (rndMeas_mono fun s hs => ?_)⟩
      rw [hUFunc.2 (i + 1)]
      exact ZFSet.mem_inter.mpr ⟨hRSub (ZFSet.mem_inter.mp hs).1,
        mem_rndFinUnion.mpr ⟨⟨i, Nat.lt_succ_self i⟩, (ZFSet.mem_inter.mp hs).2⟩⟩)
    hδ
  rw [rndMeas_rndBinSeqs, hUFunc.2 j] at hjGt
  -- Deduplicate `Rseq 0, ..., Rseq (j - 1)` so distinct indices map to distinct elements of `A`.
  let distinct : {k : ℕ} → (Fin k → ZFSet.{u}) →
      ∃ (j' : ℕ) (R' : Fin j' → ZFSet.{u}),
        (∀ i, ∃ a, R' i = Rseq a ∧ a < k) ∧
        (∀ a b, a ≠ b → R' a ≠ R' b) ∧
        (∀ a : Fin k, ∃ i : Fin j', R' i = Rseq a.val) := by
    intro k; induction k with
    | zero =>
      intro _
      exact ⟨0, Fin.elim0, fun i => Fin.elim0 i, fun a => Fin.elim0 a, fun a => Fin.elim0 a⟩
    | succ k ih =>
      intro _
      obtain ⟨j', R', hSub, hInj, hCov⟩ := ih (fun a => Rseq a.val)
      by_cases hIn : ∃ i : Fin j', R' i = Rseq k
      · refine ⟨j', R', fun i => let ⟨a, ha, hlt⟩ := hSub i; ⟨a, ha, Nat.lt_succ_of_lt hlt⟩, hInj,
          fun a => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp a.isLt with hlt | heq
        · exact hCov ⟨a.val, hlt⟩
        · rw [heq]; exact hIn
      · let R'' : Fin (j' + 1) → ZFSet.{u} := fun i =>
          if h : i.val < j' then R' ⟨i.val, h⟩ else Rseq k
        refine ⟨j' + 1, R'', fun i => ?_, fun a b hab => ?_, fun a => ?_⟩
        · dsimp only [R'']; split_ifs with h
          · obtain ⟨a, ha, hlt⟩ := hSub ⟨i.val, h⟩; exact ⟨a, ha, Nat.lt_succ_of_lt hlt⟩
          · exact ⟨k, rfl, Nat.lt_succ_self k⟩
        · dsimp only [R'']
          by_cases ha : a.val < j' <;> by_cases hb : b.val < j' <;> simp only [ha, hb, ↓reduceDIte]
          · exact hInj _ _ fun h => hab (Fin.ext (Fin.mk.inj h))
          · exact fun h => hIn ⟨⟨a.val, ha⟩, h⟩
          · exact fun h => hIn ⟨⟨b.val, hb⟩, h.symm⟩
          · exfalso; exact hab (Fin.ext (by omega))
        · rcases Nat.lt_succ_iff_lt_or_eq.mp a.isLt with hlt | heq
          · obtain ⟨i, hi⟩ := hCov ⟨a.val, hlt⟩
            exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, by simp only [R'', i.isLt, ↓reduceDIte, hi]⟩
          · exact ⟨⟨j', Nat.lt_succ_self j'⟩, by
              simp only [R'', lt_irrefl, ↓reduceDIte, heq]⟩
  obtain ⟨j', R', hR'Sub, hR'Inj, hR'Cov⟩ := distinct (fun i : Fin j => Rseq i.val)
  have hSubU : rndFinUnion (fun i : Fin j => Rseq i.val) ⊆ rndFinUnion R' := fun s hs => by
    obtain ⟨a, ha⟩ := mem_rndFinUnion.mp hs
    obtain ⟨i, hi⟩ := hR'Cov a
    exact mem_rndFinUnion.mpr ⟨i, hi.symm ▸ ha⟩
  refine ⟨j', R', fun i => let ⟨a, ha, _⟩ := hR'Sub i; ha ▸ hRseqM a,
    fun i => let ⟨a, ha, _⟩ := hR'Sub i; ha ▸ hRseqPr a,
    fun i => let ⟨a, ha, _⟩ := hR'Sub i; ha ▸ hASub (hRseqA a),
    fun a b hab => ?_, lt_of_lt_of_le hjGt (rndMeas_mono hSubU)⟩
  obtain ⟨ia, hia, _⟩ := hR'Sub a
  obtain ⟨ib, hib, _⟩ := hR'Sub b
  have hpNe : ZFSet.pair e_I (R' a) ≠ ZFSet.pair e_I (R' b) :=
    fun h => hR'Inj a b hab (ZFSet.pair_inj.mp h).2
  have hIncomp := hAnti.2 _ (hia ▸ hRseqA ia) _ (hib ▸ hRseqA ib) hpNe
  apply le_antisymm _ (rndMeas_nonneg _)
  by_contra hPos; push Not at hPos
  refine hIncomp ((randomPoset_compat_iff hκM hωκ (hSSub (hASub (hia ▸ hRseqA ia)))
    (hSSub (hASub (hib ▸ hRseqA ib))) he_IF he_IInj (fun _ h => h) (fun _ h => h)).mpr ?_)
  rwa [rndPullbackTree_self he_IInj (hia ▸ hRseqPr ia),
    rndPullbackTree_self he_IInj (hib ▸ hRseqPr ib)]

end

end TopologyByExample.Forcing
