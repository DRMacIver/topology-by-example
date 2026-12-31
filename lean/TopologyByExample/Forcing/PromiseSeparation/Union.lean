/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Families
public import TopologyByExample.Forcing.PromiseSeparation.Tail
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Point-countability of a union of promise families

Let `J` be an internal sequence of point-countable families of closed sets, indexed by the
countable ordinals. Suppose that through each point the members of all sufficiently late families
belong to a fixed point-countable family `F`. Then the union is point-countable. We allow the
initial terms of the sequence to be undefined and take the union on a tail.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel PartitionPromise PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I W F H J x d : ZFSet.{u}}

private theorem countable_rows (hI : I ∈ V) (hc : IsCountableIn V I) (hJ : J ∈ V)
    (hr : ∀ e ∈ I, Rows V (apply J e)) :
    ∃ H, Rows V H ∧ ∀ e ∈ I, apply J e ⊆ H := by
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  obtain ⟨f, hf, hfn, hd, ha⟩ := mkFuncIn_mem hI
    (fun e he ↦ pair_mem hB (hr e he).mem) (by zfdef)
  have hm {e : ZFSet.{u}} (he : e ∈ I) : ZFSet.pair rndBinSeqs (apply J e) ∈ ran f := by
    rw [← ha e he]
    exact mem_ran.mpr ⟨e, pair_apply_mem hfn (hd ▸ he)⟩
  have hrc := isCountableIn_ran hI hc hf (hd ▸ hfn.isFunc_dom_ran)
  refine ⟨_, rows_cuts (ran_mem hf) hrc ?_, fun e he a ha ↦ mem_cuts.mpr ?_⟩
  · intro c hc
    obtain ⟨e, he⟩ := mem_ran.mp hc
    have hei : e ∈ I := hd ▸ mem_dom.mpr ⟨_, he⟩
    exact ⟨_, _, (apply_eq_of_mem hfn he).symm.trans (ha _ hei), hr _ hei,
      fun _ h ↦ h, fun _ _ _ h _ ↦ h⟩
  · have haN := mem_nodeSets.mpr ⟨trans (hr _ he).mem ha, (hr _ he).sub _ ha⟩
    exact ⟨haN, _, mem_nodeSets.mpr ⟨hB, fun _ h ↦ h⟩, _, (hr _ he).mem_families,
      hm he, _, ha, fun _ ht ↦ (and_iff_left ht).symm⟩

private theorem list_of_cover (hr : Rows V H) (hx : x ∈ V) (hp : IsPoint x)
    (h : ∀ a ∈ F, Branch a x → a ∈ H) : ∃ L ∈ V, Lists F x L := by
  obtain ⟨L, hL, hl, hu⟩ := hr.count x hx hp
  refine ⟨_, inter_mem hL (prod_mem omega_mem hr.mem), fun a ha hb ↦ ?_,
    fun n hn a _ b _ h1 h2 ↦ ?_⟩
  · obtain ⟨n, hn, hna⟩ := hl a (h a ha hb) hb
    exact ⟨n, hn, ZFSet.mem_inter.mpr ⟨hna, ZFSet.pair_mem_prod.mpr ⟨hn, h _ ha hb⟩⟩⟩
  · obtain ⟨h1, h3⟩ := ZFSet.mem_inter.mp h1
    obtain ⟨h2, h4⟩ := ZFSet.mem_inter.mp h2
    exact hu n hn _ (ZFSet.pair_mem_prod.mp h3).2 _ (ZFSet.pair_mem_prod.mp h4).2 h1 h2

/-- Point-countability survives a union when each point eventually sees only members of `F`. -/
theorem rows_of_tail (hW : W = aleph1In V) (hd : d ∈ W) (hJ : J ∈ V) (hF : Rows V F)
    (hr : ∀ e ∈ W, e ∉ d → Rows V (apply J e))
    (hb : ∀ x ∈ V, IsPoint x → OnTail W fun e ↦ ∀ a ∈ apply J e, Branch a x → a ∈ F) :
    ∃ H, Rows V H ∧ ∀ a, a ∈ H ↔ ∃ e ∈ W, e ∉ d ∧ a ∈ apply J e := by
  have hWV : W ∈ V := hW ▸ aleph1In_mem
  have hdV := trans hWV hd
  let H := ZFSet.sep (fun a ↦ ∃ e ∈ W, e ∉ d ∧ a ∈ apply J e) (nodeSets V)
  have hH : H ∈ V := sep_mem_of_definable (by zfdef) nodeSets_mem
  have hm (a) : a ∈ H ↔ ∃ e ∈ W, e ∉ d ∧ a ∈ apply J e := by
    rw [ZFSet.mem_sep]
    refine and_iff_right_of_imp ?_
    rintro ⟨e, he, hen, ha⟩
    exact (mem_families.mp (hr _ he hen).mem_families).2 ha
  refine ⟨H, ⟨hH, fun a ha ↦ (mem_nodeSets.mp (ZFSet.mem_sep.mp ha).1).2,
    fun a ha ↦ ?_, fun x hx hp ↦ ?_⟩, hm⟩
  · obtain ⟨e, he, hen, ha⟩ := (hm a).mp ha
    exact (hr _ he hen).pre _ ha
  · obtain ⟨β, hβ, hb⟩ := hb x hx hp
    have hβV := trans hWV hβ
    have hI : ZFSet.sep (fun e ↦ e ∉ d) β ∈ V := sep_mem_of_definable (by zfdef) hβV
    have hc := isCountableIn_of_subset hI hβV ZFSet.sep_subset
      (isCountableIn_of_mem_aleph1In (hW ▸ hβ))
    have ho : W.IsOrdinal := hW ▸ isOrdinal_aleph1In
    obtain ⟨U, hu, hs⟩ := countable_rows hI hc hJ fun e he ↦
      hr e (ho.isTransitive β hβ (ZFSet.mem_sep.mp he).1) (ZFSet.mem_sep.mp he).2
    refine list_of_cover (hu.union hF) hx hp fun a ha hax ↦ ?_
    obtain ⟨e, he, hen, ha⟩ := (hm a).mp ha
    by_cases heβ : e ∈ β
    · exact ZFSet.mem_union.mpr (.inl (hs _ (ZFSet.mem_sep.mpr ⟨heβ, hen⟩) ha))
    · exact ZFSet.mem_union.mpr (.inr (hb _ he heβ _ ha hax))

end TopologyByExample.Forcing.PromiseSeparation
