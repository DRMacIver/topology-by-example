/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RankedSplitting.Names
public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.Random.CantorReals
import TopologyByExample.Forcing.RandomSouslin.Bits
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Names for the array of random bits

The digits of the random reals are the bits of any point inducing the generic filter.
Give an explicit common name for the array so that conditions expressing homogeneity can
be tested at other points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta.Ranked

open TransitiveModel

open RandomColumns RandomPartition

variable {M : CTM.{u}} {κ π i n : ZFSet.{u}} {x : ZFSet.{u} → Bool}
  {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}

/-- Read a digit at a point inducing the generic filter. -/
theorem digit_iff (hπ : π ∈ M.carrier) (hiπ : IsInjection (ZFSet.prod κ ZFSet.omega) κ π)
    (hi : i ∈ κ) (hn : n ∈ ZFSet.omega)
    (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x)) :
    ZFSet.pair n (zfNat 1) ∈ rndReal M hκ hω π (pointFilter M hκ hω x) i ↔
      x (apply π (ZFSet.pair i n)) = true := by
  have hin := ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  have hξ := apply_mem_codomain hiπ.1 hin
  have hπ' := pair_apply_mem_of_isFunc hiπ.1 hin
  obtain ⟨hD, hD'⟩ := rnd_decide_bit_dense hκ hω hξ
  obtain ⟨p, hp, hpD⟩ := hx.meets_dense _ hD hD'
  obtain ⟨-, e, -, T, -, rfl, j, hj, hjξ, hd⟩ := ZFSet.mem_sep.mp hpD
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  have he := ((cond_iff hκ hω).mp hp.1).2.1
  have hxp : x ∈ randomSet (ZFSet.pair e T) := hp.2
  rw [randomSet_pair] at hxp
  have hs : ZFSet.pair (zfNat j) (bit (x (apply π (ZFSet.pair i n)))) ∈
      word (along x e) (j + 1) :=
    pair_mem_word.mpr ⟨j, Nat.lt_succ_self j, rfl, by
      rw [along, apply_eq_of_mem (isFunction_of_isFunc he.1) hjξ]⟩
  obtain ⟨hreal, h1, h0⟩ := rndReal_mem_cantorRealsIn M hκ hω hπ hiπ hi hx
  rcases hd with hd | hd
  · refine iff_of_true (h1 _ _ _ _ _ hp (zfNat_mem_omega j) hn hπ' hjξ hd) ?_
    cases h : x (apply π (ZFSet.pair i n)) with
    | false =>
      rw [h] at hs
      exact (hd _ (hxp _) hs).elim
    | true => rfl
  · refine iff_of_false (fun h ↦ ?_) (fun h ↦ ?_)
    · have hf := (mem_cantorRealsIn.mp hreal).2
      exact zfNat_zero_ne_zfNat_one
        ((apply_eq_of_mem (isFunction_of_isFunc hf)
          (h0 _ _ _ _ _ hp (zfNat_mem_omega j) hn hπ' hjξ hd)).symm.trans
            (apply_eq_of_mem (isFunction_of_isFunc hf) h))
    · rw [h] at hs
      exact hd _ (hxp _) hs

/-- One name for the array, with specified evaluation on every generic point. -/
theorem exists_coinName (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (hπ : π ∈ M.carrier) (hiπ : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) :
    let P := randomPoset M.carrier κ hκ hω
    ∃ R ∈ M.carrier, IsName P.P R ∧ ∀ x, IsGeneric P (pointFilter M hκ hω x) →
      ∀ i ∈ κ, ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ val (pointFilter M hκ hω x) R ↔
        x (apply π (ZFSet.pair i n)) = true := by
  let P := randomPoset M.carrier κ hκ hω
  let F := ZFSet.pairSep (fun t p ↦ IsCoin M.carrier (apply π t) p)
    (ZFSet.prod κ ZFSet.omega) P.P
  have hO := prod_mem hκ omega_mem
  have hF : F ∈ M.carrier := pairSep_mem
    (P := fun t p ↦ IsCoin M.carrier (apply π t) p)
    (by zfdef [definable2_isCoin (M := M.carrier)]) hO P.P_mem
  obtain ⟨R, hR, hRl, hRs⟩ := exists_localName P hO P.P_mem hF
  refine ⟨_, hR, hRl.isName (fun _ h ↦ h), fun x hx i hi n hn ↦ ?_⟩
  have hin := ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  rw [hRs _ hx.one_mem, and_iff_right hin]
  constructor
  · rintro ⟨p, hp, hpG, htp⟩
    have hx' : x ∈ randomSet p := hpG.2
    rwa [(pair_mem_pairSep.mp htp).2.2.randomSet hκ hω hp] at hx'
  · intro h
    obtain ⟨p, hp, hc⟩ := exists_isCoin hκ hω (apply_mem_codomain hiπ.1 hin)
    refine ⟨p, hp, ⟨hp, ?_⟩, pair_mem_pairSep.mpr ⟨hin, hp, hc⟩⟩
    rwa [hc.randomSet hκ hω hp]

end TopologyByExample.Forcing.SplittingCompacta.Ranked
