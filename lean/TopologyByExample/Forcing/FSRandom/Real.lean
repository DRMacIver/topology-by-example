/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Coordinate
public import TopologyByExample.Forcing.Random.CantorReals
public import TopologyByExample.Forcing.Random.Cylinders
public import TopologyByExample.Forcing.Random.FiniteExhaustion
public import TopologyByExample.Forcing.Random.SouslinTrees
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Freshness of the random reals at successive stages

The real added at stage `α` avoids every null code of the preceding model and
differs from each old real. With the common index table, the reals at all stages
give an injection from the ground `ω₂` into Cantor space in the final extension.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied the common tree measure and
null code estimates under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every stage-`α` generic random real `r_α` avoids every Borel null code `c ∈ M[G_α]`. -/
theorem fsRndReal_avoids_nullCode (M : CTM.{u}) {book eBook bitIdx α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
      (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
    ∀ c ∈ (M.extend Pα hGα).carrier, IsNullCodeIn (M.extend Pα hGα).carrier c →
      ¬ InNullCode (fsRndReal bitIdx (genericSet P₂ G) α) c := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hαSub : α ⊆ aleph2In M.carrier := fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  let MGα := (M.extend Pα hGα).carrier
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  have hSubMGα : M.carrier ⊆ MGα := subset_genericExtension Pα hGα.toIsFilter.one_mem
  have hGαSet : genericSet Pα Gα ∈ MGα := genericSet_mem_genericExtension Pα hGα.toIsFilter
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have heαM : apply eBook α ∈ M.carrier :=
    TransitiveModel.trans (TransitiveModel.funsIn_mem aleph1In_mem
      (fsRndTreeNames_mem aleph2In_mem)) (apply_mem_codomain heBookFunc hα2)
  have hStage := hAllStageWith α hα2
  have heαFunc := hStage.2.2.1
  have hEval := fsRandomStageWith_eval_spec M hBookM hBookFunc hα2 heαM hStage Gα hGα
  have hRel := hEval.1
  have hSurj := hEval.2
  let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
  have hHDense := fsIter_stage_H_meets_dense M hBookM hBookFunc hα2 (hAllGood α hα2) hG
  have hInBody := (fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hα2 hG).2
  dsimp only
  intro c hcMGα hcNull
  have hcM' : c ∈ MGα := hcMGα
  have hcNull' : IsNullCodeIn MGα c := hcNull
  obtain ⟨Tmap, hTmapM, hTmapPair⟩ := fsRndEffTree_map_mem_ext hSubMGα hαM heαM heαFunc hGαSet
    (hSubMGα aleph1In_mem) (fun _ h => h)
  let PowB := TransitiveModel.powersetIn MGα rndBinSeqs.{u}
  have hPowBM : PowB ∈ MGα := TransitiveModel.powersetIn_mem rndBinSeqs_mem
  have hcFn := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hPowBM).mp hcNull'.1).2
  let D := ZFSet.sep (fun η => ∃ T ∈ PowB, ZFSet.pair η T ∈ Tmap ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ U ∈ PowB, ZFSet.pair k U ∈ c ∧ T ⊆ U) (aleph1In M.carrier)
  have hDM : D ∈ MGα := by
    have hw : ZFSet.omega.{u} ∈ MGα := TransitiveModel.omega_mem
    exact TransitiveModel.sep_mem_of_definable (by zfdef) (hSubMGα aleph1In_mem)
  have hDDense : ∀ ξ ∈ aleph1In M.carrier,
      ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα := by
    intro ξ hξ1
    let T := fsRndEffTree (apply eBook α) (genericSet Pα Gα) ξ
    have hTM : T ∈ MGα := fsRndEffTree_mem_ext hSubMGα hαM heαFunc hξ1 hGαSet
    have hTPr := fsRndEffTree_isPrunedTree (apply eBook α) (genericSet Pα Gα) ξ
    have hTPos := fsRndEffTree_posMeas (apply eBook α) (genericSet Pα Gα) ξ
    obtain ⟨k, hInterPos⟩ := hcNull'.exists_pos_inter hTPos
    let Uk := apply c (zfNat.{u} k)
    have hUkP : Uk ∈ PowB := apply_mem_codomain hcFn (zfNat_mem_omega k)
    have hUkM : Uk ∈ MGα := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hUkP).1
    have hUkSpec := hcNull'.2 k
    have hIT := rndIsTree_inter hTPr.1 hUkSpec.1.1
    let Q := rndPrune (T ∩ Uk)
    have hQM : Q ∈ MGα := rndPrune_mem (TransitiveModel.inter_mem hTM hUkM)
    have hQPr := rndPrune_isPrunedTree_of_pos hIT hInterPos
    have hQPos : 0 < rndMeas Q := by
      rw [rndMeas_rndPrune hIT]; exact hInterPos
    obtain ⟨η, hη1, hηEq⟩ := hSurj Q hQM hQPr hQPos
    have hQSubT : Q ⊆ T := fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1
    have hQSubU : Q ⊆ Uk := fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2
    have hkPair : ZFSet.pair (zfNat.{u} k) Uk ∈ c :=
      pair_apply_mem (isFunction_of_isFunc hcFn) ((dom_eq_of_isFunc hcFn).symm ▸ zfNat_mem_omega k)
    refine ⟨η, ZFSet.mem_sep.mpr ⟨hη1, Q,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨hQM, hQPr.1.1⟩,
        (hTmapPair η Q).mpr ⟨hη1, hηEq.symm⟩, zfNat k, zfNat_mem_omega k, Uk, hUkP, hkPair, hQSubU⟩,
      hη1, (hRel η hη1 ξ hξ1).mpr (hηEq ▸ hQSubT)⟩
  obtain ⟨η, hηH, hηD⟩ := hHDense D hDM hDDense
  obtain ⟨_, T, _, hηT, kW, hkW, U, _, hkU, hTU⟩ := ZFSet.mem_sep.mp hηD
  have hTEq : T = fsRndEffTree (apply eBook α) (genericSet Pα Gα) η := ((hTmapPair η T).mp hηT).2
  have hUEq : U = apply c kW := (apply_eq_of_mem (isFunction_of_isFunc hcFn) hkU).symm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
  intro hInNull
  have hBody : InTreeBody (fsRndReal bitIdx (genericSet P₂ G) α) (apply c (zfNat.{u} k)) :=
    fun s hsB hsr => hUEq ▸ hTU (hTEq ▸ hInBody η hηH s hsB hsr)
  exact hInNull k hBody

/-- Every stage-`α` generic random real `r_α` is fresh: `r_α ∉ M[G_α]`. -/
theorem fsRndReal_not_mem_stage (M : CTM.{u}) {book eBook bitIdx α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
      (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
    fsRndReal bitIdx (genericSet P₂ G) α ∉ (M.extend Pα hGα).carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hαSub : α ⊆ aleph2In M.carrier := fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  let MGα := (M.extend Pα hGα).carrier
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  have hSubMGα : M.carrier ⊆ MGα := subset_genericExtension Pα hGα.toIsFilter.one_mem
  have hGαSet : genericSet Pα Gα ∈ MGα := genericSet_mem_genericExtension Pα hGα.toIsFilter
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have heαM : apply eBook α ∈ M.carrier :=
    TransitiveModel.trans (TransitiveModel.funsIn_mem aleph1In_mem
      (fsRndTreeNames_mem aleph2In_mem)) (apply_mem_codomain heBookFunc hα2)
  have hStage := hAllStageWith α hα2
  have heαFunc := hStage.2.2.1
  have hEval := fsRandomStageWith_eval_spec M hBookM hBookFunc hα2 heαM hStage Gα hGα
  have hRel := hEval.1
  have hSurj := hEval.2
  let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
  have hHDense := fsIter_stage_H_meets_dense M hBookM hBookFunc hα2 (hAllGood α hα2) hG
  have hProps := fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hα2 hG
  let r := fsRndReal bitIdx (genericSet P₂ G) α
  dsimp only
  intro hrMGα
  have hrM' : r ∈ MGα := hrMGα
  have hrF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) r :=
    ((mem_cantorRealsIn (M := (M.extend P₂ hG).carrier)).mp hProps.1).2
  obtain ⟨Tmap, hTmapM, hTmapPair⟩ := fsRndEffTree_map_mem_ext hSubMGα hαM heαM heαFunc hGαSet
    (hSubMGα aleph1In_mem) (fun _ h => h)
  let PowB := TransitiveModel.powersetIn MGα rndBinSeqs.{u}
  have hPowBM : PowB ∈ MGα := TransitiveModel.powersetIn_mem rndBinSeqs_mem
  let D := ZFSet.sep (fun η => ∃ T ∈ PowB, ZFSet.pair η T ∈ Tmap ∧
      ∃ s ∈ rndBinSeqs.{u}, s ⊆ r ∧ s ∉ T) (aleph1In M.carrier)
  have hDM : D ∈ MGα := by
    have hB : rndBinSeqs.{u} ∈ MGα := rndBinSeqs_mem
    exact TransitiveModel.sep_mem_of_definable (by zfdef) (hSubMGα aleph1In_mem)
  have hDDense : ∀ ξ ∈ aleph1In M.carrier,
      ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα := by
    intro ξ hξ1
    let T := fsRndEffTree (apply eBook α) (genericSet Pα Gα) ξ
    have hTM : T ∈ MGα := fsRndEffTree_mem_ext hSubMGα hαM heαFunc hξ1 hGαSet
    have hTPr := fsRndEffTree_isPrunedTree (apply eBook α) (genericSet Pα Gα) ξ
    have hTPos := fsRndEffTree_posMeas (apply eBook α) (genericSet Pα Gα) ξ
    -- Choose `n` with `1 / 2 ^ n < rndMeas T`.
    obtain ⟨n, hn⟩ : ∃ n : ℕ, 1 / (2 : ℝ) ^ n < rndMeas T := by
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hTPos
      refine ⟨k + 1, lt_trans ?_ hk⟩
      have hPow : (k + 1 : ℝ) < (2 : ℝ) ^ (k + 1) := by
        exact_mod_cast Nat.lt_two_pow_self (n := k + 1)
      exact one_div_lt_one_div_of_lt (by positivity) hPow
    -- `restrict r (zfNat n) = rndOfFinBool v₀` for some `v₀ : Fin n → Bool`.
    have hrnB : restrict r (zfNat.{u} n) ∈ rndLevel (zfNat.{u} n) :=
      restrict_mem_rndLevel_of_cantor hrF n
    obtain ⟨mW, _, hrnF⟩ := mem_finSeqs.mp (ZFSet.mem_sep.mp hrnB).1
    have hmEq : mW = zfNat.{u} n := (dom_eq_of_isFunc hrnF).symm.trans (ZFSet.mem_sep.mp hrnB).2
    subst hmEq
    obtain ⟨v₀, hv₀Eq⟩ := exists_rndOfFinBool hrnF
    -- Some `v ≠ v₀` has `0 < rndMeas (T ∩ rndPrefixTree (rndOfFinBool v))`.
    have hExV : ∃ v : Fin n → Bool, v ≠ v₀ ∧
        0 < rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) := by
      by_contra hNone; push Not at hNone
      have hZero : ∀ v : Fin n → Bool, v ≠ v₀ →
          rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) = 0 := fun v hv =>
        le_antisymm (hNone v hv) (rndMeas_nonneg _)
      have hSum := rndMeas_inter_cyl_sum hTPr.1 n
      rw [Finset.sum_eq_single v₀ (fun v _ hv => hZero v hv)
        (fun h => (h (Finset.mem_univ _)).elim)] at hSum
      have hLe : rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v₀)) ≤ 1 / (2 : ℝ) ^ n := by
        rw [← rndMeas_rndPrefixTree (rndOfFinBool_mem_rndLevel v₀)]
        exact rndMeas_mono fun _ hz => (ZFSet.mem_inter.mp hz).2
      linarith
    obtain ⟨v, hvv₀, hvPos⟩ := hExV
    have hvB : rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
      (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).1
    have hIT := rndIsTree_inter hTPr.1 (rndPrefixTree_isPrunedTree hvB).1
    let Q := rndPrune (T ∩ rndPrefixTree (rndOfFinBool.{u} v))
    have hQM : Q ∈ MGα := rndPrune_mem (TransitiveModel.inter_mem hTM
      (rndPrefixTree_mem (rndOfFinBool_mem_M v)))
    have hQPr := rndPrune_isPrunedTree_of_pos hIT hvPos
    have hQPos : 0 < rndMeas Q := by
      rw [rndMeas_rndPrune hIT]; exact hvPos
    obtain ⟨η, hη1, hηEq⟩ := hSurj Q hQM hQPr hQPos
    have hrnNotQ : restrict r (zfNat.{u} n) ∉ Q := fun hIn => by
      have hInC := (ZFSet.mem_inter.mp (ZFSet.sep_subset hIn)).2
      rw [hv₀Eq] at hInC
      have hvEq : v₀ = v := funext ((mem_rndLevelSet_cyl_iff le_rfl v v₀).mp
        (mem_rndLevelSet.mpr hInC))
      exact hvv₀ hvEq.symm
    refine ⟨η, ZFSet.mem_sep.mpr ⟨hη1, Q,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨hQM, hQPr.1.1⟩,
        (hTmapPair η Q).mpr ⟨hη1, hηEq.symm⟩, restrict r (zfNat.{u} n),
        restrict_mem_rndBinSeqs_of_cantor hrF n, fun _ hz => (mem_restrict.mp hz).1, hrnNotQ⟩,
      hη1, (hRel η hη1 ξ hξ1).mpr (hηEq ▸ fun _ hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1)⟩
  obtain ⟨η, hηH, hηD⟩ := hHDense D hDM hDDense
  obtain ⟨_, T, _, hηT, s, hsB, hsr, hsNot⟩ := ZFSet.mem_sep.mp hηD
  have hTEq : T = fsRndEffTree (apply eBook α) (genericSet Pα Gα) η := ((hTmapPair η T).mp hηT).2
  exact hsNot (hTEq ▸ hProps.2 η hηH s hsB hsr)

/-- The map `α ↦ fsRndReal bitIdx (genericSet P₂ G) α` injects `ω₂^M` into `cantorRealsIn MG`. -/
theorem fsRndReal_inj_aleph2 (M : CTM.{u}) {book eBook bitIdx : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook γ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    HasInjectionIn (M.extend P₂ hG).carrier (aleph2In M.carrier)
      (cantorRealsIn (M.extend P₂ hG).carrier) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.toIsFilter.one_mem
  have hGSetMG : genericSet P₂ G ∈ MG := genericSet_mem_genericExtension P₂ hG.toIsFilter
  have h2MG : aleph2In M.carrier ∈ MG := hSubMG aleph2In_mem
  have hBitMG : bitIdx ∈ MG := hSubMG hBitM
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hTwoMG : zfNat.{u} 2 ∈ MG := TransitiveModel.trans hWMG (zfNat_mem_omega 2)
  have hCMG : cantorRealsIn MG ∈ MG := cantorRealsIn_mem
  -- The graph is defined over the final extension, using the ground index table.
  let GSet := genericSet P₂ G
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M.carrier, ∃ r ∈ cantorRealsIn MG,
      pr = ZFSet.pair α r ∧ r = fsRndReal bitIdx GSet α)
    (ZFSet.prod (aleph2In M.carrier) (cantorRealsIn MG))
  have hfMG : f ∈ MG := by
    exact TransitiveModel.sep_mem_of_definable (by
      unfold fsRndReal
      zfdef) (TransitiveModel.prod_mem h2MG hCMG)
  refine ⟨f, hfMG, ⟨ZFSet.sep_subset, fun α hα2 => ?_⟩, fun α₁ hα₁2 α₂ hα₂2 r _ h1 h2 => ?_⟩
  · have hrC := (fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
      hAllGood hBitM hBitFunc hBitSpec hα2 hG).1
    refine ⟨fsRndReal bitIdx GSet α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hrC⟩,
        α, hα2, _, hrC, rfl, rfl⟩, fun r' hr' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  · obtain ⟨_, _, _, _, _, hp1, rfl⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hp2, hEq⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, hEqR⟩ := ZFSet.pair_inj.mp hp2
    have hEqReal : fsRndReal bitIdx GSet α₁ = fsRndReal bitIdx GSet α₂ := hEqR.trans hEq
    -- Show `α₁ ∈ α₂ → fsRndReal α₁ ∈ MG_{α₂}`, contradicting `fsRndReal α₂ ∉ MG_{α₂}`.
    have hNotLt : ∀ γ₁ ∈ aleph2In M.carrier, ∀ γ₂ ∈ aleph2In M.carrier, γ₁ ∈ γ₂ →
        fsRndReal bitIdx GSet γ₁ ≠ fsRndReal bitIdx GSet γ₂ := by
      intro γ₁ hγ₁2 γ₂ hγ₂2 hlt hEq'
      have hγ₁SuccSub : insert γ₁ γ₁ ⊆ γ₂ := fun δ hδ =>
        (ZFSet.mem_insert_iff.mp hδ).elim (fun h => h ▸ hlt)
          (fun h => (isOrdinal_aleph2In.mem hγ₂2).isTransitive _ hlt h)
      have hγ₁1M : insert γ₁ γ₁ ∈ M.carrier :=
        TransitiveModel.trans aleph2In_mem (succ_mem_aleph2In hγ₁2)
      let hγ₂Ins : γ₂ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
        ZFSet.mem_insert_of_mem _ hγ₂2
      let Pγ₂ := fsIterPoset M.carrier book hBookM hBookFunc γ₂ hγ₂Ins
      let Gγ₂ : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier γ₂ }
      have hGγ₂ : IsGeneric Pγ₂ Gγ₂ := fsIter_generic_restrict hBookM hBookFunc hω2Ins hγ₂Ins
        (fun _ hδ => isOrdinal_aleph2In.isTransitive _ hγ₂2 hδ) hG
      let hγ₁1Ins : insert γ₁ γ₁ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
        ZFSet.mem_insert_of_mem _ (succ_mem_aleph2In hγ₁2)
      let Pγ₁1 := fsIterPoset M.carrier book hBookM hBookFunc (insert γ₁ γ₁) hγ₁1Ins
      let Gγ₁1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert γ₁ γ₁) }
      have hGγ₁1 : IsGeneric Pγ₁1 Gγ₁1 := fsIter_generic_restrict hBookM hBookFunc hω2Ins hγ₁1Ins
        (fun _ hδ => isOrdinal_aleph2In.isTransitive _ (succ_mem_aleph2In hγ₁2) hδ) hG
      have hGSetSub : genericSet Pγ₁1 Gγ₁1 =
          genericSet Pγ₂ Gγ₂ ∩ fsDomain M.carrier (insert γ₁ γ₁) := by
        ext p; rw [ZFSet.mem_inter, mem_genericSet hGγ₁1.toIsFilter.subset,
          mem_genericSet hGγ₂.toIsFilter.subset]
        exact ⟨fun ⟨hpG, hp1⟩ => ⟨⟨hpG, fsDomain_mono hγ₁1M
            (TransitiveModel.trans aleph2In_mem hγ₂2) hγ₁SuccSub hp1⟩, hp1⟩,
          fun ⟨⟨hpG, _⟩, hp1⟩ => ⟨hpG, hp1⟩⟩
      let MGγ₂ := (M.extend Pγ₂ hGγ₂).carrier
      have : TransitiveModel MGγ₂ := (M.extend Pγ₂ hGγ₂).model
      have hSub2 : M.carrier ⊆ MGγ₂ := subset_genericExtension Pγ₂ hGγ₂.toIsFilter.one_mem
      have hG1In2 : genericSet Pγ₁1 Gγ₁1 ∈ MGγ₂ := hGSetSub ▸ TransitiveModel.inter_mem
        (genericSet_mem_genericExtension Pγ₂ hGγ₂.toIsFilter) (hSub2 (fsDomain_mem hγ₁1M))
      have hr1In2 : fsRndReal bitIdx GSet γ₁ ∈ MGγ₂ := by
        rw [fsRndReal_eq_stage_succ M hBookM hBookFunc hγ₁2 hG]
        exact fsRndReal_mem_ext (hSub2 hBitM)
          (hSub2 (TransitiveModel.trans aleph2In_mem hγ₁2)) hG1In2
      exact fsRndReal_not_mem_stage M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
        hBitM hBitFunc hBitSpec hγ₂2 hG (hEq' ▸ hr1In2)
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hα₁2)
        (isOrdinal_aleph2In.mem hα₂2) with hlt | rfl | hgt
    · exact (hNotLt α₁ hα₁2 α₂ hα₂2 hlt hEqReal).elim
    · rfl
    · exact (hNotLt α₂ hα₂2 α₁ hα₁2 hgt hEqReal.symm).elim

end TopologyByExample.Forcing
