/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Unions
public import TopologyByExample.OpenProblems.Resolved.FinalRows.ExtendRow

/-!
# Realizing vertical patterns

First extend along a countable chain until each specified row is active.
A fresh column then gives room for the prescribed values without imposing
any new test on the old rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B p a w y I i J D : ZFSet.{u}} {hy : Y ∈ V} {hi : I ∈ V}

theorem activate_many (hp : p ∈ (order hy).P)
    (hj : J ∈ cntSubsetsIn V (aleph1In V)) (hym : y ∈ Y) :
    ∃ q, (order hy).Le q p ∧ ∀ r ∈ J, Active (fst q) r := by
  obtain ⟨hm, hsub, hc⟩ := (mem_cntSubsetsIn aleph1In_mem).mp hj
  have hd : Definable2 V (fun r q ↦ Active (fst q) r) := by
    unfold Active
    zfdef [definable_fst (V := V)] <;> exact fun _ h ↦ fst_mem h
  obtain ⟨f, hf, hfn, h0, hlo, ht⟩ := meet _ hp hm hc hd fun r hr b hb ↦ by
    obtain ⟨q, hl, he⟩ := coordinate hb (hsub hr) hym
    exact ⟨q, hl, active_of_dom (mem_dom.mpr ⟨y, he⟩)⟩
  have h := Systems.of_sequence hfn hlo
  have hp' : p ∈ ran f := (ran_omega hfn).mpr ⟨0, h0⟩
  refine ⟨_, h.le (ran_mem hf) (hasInjectionIn_ran_of_func omega_mem hf hfn) hp', fun r hr ↦ ?_⟩
  rw [fst_pair]
  obtain ⟨q, hq, hh⟩ := ht r hr
  exact hh.mono (h.graph hq)

theorem Good.fresh_column (h : Good V (ZFSet.prod I ZFSet.omega) F B) (hi : I ∈ V)
    (hu : ¬ IsCountableIn V I) (hd : D ∈ cntSubsetsIn V I) :
    ∃ i ∈ I, i ∉ D ∧ i ∉ dom (ran (dom F)) := by
  obtain ⟨hm, -, hc⟩ := (mem_cntSubsetsIn hi).mp hd
  have hm' := ran_mem (dom_mem h.fm)
  have hsmall := dom_countable hm' (ran_countable (dom_mem h.fm) h.fc)
  by_contra! hn
  apply hu
  refine isCountableIn_of_subset hi (union_mem hm (dom_mem hm')) ?_
    (isCountableIn_union hm (dom_mem hm') hc hsmall)
  intro i hi'
  exact ZFSet.mem_union.mpr (or_iff_not_imp_left.mpr (hn i hi'))

/-- Position of the bit indexed by a pair consisting of a row and an integer. -/
def slot (i a : ZFSet.{u}) := ZFSet.pair (fst a) (ZFSet.pair i (snd a))

theorem slot_pair (i r n : ZFSet.{u}) :
    slot i (ZFSet.pair r n) = ZFSet.pair r (ZFSet.pair i n) := by
  rw [slot, fst_pair, snd_pair]

theorem Good.column (h : Good V (ZFSet.prod I ZFSet.omega) F B) (hi : I ∈ V)
    (hj : J ∈ cntSubsetsIn V (aleph1In V)) (ha : ∀ r ∈ J, Active F r)
    (hw : w ∈ funsIn V (ZFSet.prod J ZFSet.omega) (zfNat 2))
    (him : i ∈ I) (ho : i ∉ dom (ran (dom F))) :
    ∃ G, Good V (ZFSet.prod I ZFSet.omega) G B ∧ F ⊆ G ∧ Records G i w := by
  obtain ⟨hm, hs, hc⟩ := (mem_cntSubsetsIn aleph1In_mem).mp hj
  obtain ⟨hwm, hwf⟩ := (mem_funsIn (prod_mem hm omega_mem) two_mem).mp hw
  have him' := trans hi him
  have hwc := graph_countable hwm hwf.1 (by
    rw [dom_eq_of_isFunc hwf]
    exact isCountableIn_prod hm omega_mem hc isCountableIn_omega)
  have hd : Definable2 V fun x z ↦ z = move (slot i) x := by
    unfold move slot
    zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
      first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h
  have hslot (x) (hx : x ∈ dom w) :
      slot i x ∈ ZFSet.prod (aleph1In V) (ZFSet.prod I ZFSet.omega) := by
    rw [dom_eq_of_isFunc hwf] at hx
    obtain ⟨r, hr, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    rw [slot_pair]
    exact ZFSet.pair_mem_prod.mpr ⟨hs hr, ZFSet.pair_mem_prod.mpr ⟨him, hn⟩⟩
  have hinj (x) (hx : x ∈ dom w) (y) (hy : y ∈ dom w) (e : slot i x = slot i y) : x = y := by
    rw [dom_eq_of_isFunc hwf] at hx hy
    obtain ⟨r, -, n, -, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨s, -, m, -, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [slot_pair, slot_pair] at e
    obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp e
    rw [(ZFSet.pair_inj.mp he).2]
  have hfresh (x) (_ : x ∈ dom w) (he : slot i x ∈ dom F) : False :=
    ho (mem_dom.mpr ⟨snd x, mem_ran.mpr ⟨fst x, he⟩⟩)
  obtain ⟨G, hW, hG⟩ := h.write hwm hwc hwf.1 (isFunction_of_isFunc hwf)
    hd hslot hinj hfresh (prod_mem hi omega_mem)
  have hact (r) (hr : Active G r) : Active F r := by
    obtain ⟨z, hz, rfl⟩ := hr
    rcases (hW z).mp hz with h' | ⟨u, hu, rfl⟩
    · exact ⟨_, h', rfl⟩
    obtain ⟨x, hx, c, -, rfl⟩ := ZFSet.mem_prod.mp (hwf.1 hu)
    obtain ⟨r, hr, n, -, rfl⟩ := ZFSet.mem_prod.mp hx
    rw [move_pair, slot_pair, fst_pair, fst_pair]
    exact ha _ hr
  refine ⟨G, hG ?_, hW.sub, fun _ hz ↦ hW.put hz⟩
  intro b hb a ha he k hk
  obtain ⟨n, hn, hkn, hh⟩ := h.valid b hb a ha (he.mono hact) k hk
  exact ⟨n, hn, hkn, hh.mono hW.sub⟩

theorem column (hp : p ∈ (order (prod_mem hi omega_mem)).P) (hu : ¬ IsCountableIn V I)
    (hj : J ∈ cntSubsetsIn V (aleph1In V))
    (hw : w ∈ funsIn V (ZFSet.prod J ZFSet.omega) (zfNat 2)) (hd : D ∈ cntSubsetsIn V I) :
    ∃ q, (order (prod_mem hi omega_mem)).Le q p ∧ ∃ i ∈ I, i ∉ D ∧ Records (fst q) i w := by
  obtain ⟨i, hi', -⟩ := (good hp).fresh_column hi hu hd
  obtain ⟨q, hl, hq⟩ := activate_many hp hj
    (ZFSet.pair_mem_prod.mpr ⟨hi', zfNat_mem_omega 0⟩)
  have h := good hl.mem_left
  obtain ⟨j, hj', hne, ho⟩ := h.fresh_column hi hu hd
  obtain ⟨G, hg, hsub, he⟩ := h.column hi hj hq hw hj' ho
  refine ⟨_, (le_iff.mpr ⟨hg.mem (prod_mem hi omega_mem), hl.mem_left, ?_⟩).trans hl,
    _, hj', hne, ?_⟩
  · rw [fst_pair, snd_pair]
    exact ⟨hsub, subset_rfl⟩
  rwa [fst_pair]

end TopologyByExample.Forcing.FinalRows
