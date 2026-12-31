/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Write
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Requests

/-!
# Adding one row preserves all promises

Restrict a finite assignment to the old active rows. For a list assigned
to the new row, a request supplies an arbitrarily late old hit together
with a compatible witness on the new row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F G B a b d L t r s k : ZFSet.{u}} {hy : Y ∈ V}

theorem Writes.active (hw : Writes F G t (ZFSet.pair r)) {i : ZFSet.{u}} (ha : Active G i)
    (hi : i ≠ r) : Active F i := by
  obtain ⟨z, hz, rfl⟩ := ha
  rcases (hw z).mp hz with h | ⟨w, -, rfl⟩
  · exact ⟨_, h, rfl⟩
  exact (hi (by rw [move, fst_pair, fst_pair])).elim

theorem Writes.contains (hw : Writes F G t (ZFSet.pair r)) (hs : s ⊆ t) :
    Contains G r s := fun _ hz ↦ hw.put (hs hz)

theorem mem_assignments (hy : Y ∈ V) : a ∈ assignments V Y ↔ a ∈ V ∧
    a ⊆ ZFSet.prod (aleph1In V) (lists V (patterns V Y)) ∧ IsFunction a ∧
      IsFiniteIn V (dom a) :=
  mem_finPartialFunsIn aleph1In_mem (lists_mem (patterns_mem hy))

theorem Good.restricted (h : Good V Y F B) (hy : Y ∈ V)
    (ha : a ∈ assignments V Y) (he : Eligible G b a) :
    restrict a (dom (dom F)) ∈ assignments V Y ∧
      Eligible F b (restrict a (dom (dom F))) := by
  obtain ⟨hm, hs, hf, hc⟩ := (mem_assignments hy).mp ha
  have hm' := restrict_mem hm (dom_mem (dom_mem h.fm))
  have hs' : restrict a (dom (dom F)) ⊆ a := fun _ hz ↦ (mem_restrict.mp hz).1
  refine ⟨(mem_assignments hy).mpr ⟨hm', fun _ hz ↦ hs (hs' hz), isFunction_restrict hf,
    isFiniteIn_of_subset (dom_mem hm') (dom_mem hm) (finSeqs_subset_dom_of_subset hs') hc⟩,
    fun z hz ↦ ⟨?_, (he z (hs' hz)).2⟩⟩
  obtain ⟨-, i, hi, l, rfl⟩ := mem_restrict.mp hz
  rw [fst_pair]
  exact active_of_dom hi

theorem Good.in_family (h : Good V Y F B) (hb : b ∈ B) (hl : L ∈ snd b) :
    L ∈ ZFSet.sUnion (ran B) := by
  obtain ⟨i, -, A, -, rfl⟩ := ZFSet.mem_prod.mp (h.bp hb)
  rw [snd_pair] at hl
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hb⟩, hl⟩

theorem Good.request (h : Good V Y F B) (hy : Y ∈ V) (hb : b ∈ B)
    (ha : a ∈ assignments V Y) (he : Eligible F b a) (hl : L ∈ snd b) (hk : k ∈ ZFSet.omega) :
    ZFSet.pair a (ZFSet.pair L k) ∈ requests V F B := by
  have hm := prod_mem (dom_mem (dom_mem h.fm)) (sUnion_mem (ran_mem h.bm))
  obtain ⟨ham, -, haf, hac⟩ := (mem_assignments hy).mp ha
  refine ZFSet.pair_mem_prod.mpr ⟨(mem_finSubsetsIn hm).mpr ⟨ham, fun z hz ↦ ?_,
    isFiniteIn_of_isFunction_dom_finite ham haf hac⟩,
    ZFSet.pair_mem_prod.mpr ⟨h.in_family hb hl, hk⟩⟩
  obtain ⟨i, l, rfl⟩ := haf.1 z hz
  have hz' := he _ hz
  rw [fst_pair, snd_pair] at hz'
  exact ZFSet.pair_mem_prod.mpr ⟨h.active_iff.mp hz'.1, h.in_family hb hz'.2.2⟩

theorem Good.row_valid (h : Good V Y F B) (hy : Y ∈ V)
    (hw : Writes F G t (ZFSet.pair r)) (ht : ∀ d ∈ requests V F B, Settles F d t) :
    Valid (assignments V Y) G B := by
  intro b hb a ha he k hk
  obtain ⟨ha', he'⟩ := h.restricted hy ha he
  have hf := ((mem_assignments hy).mp ha).2.2.1
  have ho : Often F (restrict a (dom (dom F))) := h.valid _ hb _ ha' he'
  by_cases hr : r ∈ dom a
  · obtain ⟨L, hl⟩ := mem_dom.mp hr
    have hL : L ∈ snd b := by simpa only [snd_pair] using (he _ hl).2.2
    have hs := ht _ (h.request hy hb ha' he' hL hk)
    simp only [Settles, fst_pair, snd_pair] at hs
    obtain ⟨n, hn, hkn, hh, v, hv, heq, hv'⟩ := hs ho
    refine ⟨n, hn, hkn, fun z hz ↦ ?_⟩
    obtain ⟨i, l, rfl⟩ := hf.1 z hz
    by_cases hi : i = r
    · subst i
      obtain rfl := hf.2 _ _ _ hl hz
      rw [fst_pair, snd_pair]
      exact ⟨v, hv, heq, hw.contains hv'⟩
    have hi' : Active G i := by simpa only [fst_pair] using (he _ hz).1
    exact hh.mono hw.sub _ (pair_mem_restrict.mpr ⟨hz, h.active_iff.mp (hw.active hi' hi)⟩)
  obtain ⟨n, hn, hkn, hh⟩ := ho k hk
  refine ⟨n, hn, hkn, fun z hz ↦ ?_⟩
  obtain ⟨i, l, rfl⟩ := hf.1 z hz
  have hi : i ≠ r := fun heq ↦ hr (heq ▸ mem_dom.mpr ⟨_, hz⟩)
  have hi' : Active G i := by simpa only [fst_pair] using (he _ hz).1
  exact hh.mono hw.sub _ (pair_mem_restrict.mpr ⟨hz, h.active_iff.mp (hw.active hi' hi)⟩)

end TopologyByExample.Forcing.FinalRows
