/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.Cohen
public import TopologyByExample.Forcing.HechlerSplitting.Transfer
import TopologyByExample.Forcing.CantorSpace.Category
import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The binary real from a Cohen step

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open Hechler

variable {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
  {W R π H : ZFSet.{u}}

/-- A generic filter in the labelled order yields a real missing each
nowhere dense tree of the previous model. -/
theorem Strings.exists_real (h : Strings W R π) (hπ : π ∈ V) (hW : W ∈ V)
    (hu : V ⊆ U) (hg : IsGenericSet V W R H) (hh : H ∈ U) :
    ∃ x ∈ cantorRealsIn U, ∀ T ∈ V, IsNowhereDenseTree T → ¬ InTreeBody x T := by
  have hπu := hu hπ
  let S := ZFSet.sep (fun s ↦ ∃ a ∈ H, apply π a = s) rndBinSeqs
  have hs : S ∈ U := sep_mem_of_definable (by zfdef) rndBinSeqs_mem
  have hit : ∀ T ∈ V, IsNowhereDenseTree T → ∃ s ∈ S, s ∉ T := by
    intro T ht hn
    let D := ZFSet.sep (fun a ↦ apply π a ∉ T) W
    have hd : D ∈ V := sep_mem_of_definable (by zfdef) hW
    obtain ⟨a, ha, he⟩ := hg.meets D hd fun a ha ↦ by
      obtain ⟨t, ht, hst, hnt⟩ := hn.2 _ (apply_mem_codomain h.func ha)
      obtain ⟨b, hb, rfl⟩ := h.onto t ht
      exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, hnt⟩, (h.le b hb a ha).mpr hst⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain h.func (hg.sub ha), a, ha, rfl⟩,
      (ZFSet.mem_sep.mp he).2⟩
  have hf : ZFSet.IsFunc ZFSet.omega (zfNat 2) (ZFSet.sUnion S) := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨s, hs, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp (ZFSet.mem_sep.mp hs).1
      obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hm hi, hk⟩
    have hn' : n ∈ V := trans omega_mem hn
    let T := ZFSet.sep (fun s ↦ n ∉ dom s) rndBinSeqs
    have ht : T ∈ V := sep_mem_of_definable (by zfdef) rndBinSeqs_mem
    obtain ⟨s, hs, hst⟩ := hit T ht ⟨ZFSet.sep_subset, fun r hr ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨t, ht, hrt, hm, -⟩ := extend_const_mem_rndBinSeqs hr empty_mem_zfNat_two (m + 1)
      exact ⟨_, ht, hrt, fun he ↦ (ZFSet.mem_sep.mp he).2 (hm (ZFSet.mem_insert _ _))⟩⟩
    have hns : n ∈ dom s := by
      by_contra he
      exact hst (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hs).1, he⟩)
    obtain ⟨i, hi⟩ := mem_dom.mp hns
    refine ⟨i, ZFSet.mem_sUnion.mpr ⟨_, hs, hi⟩, fun j hj ↦ ?_⟩
    obtain ⟨t, ht, hj⟩ := ZFSet.mem_sUnion.mp hj
    obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨-, b, hb, rfl⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨c, hc, hca, hcb⟩ := hg.dir a ha b hb
    obtain ⟨m, -, hm⟩ := mem_finSeqs.mp (apply_mem_codomain h.func (hg.sub hc))
    exact (isFunction_of_isFunc hm).2 _ _ _
      (((h.le _ (hg.sub hc) _ (hg.sub hb)).mp hcb) hj)
      (((h.le _ (hg.sub hc) _ (hg.sub ha)).mp hca) hi)
  refine ⟨_, mem_cantorRealsIn.mpr ⟨sUnion_mem hs, hf⟩, fun T ht hn hx ↦ ?_⟩
  obtain ⟨t, ht, hnt⟩ := hit T ht hn
  exact hnt (hx t (ZFSet.mem_sep.mp ht).1 fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨_, ht, hz⟩)

end TopologyByExample.Forcing.TraceForest
