/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.UltraFamily
public import TopologyByExample.Forcing.Internal.Compacta.SequentialLimits
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice

/-!
# Real sequences and families of represented points

A set of pairs of natural numbers determines a sequence of reals by taking rows.
Compose this sequence with the indexing function of a represented family. When the
family is sequentially closed in a sequentially compact space, some subsequence
converges to another represented point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {d : S.Sequence} {H : S.Part} {s n t : ZFSet.{u}}

/-- The `n`-th real of a sequence coded by a set of pairs. -/
def realRow (s n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun m ↦ ZFSet.pair n m ∈ s) ZFSet.omega

derive_zf realRow

theorem realRow_mem (hs : s ∈ M) (hn : n ∈ ZFSet.omega) :
    realRow s n ∈ powersetIn M ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨by in_model, ZFSet.sep_subset⟩

theorem eq_realRow (ht : t ∈ powersetIn M ZFSet.omega)
    (he : ∀ m ∈ ZFSet.omega, m ∈ t ↔ ZFSet.pair n m ∈ s) : t = realRow s n := by
  apply ZFSet.ext
  intro m
  rw [realRow, ZFSet.mem_sep]
  constructor
  · intro h
    have hm := ((mem_powersetIn omega_mem).mp ht).2 h
    exact ⟨hm, (he m hm).mp h⟩
  · exact fun h ↦ (he m h.1).mpr h.2

/-- A subsequence of the coded sequence of points converges inside `H`. -/
theorem UltraFamily.subsequence (p : UltraFamily d H)
    (hc : SeqCompact M S.carrier S.opens) (hh : SeqClosed M S.carrier S.opens H.val)
    (hs : s ∈ M) :
    ∃ b ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega b ∧
      ∃ i ∈ powersetIn M ZFSet.omega, ∀ U ∈ S.opens, apply p.points i ∈ U →
        OnTail b fun n ↦ apply p.points (realRow s n) ∈ U := by
  obtain ⟨q, hq, hqf, he⟩ := exists_selector_of_definable
    (P := fun n x ↦ x = apply p.points (realRow s n)) omega_mem H.mem (by in_model)
    fun _ hn ↦ ⟨_, p.mem (realRow_mem hs hn), rfl⟩
  obtain ⟨b, hb, hi, x, hx, h⟩ := hc q ((mem_funsIn omega_mem S.carrier_mem).mpr
    ⟨hq, isFunc_mono hqf H.subset⟩)
  have hy := hh.mem_of_subsequence H.mem ((mem_funsIn omega_mem H.mem).mpr ⟨hq, hqf⟩)
    hb hi hx h
  obtain ⟨i, hi', rfl⟩ := p.index hy
  refine ⟨b, hb, hi, i, hi', fun U hu hxu ↦ ?_⟩
  obtain ⟨k, hk, ht⟩ := h U hu hxu
  refine ⟨k, hk, fun n hn hkn ↦ ?_⟩
  simpa only [he n (hi.1 hn)] using ht n hn hkn

end TopologyByExample.Forcing.Internal
