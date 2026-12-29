/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.System

/-!
# The point and lower-limit tests

Point requests use a single source at every index. For a family of sets,
choose a source for each block before considering any neighbourhood. This
single sequence gives the required lower limit at every later level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T g L H a b r n t Z Y D A U : ZFSet.{u}}

theorem Witness.family {G : ZFSet.{u} → ZFSet.{u}}
    (h : Witness V H (focus (familyRequest V H a Y G) t) r) (hh : H ∈ V)
    (ha : a ∈ V) (hn : n ∈ ZFSet.omega) (hm : G n ∈ V) :
    ∃ j ∈ G n, block r n ⊆ lift H a j := by
  obtain ⟨D, hd, hl⟩ := h.source n hn
  rw [family_block hh ha hn hm] at hd
  obtain ⟨_, j, hj, rfl⟩ := mem_sources.mp hd
  exact ⟨_, hj, hl⟩

theorem Witness.family_hits {G : ZFSet.{u} → ZFSet.{u}}
    (h : Witness V H (focus (familyRequest V H a Y G) t) r) (ht : t ⊆ a)
    (hb : b ∈ aleph1In V) (hl : a ⊆ b) (hu : U ∈ basic V b) (hh : Touches H a b t U) :
    Late fun n ↦ Within H a b (block r n) t U := by
  have hi := h.hits _ hb
  rw [high_focus, pin_focus, low_focus, centre_focus, familyRequest, high_pack,
    low_pack, cut_self ht] at hi
  exact hi hl U hu hh

namespace Outcome

variable (h : Outcome V T g L)

include h

theorem spread (hd : D ∈ levels V)
    (hq : pointRequest V (table V L) a D ∈ logged V L) : Spread V (table V L) a D := by
  intro t ht hh b hb hl U hu hu'
  exact h.fixed_hit hq hd (ZFSet.mem_sep.mpr ⟨ht, hh⟩) hb hl hu hu'

theorem lower (ha : a ∈ aleph1In V) (hm : A ∈ V)
    (hq : lowerRequest V (table V L) a A ∈ logged V L) : Lower V (table V L) a A := by
  intro t ht hh
  have ht' : t ∈ pin (lowerRequest V (table V L) a A) := by
    rw [lowerRequest, familyRequest, pin_pack]
    exact ZFSet.mem_sep.mpr ⟨ht, hh⟩
  obtain ⟨r, hw⟩ := h.witness hq ht'
  have hH := h.chain.dm
  have ha' := trans aleph1In_mem ha
  have hr := hw.mem
  let P := fun n j ↦ block r n ⊆ lift (table V L) a j
  have hd : Definable2 V P := by
    have hm' : table V L ∈ V := hH
    unfold P
    zfdef
  obtain ⟨f, hf, hf', he⟩ := exists_selector_of_definable omega_mem hm hd
    (fun _ hn ↦ hw.family hH ha' hn hm)
  refine ⟨f, (mem_funsIn omega_mem hm).mpr ⟨hf, hf'⟩, fun b hb hl U hu hu' ↦ ?_⟩
  obtain ⟨k, hk, hi⟩ := hw.family_hits (h.subset a ha t ht) hb hl hu hu'
  refine ⟨_, hk, fun n hn hkn ↦ ?_⟩
  obtain ⟨d, hd, hne, hc⟩ := hi n hn ((isOrdinal_omega.mem hn).subset_of_mem hkn)
  exact ⟨d, he n hn hd, hne, hc⟩

theorem answer (ha : a ∈ aleph1In V) (hz : Z ∈ V)
    (hr : Logged V (table V L) (directory V L) a Z (logged V L)) :
    Answer V (table V L) (directory V L) a Z := by
  intro i hi
  have ha' := trans aleph1In_mem ha
  have hi' := trans ha' hi
  have hd := h.bound ha (points_mem h.chain.dm ha' hz hi') ZFSet.sep_subset
  exact ⟨h.spread hd (hr i hi).1,
    h.lower ha (plates_mem h.chain.jm ha' hz hi') (hr i hi).2⟩

end Outcome

end TopologyByExample.Forcing.SplittingLimit.Build
