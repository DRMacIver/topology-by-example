/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Total
public import TopologyByExample.Forcing.RandomEscape.Support

/-!
# Conditions fixed by a change of the iteration

An unchanged coordinate reads its tree name at the same string on both
sides. Induction on the stage therefore fixes any family of conditions
that avoids the changed coordinate and contains the witnesses read by
its tree names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape.Change

open TransitiveModel

variable {M : CTM.{u}} {α p A Y : ZFSet.{u}}

private theorem fixes_of_closed (c : Change M) (Q : ZFSet.{u} → ZFSet.{u} → Prop)
    (hQ : ∀ α, Stage M α → ∀ p, Q α p → ∀ i ∈ α, ∀ x, ZFSet.pair i x ∈ p →
      i ≠ c.atStage ∧ ∀ s ∈ rndBinSeqs, ∀ t ∈ apply (apply (apply c.e i) x) s, Q i t)
    (ha : Stage M α) (hp : p ∈ fsDomain M.carrier α) (hq : Q α p) : c.Links p p := by
  refine ZFSet.mem_wf.induction (C := fun α ↦ Stage M α →
    ∀ p ∈ fsDomain M.carrier α, Q α p → c.Links p p) α (fun α ih ha p hp hq ↦ ?_) ha p hp hq
  have hm : Moves c.e c.atStage flipGraph c.rel p p := by
    intro i x hx
    refine ⟨x, mem_ran.mpr ⟨i, hx⟩, hx, ?_⟩
    by_cases hx0 : x = ∅
    · subst x
      exact (c.twin_zero i).1
    obtain ⟨hi, hxl⟩ := ZFSet.pair_mem_prod.mp (((mem_fsDomain ha.mem).mp hp).2.1 hx)
    obtain ⟨hne, hclosed⟩ := hQ α ha p hq i hi x hx
    have hi' := ha.earlier hi
    have hd := fsDomain_mem hi'.mem
    have ht := apply_mem_codomain (c.stage i (ha.sub hi)).2.2.1 hxl
    have htf := ((mem_funsIn rndBinSeqs_mem (cntSubsetsIn_mem hd)).mp ht).2
    refine label_of_rows (ha.sub hi) hx0 hx0 ?_
    intro s B hb s' B' hb' hss t htB
    rcases hss with ⟨he, _⟩ | ⟨_, rfl⟩
    · exact (hne he).elim
    obtain rfl := (isFunction_of_isFunc htf).2 s B B' hb hb'
    obtain ⟨hs, hB⟩ := ZFSet.pair_mem_prod.mp (htf.1 hb)
    refine ⟨t, htB, ih i hi hi' t (((mem_cntSubsetsIn hd).mp hB).2.1 htB) (hclosed s hs t ?_)⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc htf) hb]
  have hp' := fsDomain_mono ha.mem aleph2In_mem ha.sub hp
  exact of_moves hp' hp' hm hm

/-- A change fixes every condition on a segment preceding its coordinate. -/
theorem fixes_before (c : Change M) (ha : Stage M α) (h : c.atStage ∉ α)
    (hp : p ∈ fsDomain M.carrier α) : c.Links p p := by
  refine c.fixes_of_closed (fun α _ ↦ c.atStage ∉ α) ?_ ha hp h
  intro β hβ q hd i hi x _
  exact ⟨fun he ↦ hd (he ▸ hi), fun _ _ _ _ h ↦ hd (hβ.ord.isTransitive _ hi h)⟩

/-- A change outside a hereditary support fixes all the original conditions. -/
theorem fixes_support (c : Change M)
    (hY : Y ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)))
    (h : Hereditary c.e A Y) (hd : c.atStage ∉ dom (ZFSet.sUnion Y)) (hp : p ∈ A) :
    c.Links p p := by
  have hpY := h.1 hp
  have hp' := ((mem_cntSubsetsIn (fsDomain_mem aleph2In_mem)).mp hY).2.1 hpY
  refine c.fixes_of_closed (fun _ p ↦ p ∈ Y) ?_ (ZFSet.mem_insert _ _) hp' hpY
  intro α _ q hq i _ x hx
  refine ⟨?_, h.2 q hq i x hx⟩
  rintro rfl
  exact hd (mem_dom.mpr ⟨x, ZFSet.mem_sUnion.mpr ⟨q, hq, hx⟩⟩)

end TopologyByExample.Forcing.RandomEscape.Change
