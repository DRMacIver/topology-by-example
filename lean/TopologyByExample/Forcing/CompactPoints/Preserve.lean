/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.SmallCode
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.FarRelationRows.InfStage
import TopologyByExample.Forcing.NoNewReals.Sequences
import TopologyByExample.Forcing.NoNewReals.Total
import TopologyByExample.Forcing.PowerFunction.PeakSecond
import TopologyByExample.Forcing.Proper.AlephTwoChain

/-!
# Models after totally proper posets and after small posets

* `reals_extend`: a totally proper poset adds no sets of natural numbers.
* `powerLe_extend`: a proper poset with at most `ℵ₁` conditions preserves `2^ℵ₁ ≤ ℵ₂`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration RowHitting FarRelationRows

variable {N : CTM.{u}} {Q : ForcingPoset N.carrier}

/-- **Totally proper posets add no sets of natural numbers.** -/
theorem reals_extend (h : TotallyProper N.carrier Q) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    powersetIn (N.extend Q hG).carrier ZFSet.omega = powersetIn N.carrier ZFSet.omega :=
  h.hasMasters.noNew.reals hG

/-- **Small posets preserve `2^ℵ₁ ≤ ℵ₂`.** -/
theorem powerLe_extend (hpw : PowerOneLeTwoIn N.carrier) (hQ : IsProperIn N.carrier Q)
    (hc : HasInjectionIn N.carrier Q.P (aleph1In N.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric Q G) : PowerOneLeTwoIn (N.extend Q hG).carrier := by
  have h1 := aleph1In_mem (M := N.carrier)
  have h2 := aleph2In_mem (M := N.carrier)
  have h11 := prod_mem h1 h1
  have hP1 := powersetIn_mem h1
  have hcc : HasAleph2CC N.carrier Q := fun A hA hAP ↦
    hasInjectionIn_trans hA Q.P_mem h1 (hasInjectionIn_of_subset hA hAP.1) hc
  have h12 : HasInjectionIn N.carrier (aleph1In N.carrier) (aleph2In N.carrier) :=
    hasInjectionIn_of_subset h1
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  have hF := funsIn_mem h1 h2
  have hFP := funsIn_mem h1 hP1
  have hf : HasInjectionIn N.carrier (funsIn N.carrier (aleph1In N.carrier) (aleph2In N.carrier))
      (aleph2In N.carrier) :=
    hasInjectionIn_trans hF hFP h2
      (hasInjectionIn_funsIn_of_codomain h1 h2 hP1 (hasInjectionIn_cardSuccIn_powersetIn h1))
      (hasInjectionIn_trans hFP (powersetIn_mem h11) h2 (hasInjectionIn_funsIn_powersetIn h1 h1)
        (hasInjectionIn_trans (powersetIn_mem h11) hP1 h2
          (hasInjectionIn_powersetIn_of_hasInjectionIn h11 h1
            (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)) hpw))
  have h := aleph2CC_powerset_aleph1_bound N Q hcc hG h2 isCardinalIn_aleph2In
    (isOrdinal_aleph2In.isTransitive _ PartitionForcing.omega_mem_aleph2)
    (hasInjectionIn_trans Q.P_mem h1 h2 hc h12) hf
  unfold PowerOneLeTwoIn
  rwa [show aleph1In (N.extend Q hG).carrier = aleph1In N.carrier from
      proper_and_aleph2CC_preserves_alephNat N Q hQ hcc hG 1,
    show aleph2In (N.extend Q hG).carrier = aleph2In N.carrier from
      proper_and_aleph2CC_preserves_alephNat N Q hQ hcc hG 2]

end TopologyByExample.Forcing.CompactPoints
