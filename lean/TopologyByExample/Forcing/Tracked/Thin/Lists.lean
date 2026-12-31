/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Thin.Cluster
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countably many representative decisions for the P-ideal order

For each finite subset of a chosen support take a countable dense set
of the points attainable while avoiding it. One decision for each of
these points is sufficient for the subsequent fusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Thin

open TransitiveModel ThinSets
open FarRelationRows (fst definable_fst fst_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {X I : ZFSet.{u}}
  {D p q c f : ZFSet.{u}}

variable (S : IsPIdeal V X I)

private theorem representatives (hT : T.Internal V) (hh : T.HS V)
    (hD : D ∈ V) (hq : q ∈ S.poset.P) (hc : c ∈ V) (hf : f ∈ V) :
    ∃ d ∈ cntSubsetsIn V D, ∀ U ∈ T.B, (∃ x ∈ T.X, x ∈ U ∧ Decision S D q c f x) →
      ∃ y ∈ T.X, y ∈ U ∧ Decision S d q c f y := by
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hqV := trans hP hq
  let Y := ZFSet.sep (Decision S D q c f) T.X
  have hY : Y ∈ V := sep_mem_of_definable
    (by unfold Decision; zfdef [hL, definable_fst] <;> exact fun _ ↦ fst_mem) hT.x_mem
  obtain ⟨A, hA, hs, hcnt, hden⟩ := hh Y hY ZFSet.sep_subset
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hA hD
    (P := fun y z ↦ ∃ s ∈ S.poset.P, S.poset.Le s q ∧ z = ZFSet.pair s y ∧
      ∀ i ∈ fst s, i ∉ fst q → i ∈ c ∧ i ∉ f)
    (by zfdef [hL, definable_fst] <;> exact fun _ ↦ fst_mem) fun y hy ↦ by
      obtain ⟨-, s, hs, hsq, hsy, ha⟩ := ZFSet.mem_sep.mp (hs hy)
      exact ⟨_, hsy, s, hs, hsq, rfl, ha⟩
  refine ⟨ran g, (mem_cntSubsetsIn hD).mpr ⟨ran_mem hg, ran_subset_of_isFunc hgf,
    isCountableIn_ran hA hcnt hg hgf⟩, ?_⟩
  rintro U hU ⟨x, hx, hxU, h⟩
  obtain ⟨y, hy, hyU⟩ := hden x (ZFSet.mem_sep.mpr ⟨hx, h⟩) U hU hxU
  obtain ⟨s, hsp, hsq, he, ha⟩ := hgs y hy
  exact ⟨y, ZFSet.sep_subset (hs hy), hyU, s, hsp, hsq, he ▸ apply_mem_ran_of_isFunc hgf hy, ha⟩

theorem exists_list (hT : T.Good V) (hC : T.Close V) (hp : p ∈ T.R) (hD : D ∈ V)
    (hq : q ∈ S.poset.P) (hl : ∀ s ∈ S.poset.P, T.Reaches S.poset p D s) :
    ∃ β ∈ aleph1In V, ∃ c ∈ I, ∃ d ∈ cntSubsetsIn V D,
      ∀ x ∈ T.X, T.At p β x → Limit T S d q x c := by
  obtain ⟨β, hβ, c, hc, hh⟩ := exists_support S hT hC hp hD hq hl
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hqV := trans hP hq
  have hcV := trans S.mem hc
  have hX := hT.x_mem
  have hB := hT.b_mem
  have hd : Definable2 V fun f d ↦ ∀ U ∈ T.B, (∃ x ∈ T.X, x ∈ U ∧ Decision S D q c f x) →
      ∃ y ∈ T.X, y ∈ U ∧ Decision S d q c f y := by
    unfold Decision
    zfdef [hL, definable_fst] <;> exact fun _ ↦ fst_mem
  obtain ⟨d, hd, hs, hdc, hh'⟩ := Space.collect (finSubsetsIn_mem hcV)
    (isCountableIn_finSubsetsIn hcV (S.countable hc)) hD hd fun _ hf ↦
      representatives S hT.toInternal (Space.hs_of_close hT hC) hD hq hcV
        (mem_of_mem_finSubsetsIn hcV hf)
  refine ⟨β, hβ, c, hc, d, (mem_cntSubsetsIn hD).mpr ⟨hd, hs, hdc⟩,
    fun x hx hxa U hU hxU f hf ↦ ?_⟩
  have hcf : c ∩ f ∈ finSubsetsIn V c := mem_finSubsetsIn_of_finite hcV
    ((finite_of_mem_finSubsetsIn S.space hf).subset fun _ hx ↦ zfInter_subset_right hx)
    zfInter_subset_left
  obtain ⟨e, he, hr⟩ := hh' _ hcf
  obtain ⟨y, hy, hyU, s, hsp, hsq, hsy, ha⟩ :=
    hr U hU (hh x hx hxa U hU hxU _ (mem_finSubsetsIn_of_subset S.space hf zfInter_subset_right))
  refine ⟨y, hy, hyU, s, hsp, hsq, he hsy, fun i hi hn ↦ ?_⟩
  obtain ⟨hic, hi'⟩ := ha i hi hn
  exact ⟨hic, fun hif ↦ hi' (ZFSet.mem_inter.mpr ⟨hic, hif⟩)⟩

end TopologyByExample.Forcing.Tracked.Thin
