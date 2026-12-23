/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.ContinuumReadings
public import TopologyByExample.Forcing.ColumnModels.RandomSystem
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomExtension.Model

/-!
# Adding `μ⁺` random reals

Let `μ` be an uncountable cardinal such that `μ ^ ω = μ` and `2 ^ μ = μ⁺`. After adding `μ⁺` random
reals we have `𝔠 = μ⁺ = 2 ^ μ`, and there are random readings below the continuum.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open MeasureTheory

namespace TopologyByExample.Forcing

open TransitiveModel

section Arithmetic

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A μ : ZFSet.{u}}

/-- If `2 ^ μ ≤ μ⁺`, there are at most `μ⁺` functions from a set of size at most `μ` to `μ⁺`. -/
private theorem funsIn_succ_le (hμ : μ ∈ M) (hμc : IsCardinalIn M μ) (hω : ZFSet.omega ⊆ μ)
    (hp : HasInjectionIn M (powersetIn M μ) (cardSuccIn M μ)) (hA : A ∈ M)
    (hAμ : HasInjectionIn M A μ) :
    HasInjectionIn M (funsIn M A (cardSuccIn M μ)) (cardSuccIn M μ) := by
  have hκ := cardSuccIn_mem hμ
  have hP := powersetIn_mem hμ
  have hAA := prod_mem hA hμ
  exact hasInjectionIn_trans (funsIn_mem hA hκ) (funsIn_mem hA hP) hκ
    (hasInjectionIn_funsIn_of_codomain hA hκ hP (hasInjectionIn_cardSuccIn_powersetIn hμ))
    (hasInjectionIn_trans (funsIn_mem hA hP) (powersetIn_mem hAA) hκ
      (hasInjectionIn_funsIn_powersetIn hA hμ)
      (hasInjectionIn_trans (powersetIn_mem hAA) hP hκ
        (hasInjectionIn_powersetIn_of_hasInjectionIn hAA hμ
          (hasInjectionIn_trans hAA (prod_mem hμ hμ) hμ
            (hasInjectionIn_prod_map hA hμ hμ hμ hAμ (hasInjectionIn_refl hμ))
            (hasInjectionIn_card_prod_self hμ hμc hω))) hp))

/-- The poset adding `κ` random reals has size at most `κ` if `κ ^ ω ≤ κ` and `𝔠 ≤ κ`. -/
private theorem randomPoset_le {κ : ZFSet.{u}} (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ)
    (hκc : IsCardinalIn M κ) (hF : HasInjectionIn M (funsIn M ZFSet.omega κ) κ)
    (hc : HasInjectionIn M (powersetIn M ZFSet.omega) κ) :
    HasInjectionIn M (randomPoset M κ hκ hω).P κ := by
  have hB := rndBinSeqs_mem (M := M)
  have hE := funsIn_mem (omega_mem (M := M)) hκ
  have hT := powersetIn_mem hB
  have hs : (randomPoset M κ hκ hω).P ⊆
      ZFSet.prod (funsIn M ZFSet.omega κ) (powersetIn M rndBinSeqs.{u}) := fun p hp ↦ by
    obtain ⟨e, he, T, hT, rfl, -⟩ := (mem_randomPoset_P hκ hω).mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨he, hT⟩
  exact hasInjectionIn_trans (ForcingPoset.P_mem _) (prod_mem hE hT) hκ
    (hasInjectionIn_of_subset (ForcingPoset.P_mem _) hs)
    (hasInjectionIn_trans (prod_mem hE hT) (prod_mem hκ hκ) hκ
      (hasInjectionIn_prod_map hE hT hκ hκ hF (hasInjectionIn_trans hT (powersetIn_mem omega_mem) hκ
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs) hc))
      (hasInjectionIn_card_prod_self hκ hκc hω))

/-- A ccc poset of size at most `κ` has at most `κ` antichains if `κ ^ ω ≤ κ`. -/
private theorem antichains_le {κ : ZFSet.{u}} (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ)
    (P : ForcingPoset M) (hccc : HasCCC M P) (hP : HasInjectionIn M P.P κ)
    (hF : HasInjectionIn M (funsIn M ZFSet.omega κ) κ) :
    HasInjectionIn M (antichainsIn M P) κ := by
  have hA := antichainsIn_mem P
  obtain ⟨e, he, hei⟩ := hP
  obtain ⟨D, hD, hDs, hsurj⟩ := b3_ch_ccc_surj_antichains P hccc hκ he hei
  have hF' := funsIn_mem (omega_mem (M := M)) (insert_mem hκ hκ)
  exact hasInjectionIn_trans hA hD hκ (hasInjectionIn_of_hasSurjectionIn hA hD hsurj)
    (hasInjectionIn_trans hD hF' hκ (hasInjectionIn_of_subset hD hDs)
      (hasInjectionIn_trans hF' (funsIn_mem omega_mem hκ) hκ
        (b3_ch_ccc_funs_k1_inj hκ (b3_card_insert_self_inj hκ hω)) hF))

end Arithmetic

/-- **Adding `μ⁺` random reals.** Let `μ` be an uncountable cardinal of `V` with `μ ^ ω = μ` and
`2 ^ μ = μ⁺`. Some extension by `μ⁺` random reals has random readings below the continuum, with
`𝔠 = μ⁺`. -/
theorem exists_randomSuccessor (V : CTM.{u}) {μ : ZFSet.{u}} (hμ : μ ∈ V.carrier)
    (hμc : IsCardinalIn V.carrier μ) (h1 : aleph1In V.carrier ⊆ μ)
    (hF : HasInjectionIn V.carrier (funsIn V.carrier ZFSet.omega μ) μ)
    (hc : HasInjectionIn V.carrier (powersetIn V.carrier ZFSet.omega) μ)
    (hp : HasInjectionIn V.carrier (powersetIn V.carrier μ) (cardSuccIn V.carrier μ))
    (hω : ZFSet.omega ⊆ cardSuccIn V.carrier μ) :
    ∃ (G : Set ZFSet.{u})
      (hG : IsGeneric (randomPoset V.carrier (cardSuccIn V.carrier μ) (cardSuccIn_mem hμ) hω) G),
      HasInjectionIn (V.extend _ hG).carrier (cardSuccIn V.carrier μ)
        (powersetIn (V.extend _ hG).carrier ZFSet.omega) ∧
      HasInjectionIn (V.extend _ hG).carrier (powersetIn (V.extend _ hG).carrier μ)
        (cardSuccIn V.carrier μ) ∧
      RandomReadingsAt (V.extend _ hG).carrier μ (cardSuccIn V.carrier μ) ∧
      ContinuumReadingsIn (V.extend _ hG).carrier := by
  have hκ := cardSuccIn_mem hμ
  have hκc := isCardinalIn_cardSuccIn hμ
  have hωμ : ZFSet.omega ⊆ μ := omega_subset_aleph1In.trans h1
  obtain ⟨x, hG, hr⟩ := (RandomColumns.ae_randomReadingsAt V hκ hω hκc.1 hμ hμc hωμ
    (fun γ hγ ↦ hasInjectionIn_of_mem_cardSuccIn hμ hγ) hc hF).exists
  let P := randomPoset V.carrier (cardSuccIn V.carrier μ) hκ hω
  have hccc : HasCCC V.carrier P := randomPoset_hasCCC _ _
  have hs : V.carrier ⊆ (V.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hFκ := funsIn_succ_le hμ hμc hωμ hp omega_mem (hasInjectionIn_of_subset omega_mem hωμ)
  have hcκ := hasInjectionIn_trans (powersetIn_mem omega_mem) hμ hκ hc
    (hasInjectionIn_of_subset hμ (hκc.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hμ hμc.1)))
  have hA := antichainsIn_mem P
  have hge := randomPoset_adds_kappa_reals V hκ hω
    (hasInjectionIn_infinite_ord_prod_omega hκ hκc.1 hω) hG
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans (funsIn_mem hμ hA) (funsIn_mem hμ hκ) hκ
    (hasInjectionIn_funsIn_of_codomain hμ hA hκ
      (antichains_le hκ hω P hccc (randomPoset_le hκ hω hκc hFκ hcκ) hFκ))
    (funsIn_succ_le hμ hμc hωμ hp hμ (hasInjectionIn_refl hμ))
  have hle := hasInjectionIn_trans (powersetIn_mem (hs hμ)) (hs (funsIn_mem hμ hA)) (hs hκ)
    (ccc_powersetIn_injects_funsIn_antichains V P hG hμ) ⟨f, hs hf, hfi⟩
  refine ⟨_, hG, hge, hle, hr, μ, hs hμ, ?_, ?_⟩
  · rwa [ccc_aleph1In_eq V P hccc hG]
  · rw [ccc_cardSuccIn_eq V P hccc hG hμ hμc]
    exact ⟨hge, hle, hr⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_randomSuccessor
