/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Words

/-!
# Registering the attainable words of a fresh row

Every nonempty basic open part of the set of words admits two opposite
decisions. Register this perfect set. Each cylinder meeting the resulting
plate contains an entire fibre of an attainable word, so a decision at the
model height already forces the row into the cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint.RowModel

open TransitiveModel PPointLimit PointProduct PointProduct.Single SplittingLimit.Frame
open FarRelationRows (fst)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J R K θ B p q y t m i : ZFSet.{u}}
  (h : RowModel A H J R θ K B p y t)
include h

theorem perfect_words (hm : m ∈ ZFSet.omega) (hq : q ∈ Q.P) (hqK : q ∈ K)
    (hi : i ∈ aleph1In V) (hiK : i ∈ K) (hv : Valid Q H J R q i) (hf : Fresh Q R q i) :
    Perfect V (Model.height V K) (words A H R K t m q i) := by
  have ha := h.model.height_mem
  refine ⟨h.closed_words, h.exists_word hm hq hqK hi hiK hv, fun x hx U hu hxu ↦ ?_⟩
  obtain ⟨r, hr, hrq, hu'⟩ := (ZFSet.mem_sep.mp hx).2 U hu hxu
  obtain ⟨k, hk, ⟨s, hs, hsr, hon⟩, ⟨w, hw, hwr, hoff⟩⟩ :=
    h.flexible hrq.1.mem_left hr hiK (hf.mono hrq.1) hm
  obtain ⟨z, hz⟩ := h.exists_word hm hsr.1.mem_left hs hi hiK (hv.mono (hrq.trans hsr).1)
  obtain ⟨z', hz'⟩ := h.exists_word hm hwr.1.mem_left hw hi hiK (hv.mono (hrq.trans hwr).1)
  by_cases he : z = x
  · refine ⟨z', words_subset (hrq.trans hwr) hz', fun he' ↦ ?_,
      words_hits ha hz' hu (hu'.mono hwr.1)⟩
    exact (words_matches ha hz' hk).2 hoff ((he.trans he'.symm) ▸ (words_matches ha hz hk).1 hon)
  exact ⟨z, words_subset (hrq.trans hsr) hz, he, words_hits ha hz hu (hu'.mono hsr.1)⟩

theorem register (hm : m ∈ ZFSet.omega) (hq : q ∈ Q.P) (hqK : q ∈ K)
    (hi : i ∈ aleph1In V) (hiK : i ∈ K) (hv : Valid Q H J R q i) (hf : Fresh Q R q i) :
    ∃ j ∈ J, ∀ U ∈ basic V (aleph1In V), Meets V H j U →
      ∃ r ∈ K, Close A t m q r ∧ Fixes Q R r i U := by
  let a := Model.height V K
  have ha := h.model.height_mem
  have hav := trans aleph1In_mem ha
  obtain ⟨j, hj, haj, hr⟩ := h.system.register a ha _ (h.words_mem hm hqK hiK)
    ZFSet.sep_subset (h.perfect_words hm hq hqK hi hiK hv hf)
  refine ⟨j, hj, fun U hu hh ↦ ?_⟩
  obtain ⟨b, hb, hjb, hub⟩ := exists_basic_level hu (h.system.rank_mem hj)
  obtain ⟨z, hz, he⟩ := hr b hb hjb U hub ((h.system.meets_iff hb hjb hub).mp hh)
  obtain ⟨x, hx⟩ := h.system.branch ha (ZFSet.mem_sep.mp hz).1
  obtain ⟨hx, hxz⟩ := mem_fibre.mp hx
  obtain ⟨W, hw, hxw, hu'⟩ := h.system.closed_branches.exists_basic aleph1In_mem hav
    (isOrdinal_aleph1In.isTransitive _ ha) (branches_mem h.system.mem) hx hu fun y hy he' ↦
      (inter_hits (basic_support (trans aleph1In_mem hb) hub)).mp
        (he _ (branch_at hy hb) ((cut_cut fun _ h ↦ hjb (haj h)).trans (he'.trans hxz)))
  have hzw := (inter_hits (basic_support hav hw)).mpr hxw
  rw [hxz] at hzw
  obtain ⟨r, hrK, hc, hwr⟩ := (ZFSet.mem_sep.mp hz).2 W hw hzw
  exact ⟨r, hrK, hc, h.toFrame.fixes_of_implication hi (hv.mono hc.1)
    (basic_of_level ha hw) hwr hu hu'⟩

end TopologyByExample.Forcing.SplittingLimit.AtPoint.RowModel
