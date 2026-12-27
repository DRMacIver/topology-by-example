/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.SmallCode
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.FarRelationRows.InfStage
import TopologyByExample.Forcing.PowerFunction.PeakSecond
import TopologyByExample.Forcing.Proper.AlephTwoChain

/-!
# Models after totally proper posets and after small posets

* `reals_extend`: a totally proper poset adds no sets of natural numbers.
* `powerLe_extend`: a proper poset with at most `ℵ₁` conditions preserves `2^ℵ₁ ≤ ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration RowHitting FarRelationRows

variable {N : CTM.{u}} {Q : ForcingPoset N.carrier}

/-- **Totally proper posets add no sets of natural numbers.** -/
theorem reals_extend (h : TotallyProper N.carrier Q) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    powersetIn (N.extend Q hG).carrier ZFSet.omega = powersetIn N.carrier ZFSet.omega := by
  have hω := omega_mem (M := N.carrier)
  have hsub : N.carrier ⊆ (N.extend Q hG).carrier := subset_genericExtension Q hG.one_mem
  ext H
  rw [mem_powersetIn hω, mem_powersetIn (hsub hω)]
  refine ⟨fun ⟨hH, hs⟩ ↦ ⟨?_, hs⟩, fun ⟨hH, hs⟩ ↦ ⟨hsub hH, hs⟩⟩
  obtain ⟨D, hD, hDm, hDH⟩ := exists_monotone_relation N _ hG hω hH
  -- the same relation with the condition first
  have hP := Q.P_mem
  have hle := Q.le_mem
  let E := ZFSet.pairSep (fun p i ↦ ZFSet.pair i p ∈ D) Q.P ZFSet.omega
  have hEd : Definable2 N.carrier fun p i ↦ ZFSet.pair i p ∈ D :=
    .mem' (.pair (.var 1) (.var 0)) (.const hD)
  have hE : E ∈ N.carrier := pairSep_mem hEd hP hω
  have hiE {p i : ZFSet.{u}} (hp : p ∈ Q.P) (hi : i ∈ ZFSet.omega) :
      ZFSet.pair p i ∈ E ↔ ZFSet.pair i p ∈ D := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨p, hp, i, hi, rfl, h⟩⟩
    rintro ⟨p', -, i', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hd : Definable1 N.carrier (RowHitting.Settles Q E) := by
    unfold RowHitting.Settles ForcingPoset.Le
    zfdef
  obtain ⟨p, hp, hpE, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun p hp _ ↦
    let ⟨q, hq, h⟩ := h.exists_settles hE hp
    ⟨q, hq.mem_left, hq, h⟩
  have hpP := hG.subset hp
  have hd' : Definable1 N.carrier fun i ↦ ∃ a ∈ Q.P, ZFSet.pair p a ∈ Q.le ∧
      ZFSet.pair a i ∈ E := by
    have hpN := trans hP hpP
    zfdef
  have he : H = ZFSet.sep (fun i ↦ ∃ a ∈ Q.P, ZFSet.pair p a ∈ Q.le ∧ ZFSet.pair a i ∈ E)
      ZFSet.omega := by
    ext i
    refine ⟨fun hi ↦ ZFSet.mem_sep.mpr ⟨hs hi, ?_⟩, fun hi ↦ ?_⟩
    · obtain ⟨q, hq, hqD⟩ := (hDH i (hs hi)).mp hi
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
      refine (hpE i (hs hi)).resolve_right fun hno ↦ ?_
      exact hno r (hG.subset hr) hrp ((hiE (hG.subset hr) (hs hi)).mpr (hDm i q r hqD hrq))
    · obtain ⟨hi, a, ha, hpa, h⟩ := ZFSet.mem_sep.mp hi
      exact (hDH i hi).mpr ⟨p, hp, hDm i a p ((hiE ha hi).mp h) hpa⟩
  exact he ▸ sep_mem_of_definable hd' hω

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
