/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Strict
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.Preservation.CCCClubs
import TopologyByExample.Forcing.Square.Closure

/-!
# Splitting a condition of the NSV product

At an unused copy of a club, place the same triple in opposite sides of
two refinements. Each refinement is allowed since its other side is empty.
A single hit of the basic set on the Cohen real makes them incompatible.

The insertion argument uses the finite partial functions of
`NSVGammaNModel`.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under the
direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {B c C n q t : ZFSet.{u}}

private theorem product_insert (hq : q ∈ nsvProdP M B c)
    (hC : C ∈ clubsIn M) (hn : n ∈ ZFSet.omega) (hfresh : ZFSet.pair C n ∉ dom q)
    {F H : ZFSet.{u}} (hf : F ∈ finSubsetsIn M (nsvAllTriples M))
    (hh : H ∈ finSubsetsIn M (nsvAllTriples M)) (hft : F ⊆ nsvTriplesIn M C)
    (hht : H ⊆ nsvTriplesIn M C) (he : F = ∅ ∨ H = ∅) :
    let r := insert (ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F H)) q
    ZFSet.pair r q ∈ nsvProdLe M B c := by
  intro r
  obtain ⟨hr, hbad⟩ := mem_nsvProdP.mp hq
  obtain ⟨hd, ht⟩ := mem_nsvProdRaw.mp hr
  obtain ⟨hm, hs, hfn, hfin⟩ :=
    (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp hd
  have hi : ZFSet.pair C n ∈ nsvProdIdx M := ZFSet.pair_mem_prod.mpr ⟨hC, hn⟩
  have hv : ZFSet.pair F H ∈ nsvAllConds M := ZFSet.pair_mem_prod.mpr ⟨hf, hh⟩
  have him := trans nsvProdIdx_mem hi
  have hraw : r ∈ nsvProdRaw M := by
    refine mem_nsvProdRaw.mpr ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr
      ⟨insert_mem (pair_mem him (trans nsvAllConds_mem hv)) hm, fun z hz ↦ ?_,
        isFunction_insert_pair hfn hfresh, ?_⟩, fun i _ D k heq A E h ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact ZFSet.pair_mem_prod.mpr ⟨hi, hv⟩
      · exact hs hz
    · rw [dom_insert_pair]
      exact isFiniteIn_insert him (dom_mem hm) hfin
    · rcases ZFSet.mem_insert_iff.mp h with he | h
      · obtain ⟨hei, hev⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (heq.symm.trans hei)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hev
        exact ⟨hft, hht⟩
      · exact ht i (mem_dom.mpr ⟨_, h⟩) D k heq A E h
  have hrp : r ∈ nsvProdP M B c := by
    refine mem_nsvProdP.mpr ⟨hraw, fun m h ↦ ?_⟩
    obtain ⟨hm, i, A, E, hp, a, ha, e, he', hhits⟩ := ZFSet.mem_sep.mp h
    rcases ZFSet.mem_insert_iff.mp hp with hp | hp
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hp).2
      rcases he with rfl | rfl
      · exact (ZFSet.notMem_empty a ha).elim
      · exact (ZFSet.notMem_empty e he').elim
    exact hbad m (ZFSet.mem_sep.mpr ⟨hm, i, A, E, hp, a, ha, e, he', hhits⟩)
  exact mem_nsvProdLe.mpr ⟨hrp, hq, fun i A E hp ↦
    ⟨A, E, ZFSet.mem_insert_of_mem _ hp, fun _ h ↦ h, fun _ h ↦ h⟩⟩

theorem product_splits (hMN : M ⊆ N) (hB : B ∈ M) (hc : c ∈ N)
    (hC : C ∈ clubsIn M) (ht : t ∈ nsvTriplesIn M C)
    (hn : n ∈ ZFSet.omega) (hcn : n ∈ c) (hh : NSVBasicHit B t n) :
    (nsvProdPoset M N hMN hB hc).Splits := by
  intro q hq
  have hd := (mem_nsvProdRaw.mp (mem_nsvProdP.mp hq).1).1
  have hf := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp hd).2.2.2
  obtain ⟨k, hk, -⟩ := exists_nat_notMem_pair_dom hf C C
  have ht' : t ∈ nsvAllTriples M := (ZFSet.mem_sep.mp ht).1
  have htm := trans nsvAllTriples_mem ht'
  have hs : insert t ∅ ∈ finSubsetsIn M (nsvAllTriples M) := by
    refine (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨insert_mem htm (empty_mem _), ?_,
      isFiniteIn_insert htm (empty_mem _) isFiniteIn_empty⟩
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact ht'
    · exact (ZFSet.notMem_empty x hx).elim
  have he : ∅ ∈ finSubsetsIn M (nsvAllTriples M) :=
    (mem_finSubsetsIn nsvAllTriples_mem).mpr
      ⟨empty_mem _, ZFSet.empty_subset _, isFiniteIn_empty⟩
  have hsub : insert t ∅ ⊆ nsvTriplesIn M C := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact ht
    · exact (ZFSet.notMem_empty x hx).elim
  have hl := product_insert hq hC (zfNat_mem_omega k) hk hs he hsub (ZFSet.empty_subset _)
    (Or.inr rfl)
  have hr := product_insert hq hC (zfNat_mem_omega k) hk he hs (ZFSet.empty_subset _) hsub
    (Or.inl rfl)
  have hleft := (mem_nsvProdLe.mp hl).1
  have hright := (mem_nsvProdLe.mp hr).1
  refine ⟨_, hleft, _, hright, hl, hr, fun h ↦ ?_⟩
  refine (nsvProdPoset_compat_iff hMN hB hc hleft hright).mp h n ?_ hcn
  exact ZFSet.mem_sep.mpr ⟨hn, ZFSet.pair C (zfNat k), insert t ∅, ∅, ∅, insert t ∅,
    ZFSet.mem_insert _ _, ZFSet.mem_insert _ _,
    Or.inl ⟨t, ZFSet.mem_insert _ _, t, ZFSet.mem_insert _ _, hh, hh⟩⟩

end TopologyByExample.Forcing.Signed
