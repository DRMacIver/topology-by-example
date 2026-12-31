/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Order
public import TopologyByExample.Forcing.DiagonalQ.Rows
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Universe.QSet

/-!
# Dense sets for separation

An inactive point can be covered by a positive promise after deleting all inactive
negative promises. A point active in all sufficiently late rows of the identity
can be excluded by a negative promise on any fresh such row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel FSFrame Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Γ c π X e Y R x k H : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "ω" => ZFSet.omega

private theorem meet (hg : IsGenericSet V W R H) {P : ZFSet.{u} → Prop}
    (hp : Definable1 V P) (hd : ∀ i ∈ W, ∃ j ∈ W, P j ∧ ZFSet.pair j i ∈ R) :
    ∃ j ∈ H, P j := by
  obtain ⟨j, hj, h⟩ := hg.meets _ (sep_mem_of_definable hp aleph1In_mem) fun i hi ↦ by
    obtain ⟨j, hj, hp', h⟩ := hd i hi
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, hp'⟩, h⟩
  exact ⟨j, hj, (ZFSet.mem_sep.mp h).2⟩

theorem positive (he : Labels V X e) (ho : Order W e Y R) (hg : IsGenericSet V W R H)
    (hc : X ⊆ cantorRealsIn V) (hx : x ∈ X) (hk : k ∈ ω) (h : ZFSet.pair k x ∉ Y) :
    ∃ i ∈ H, ∃ s ∈ rndBinSeqs.{u}, s ⊆ x ∧ ZFSet.pair k s ∈ pos e i := by
  have hx' := trans he.points hx
  have hk' := trans (omega_mem (M := V)) hk
  have he' := he.mem
  have ht := rndBinSeqs_mem (M := V)
  refine meet hg (by unfold pos pairFst; zfdef) fun i hi ↦ ?_
  obtain ⟨ha, hE, hnc⟩ := mem_sepP.mp (he.project_mem Y hi)
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (prod_mem omega_mem he.points)).mp hE
  have hxf := (mem_cantorRealsIn.mp (hc hx)).2
  obtain ⟨n, hn⟩ := ((Filter.eventually_all_finite (finite_section (n := k) hf)).mpr
    fun y hy ↦ eventually_separated hxf
      (mem_cantorRealsIn.mp (hc (ZFSet.pair_mem_prod.mp (hs hy)).2)).2).exists
  let s := restrict x (zfNat n)
  have hst := restrict_mem_rndBinSeqs_of_cantor hxf n
  have hsx : s ⊆ x := fun _ hz ↦ (mem_restrict.mp hz).1
  have ha' := insert_mem_finSubsetsIn (prod_mem omega_mem ht)
    (ZFSet.pair_mem_prod.mpr ⟨hk, hst⟩) ha
  obtain ⟨j, hj, hp, hq⟩ := he.realize ha' hE fun m hm t ht hmt y hy ↦ by
    rcases ZFSet.mem_insert_iff.mp hmt with hmt | hmt
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hmt
      exact fun hsy ↦ h ((hn y hy _ (isFunc_restrict hxf n) hsx hsy).symm ▸
        (ZFSet.mem_inter.mp hy).2)
    exact hnc _ hm _ ht hmt _ hy
  refine ⟨j, hj, ⟨s, hst, hsx, ?_⟩, (ho.le _ hj _ hi).mpr ?_⟩
  · rw [hp]; exact ZFSet.mem_insert _ _
  · rw [hp, hq]
    exact ⟨fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz, fun _ hz ↦ hz⟩

theorem negative (he : Labels V X e) (ho : Order W e Y R) (hg : IsGenericSet V W R H)
    (hr : Rows Γ c π) (hc : c ∈ V) (h0 : ∅ ∈ Γ) (hy : Y ∈ V) (hx : x ∈ X)
    (h : ∃ b ∈ ω, ∀ m ∈ ω, b ⊆ m → ZFSet.pair (apply c (ZFSet.pair m ∅)) x ∈ Y) :
    ∃ i ∈ H, ∃ m ∈ ω, ZFSet.pair (apply c (ZFSet.pair m ∅)) x ∈ neg e i ∩ Y := by
  have hx' := trans he.points hx
  have he' := he.mem
  refine meet hg (by unfold neg pairSnd; zfdef) fun i hi ↦ ?_
  obtain ⟨a, hE, hnc⟩ := he.parts hi
  have haf := ((mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mp a).2
  obtain ⟨b, hb, hh⟩ := h
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp hb
  let f (n : ℕ) := apply c (ZFSet.pair (zfNat n) ∅)
  have hf : Function.Injective f := fun n l h ↦ zfNat_injective (ZFSet.pair_inj.mp
    (hr.bij.1.apply_inj (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, h0⟩)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega l, h0⟩) h)).1
  obtain ⟨n, hn⟩ := ((Set.finite_lt_nat d).union
    ((finite_setOf_pair_mem haf).preimage hf.injOn)).exists_notMem
  have hn' := not_or.mp hn
  have hv := hh _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr (le_of_not_gt hn'.1))
  have hm : f n ∈ ω := hr.val (zfNat_mem_omega n) h0
  have hE' := insert_mem_finSubsetsIn (prod_mem omega_mem he.points)
    (ZFSet.pair_mem_prod.mpr ⟨hm, hx⟩) hE
  obtain ⟨j, hj, hp, hq⟩ := he.realize a hE' fun l hl s hs hls y hy ↦ by
    rcases ZFSet.mem_insert_iff.mp hy with hy | hy
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
      exact (hn'.2 ⟨s, hls⟩).elim
    exact hnc _ hl _ hs hls _ hy
  refine ⟨j, hj, ⟨_, zfNat_mem_omega n, ZFSet.mem_inter.mpr ⟨?_, hv⟩⟩, (ho.le _ hj _ hi).mpr ?_⟩
  · rw [hq]; exact ZFSet.mem_insert _ _
  · rw [hp, hq]
    exact ⟨fun _ hz ↦ hz, fun _ hz ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_inter.mp hz).1⟩

end TopologyByExample.Forcing.DiagonalQ
