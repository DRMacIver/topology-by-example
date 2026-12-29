/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Labels
public import TopologyByExample.Forcing.VariableLadders.Cover
import TopologyByExample.Forcing.Definability.Choice

/-!
# Reading the generic assignments and colourings

A generic filter fills each strip to every countable height. Its value on
a strip is a total function. Decisions of a positive table are correct in
every generic filter containing the deciding condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Edges

variable {M : CTM.{u}} {D : Edges.{u}} {G : Set ZFSet.{u}}
variable {B b c β p x : ZFSet.{u}}

theorem Valid.generic_fill (h : D.Valid M.carrier) (hB : B ∈ M.carrier) (hb : b ∈ M.carrier)
    (hG : IsGeneric (h.order hB hb) G) (hc : c ∈ b) (hβ : β ∈ aleph1In M.carrier) :
    ∃ p ∈ G, Filled p c β := by
  have hcm := trans hb hc
  have hm := trans aleph1In_mem hβ
  apply hG.meets_of_refinements (by unfold Filled; zfdef)
  intro p hp
  have hl := (h.mem_order hB hb).mp (hG.subset hp)
  obtain ⟨q, hq, hs, hf⟩ := hl.fill h hcm hc hβ
  exact ⟨q, (h.mem_order hB hb).mpr hq, (h.le hB hb).mpr ⟨hq, hl, hs⟩, hf⟩

theorem Valid.values (h : D.Valid M.carrier) (hB : B ∈ M.carrier) (hb : b ∈ M.carrier)
    (hG : IsGeneric (h.order hB hb) G) (hc : c ∈ b) :
    ∃ g ∈ (M.extend _ hG).carrier, ZFSet.IsFunc (aleph1In M.carrier) ZFSet.omega g ∧
      ∀ p ∈ G, ∀ y v, mark c y v ∈ p → apply g y = v := by
  let P := h.order hB hb
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension P
    hG.toIsFilter
  have hcm := hs (trans hb hc)
  obtain ⟨g, hm, hf, ha⟩ := exists_selector_of_definable (hs aleph1In_mem) omega_mem
    (P := fun y v ↦ ∃ p ∈ genericSet P G, mark c y v ∈ p) (by zfdef) fun y hy ↦ by
      obtain ⟨p, hp, hh⟩ := h.generic_fill hB hb hG hc (succ_mem_aleph1 hy)
      obtain ⟨v, hv, hx⟩ := hh y (ZFSet.mem_insert y y)
      exact ⟨v, hv, p, (mem_genericSet hG.subset).mpr hp, hx⟩
  refine ⟨g, hm, hf, fun p hp y v hy ↦ ?_⟩
  have hpl := (h.mem_order hB hb).mp (hG.subset hp)
  obtain ⟨q, hq, hq'⟩ := ha y (hpl.mark hy).2.1
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp ((mem_genericSet hG.subset).mp hq)
  exact ((h.mem_order hB hb).mp (hG.subset hr)).fn.2 _ _ _
    (((h.le hB hb).mp hrq).2.2 hq') (((h.le hB hb).mp hrp).2.2 hy)

theorem Valid.reads (h : D.Valid M.carrier) (hT : D.Tables M.carrier B b) (hb : b ∈ M.carrier)
    (ho : ZFSet.IsOrdinal b) (hG : IsGeneric (h.order hT.mem hb) G) (hc : c ∈ b)
    (hp : p ∈ G) :
    (Yes B c p x → ∃ t ∈ G, ZFSet.pair x t ∈ apply B c) ∧
    (No B c p x → ¬ ∃ t ∈ G, ZFSet.pair x t ∈ apply B c) := by
  have hl := (h.mem_order hT.mem hb).mp (hG.subset hp)
  constructor
  · rintro ⟨t, ht, hx, hs⟩
    have htl := (hT.earlier _ hc _ ht).larger (ho.subset_of_mem hc)
    exact ⟨t, hG.upward hp ((h.mem_order hT.mem hb).mpr htl)
      ((h.le hT.mem hb).mpr ⟨hl, htl, hs⟩), hx⟩
  · rintro hn ⟨t, ht, hx⟩
    obtain ⟨r, hr, hrp, hrt⟩ := hG.directed hp ht
    exact hn t (mem_ran.mpr ⟨x, hx⟩) hx
      (sub_function ((h.mem_order hT.mem hb).mp (hG.subset hr)).fn
        (union_inside ((h.le hT.mem hb).mp hrp).2.2 ((h.le hT.mem hb).mp hrt).2.2))

end Edges

end TopologyByExample.Forcing.VariableLadders
