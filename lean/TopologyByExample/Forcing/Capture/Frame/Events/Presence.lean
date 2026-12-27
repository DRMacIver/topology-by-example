/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Code
public import TopologyByExample.Forcing.Capture.Frame.Traces.Basic

/-!
# Existence of a true column

An arbitrary union of columns of a code is again an open event.
Use the whole domain as a single Boolean event when tracking the
domain of a partially defined name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {T E p : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- An event with one column asserting that some column of the original code holds. -/
def presence (E : ZFSet.{u}) := ZFSet.prod (dom E) {∅}

theorem presence_mem : ∀ E ∈ V, presence E ∈ V :=
  fun _ h ↦ prod_mem (dom_mem h) (singleton_mem (empty_mem _))

theorem def_presence : Definable2 V fun Y E ↦ Y = presence E := by
  refine CaptureTraces.definable_op₁ _ presence_mem ?_
  have h : Definable2 V fun z E ↦
      ∃ p ∈ V, ∃ t ∈ V, z = ZFSet.pair p ∅ ∧ At E p t := by zfdef [def_at]
  refine h.of_iff fun ρ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨p, -, t, -, he, hp⟩
    rw [he]
    exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hp⟩, ZFSet.mem_singleton.mpr rfl⟩
  intro hz
  obtain ⟨p, hp, e, he, hz⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨t, ht⟩ := mem_dom.mp hp
  exact ⟨_, trans (dom_mem (hρ 1)) hp, _, trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨_, ht⟩),
    by rw [hz, ZFSet.mem_singleton.mp he], ht⟩

theorem at_presence : At (presence E) p ∅ ↔ ∃ t, At E p t := by
  rw [At, presence, ZFSet.pair_mem_prod, and_iff_left (ZFSet.mem_singleton.mpr rfl)]
  exact mem_dom

theorem happens_presence : Happens (presence E) G ∅ ↔ ∃ t, Happens E G t := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨t, ht⟩ := at_presence.mp h
    exact ⟨_, _, hp, ht⟩
  rintro ⟨t, p, hp, ht⟩
  exact ⟨_, hp, at_presence.mpr ⟨_, ht⟩⟩

theorem Code.presence (h : Code P T E) : Code P {∅} (CaptureEvents.presence E) := by
  refine ⟨presence_mem _ h.mem, ?_, ?_⟩
  · intro z hz
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(h.parts (mem_dom.mp hp).choose_spec).1, ht⟩
  intro p q t hl hp
  obtain ⟨hp, ht⟩ := ZFSet.pair_mem_prod.mp hp
  obtain ⟨r, hr⟩ := mem_dom.mp hp
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨r, h.down hl hr⟩, ht⟩

end TopologyByExample.Forcing.CaptureEvents
