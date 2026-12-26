/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.Extend
public import TopologyByExample.Forcing.BoundedQSet.QSet
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The code given by the one-sided coding

The generic object of the one-sided coding for `Y` gives a set of natural numbers which almost
contains the row `i` of the almost disjoint family if and only if `i ∈ Y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing
open BoundedQSet (Codes Ev ev_iff Has Free Has.mono definable_has definable_free empty_mem_two
  one_mem_two not_free)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y : ZFSet.{u}}

/-- The generic object of the one-sided coding gives a set which codes `Y`. -/
theorem Setting.exists_codes (M : CTM.{u}) {B A e Y : ZFSet.{u}} (S : Setting M.carrier B A e Y)
    {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier} {hY : Y ∈ M.carrier}
    {H : Set ZFSet.{u}} (hH : IsGeneric (codePoset M.carrier aleph1In_mem hB hA he hY) H) :
    ∃ P ∈ (M.extend _ hH).carrier, Codes (aleph1In M.carrier) A Y P := by
  let Q := codePoset M.carrier aleph1In_mem hB hA he hY
  let W := (M.extend _ hH).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension _ hH.one_mem
  have hgW : genericSet Q H ∈ W := genericSet_mem_genericExtension _ hH.toIsFilter
  have hgH {p} : p ∈ genericSet Q H ↔ p ∈ H := mem_genericSet hH.subset
  have h1 : zfNat.{u} 1 ∈ W := trans omega_mem (zfNat_mem_omega 1)
  have h1' : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hhas := definable_has (V := W) (hsub he)
  have hhasM := definable_has (V := M.carrier) he
  have hfr := definable_free (V := M.carrier) he
  have hC := S.memC
  refine ⟨ZFSet.sep (fun k ↦ ¬∃ p ∈ genericSet Q H, Has e p k (zfNat 1)) ZFSet.omega,
    sep_mem_of_definable (by zfdef [hhas]) omega_mem, fun i hi ↦ ⟨fun hiY ↦ ?_, fun h ↦ ?_⟩⟩
  · have hiM := trans aleph1In_mem hi
    obtain ⟨q, hqH, hq⟩ := hH.meets_dense (ZFSet.sep (fun q ↦ ∃ m ∈ ZFSet.omega.{u},
      ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → ZFSet.pair i k ∈ A → ¬Free e q k) (Cnd M.carrier B A e Y))
      (sep_mem_of_definable (by zfdef [hfr]) hC) fun p hp ↦ by
        obtain ⟨q, hq, hqp, -, h⟩ := S.exists_decide hp (empty_mem _) hi (m := 0)
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, ev_iff.mpr h⟩, codePoset_le.mpr ⟨hq, hp, hqp⟩⟩
    obtain ⟨hqC, hq⟩ := ZFSet.mem_sep.mp hq
    filter_upwards [ev_iff.mp hq, S.no_ones hqC hi hiY] with k h₁ h₂ hkA
    refine ZFSet.mem_sep.mpr ⟨zfNat_mem_omega k, fun ⟨p, hp, hhp⟩ ↦ ?_⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hH.directed (hgH.mp hp) hqH
    exact S.single (hH.subset hr) (zfNat_mem_omega k)
      (((not_free.mp (h₁ hkA)).resolve_right (h₂ hkA)).mono (codePoset_le.mp hrq).2.2)
      (hhp.mono (codePoset_le.mp hrp).2.2)
  · by_contra hiY
    have hiM := trans aleph1In_mem hi
    obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp h
    have hmM : zfNat.{u} m ∈ M.carrier := trans omega_mem (zfNat_mem_omega m)
    obtain ⟨q, hqH, hq⟩ := hH.meets_dense (ZFSet.sep (fun q ↦ ∃ k ∈ ZFSet.omega.{u},
      zfNat m ⊆ k ∧ ZFSet.pair i k ∈ A ∧ Has e q k (zfNat 1)) (Cnd M.carrier B A e Y))
      (sep_mem_of_definable (by zfdef [hhasM]) hC) fun p hp ↦ by
        obtain ⟨k, hk, hkA, hk0⟩ := Filter.frequently_atTop.mp (S.not_zeros hp hi hiY) m
        have hkω := zfNat_mem_omega.{u} k
        have hsub := zfNat_subset_iff.{u}.mpr hk
        by_cases hf : Free e p (zfNat k)
        · obtain ⟨q, hq, hqp, -, h⟩ := S.exists_fill hp (F := zfNat k) (w := zfNat (k + 1))
            (trans omega_mem hkω) (trans omega_mem (zfNat_mem_omega _)) (k + 1)
          have hk' : zfNat.{u} k ∈ zfNat (k + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, _, hkω, hsub, hkA,
            (h _ hk' (ZFSet.mem_irrefl _) hf).1 hk'⟩, codePoset_le.mpr ⟨hq, hp, hqp⟩⟩
        · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, _, hkω, hsub, hkA, (not_free.mp hf).resolve_left hk0⟩,
            codePoset_le.mpr ⟨hp, hp, fun _ h ↦ h⟩⟩
    obtain ⟨-, k, hk, hmk, hkA, hh⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact (ZFSet.mem_sep.mp (hm k (zfNat_subset_iff.mp hmk) hkA)).2 ⟨q, hgH.mpr hqH, hh⟩

end TopologyByExample.Forcing.OneSidedCoding
