/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Inner

/-!
# A full isomorphism excluding the listed maps

At each stage rule out the next candidate and fill a larger level. The
recorded bounds are cofinal, so the final graph covers all reals in both
directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T H E i f : ZFSet.{u}}

local notation "κ" => aleph2In V

private theorem initial (ht : Filtration V T) : ∃ H, State V T H := by
  have h0 : ∅ ∈ κ := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hm := ht.stage_mem h0
  let A := apply T ∅
  let H := ZFSet.pairSep Eq A A
  have hh : H ∈ V := pairSep_mem (by zfdef) hm hm
  have he {x : ZFSet.{u}} (hx : x ∈ A) : ZFSet.pair x x ∈ H := pair_mem_pairSep.mpr ⟨hx, hx, rfl⟩
  have hd : dom H = A := by
    ext a
    refine ⟨fun h ↦ ?_, fun ha ↦ mem_dom.mpr ⟨_, he ha⟩⟩
    obtain ⟨_, h⟩ := mem_dom.mp h
    exact (pair_mem_pairSep.mp h).1
  have hr : ran H = A := by
    ext a
    refine ⟨fun h ↦ ?_, fun ha ↦ mem_ran.mpr ⟨_, he ha⟩⟩
    obtain ⟨_, h⟩ := mem_ran.mp h
    exact (pair_mem_pairSep.mp h).2.1
  have hI : Iso V H := by
    refine ⟨fun p hp ↦ ?_, he (ht.zero _ h0), fun {a b} h ↦ ?_,
      fun {a b c d} h h' ↦ ?_, fun {a b c d} h h' ↦ ?_⟩
    · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ht.sub h0 hx, ht.sub h0 hy⟩
    · obtain ⟨ha, -, rfl⟩ := pair_mem_pairSep.mp h
      exact he (ht.compl _ h0 _ ha)
    · obtain ⟨ha, -, rfl⟩ := pair_mem_pairSep.mp h
      obtain ⟨hc, -, rfl⟩ := pair_mem_pairSep.mp h'
      exact he (ht.join _ h0 _ ha _ hc)
    · obtain ⟨-, -, rfl⟩ := pair_mem_pairSep.mp h
      obtain ⟨-, -, rfl⟩ := pair_mem_pairSep.mp h'
      rfl
  refine ⟨H, hh, ⟨hI, ?_, ?_⟩, ∅, h0, ?_⟩
  · rw [hd]
    exact ht.cuts _ h0
  · rw [hr]
    exact ht.cuts _ h0
  unfold Within
  rw [hd, hr]
  exact ⟨subset_rfl, subset_rfl⟩

private def Against (V : Set ZFSet.{u}) [TransitiveModel V] (E i _f F : ZFSet.{u}) : Prop :=
  Rejects V F (apply E i)

private theorem outer_step (ht : Filtration V T) (hi : Interpolates V)
    (hh : State V T H) (hi' : i ∈ κ) (h : Run V T H True (Against V E) i f) :
    ∃ y ∈ records V, Step V T H True (Against V E) i f y := by
  obtain ⟨β, hb, hib, hs⟩ := h.next_bound hi'
  obtain ⟨G, hg, hp, hr⟩ := (h.full_state ht hh hi').reject ht hi (apply E i)
  obtain ⟨α, hα, hβα, F, hf, hgf, hd, he⟩ := hg.fill ht hi hb
  have ho := isOrdinal_aleph2In.mem hα
  have hw : Within (apply T α) F := by
    unfold Within
    rw [hd, he]
    exact ⟨subset_rfl, subset_rfl⟩
  exact ⟨_, hf.record hα, α, hα, F, hf.mem, rfl, hf, hw, fun _ ↦ ⟨hd, he⟩,
    ho.mem_trans hib hβα, fun _ hx ↦ ho.mem_trans (hs hx) hβα,
    fun _ hx ↦ hgf (hp hx), hr.mono hgf⟩

theorem exists_graph (ht : Filtration V T) (hi : Interpolates V) (he : E ∈ V) :
    ∃ F ∈ V, Iso V F ∧ (∀ x ∈ subsets V, x ∈ dom F ∧ x ∈ ran F) ∧
      ∀ i ∈ κ, Rejects V F (apply E i) := by
  obtain ⟨H, hh⟩ := initial ht
  obtain ⟨α, hα, -⟩ := hh.bounded
  have hj : Definable3 V (Against V E) := by
    unfold Against
    zfdef [definable_rejects]
  obtain ⟨f, hf, hs⟩ := exists_ord_seq_of_step aleph2In_mem isOrdinal_aleph2In records_mem
    (hh.record hα) (definable_step ht.mem hh.mem True hj)
    fun i hi' f hf hff h ↦ outer_step ht hi hh hi' ⟨hf, hff, h⟩
  obtain ⟨hm, hff⟩ := (mem_funsIn aleph2In_mem records_mem).mp hf
  have h : Run V T H True (Against V E) κ f := ⟨hm, hff, hs⟩
  refine ⟨_, prior_mem hh.mem hm, h.iso isOrdinal_aleph2In hh.ready.1,
    fun x hx ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨i, hi, hxi⟩ := ht.cover x hx
    obtain ⟨β, F, he⟩ := h.entry hi
    obtain ⟨hβ, -, -, hc, hiβ, -⟩ := h.read he
    obtain ⟨hd, hr⟩ := hc trivial
    have hxβ := ht.mono _ hi _ hβ hiβ hxi
    obtain ⟨a, ha⟩ := mem_dom.mp (hd.symm ▸ hxβ)
    obtain ⟨b, hb⟩ := mem_ran.mp (hr.symm ▸ hxβ)
    exact ⟨mem_dom.mpr ⟨_, he.sub_prior ha⟩, mem_ran.mpr ⟨_, he.sub_prior hb⟩⟩
  obtain ⟨β, G, hg⟩ := h.entry hi
  obtain ⟨-, -, -, -, -, -, -, hrej⟩ := h.read hg
  exact Rejects.mono hrej hg.sub_prior

end TopologyByExample.Forcing.TraceAut
