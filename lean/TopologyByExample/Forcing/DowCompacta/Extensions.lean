/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Stages
public import TopologyByExample.Forcing.DowCompacta.Successor

/-!
# Extending the neighbourhoods along the two generic filters

On colouring stages the union of the generic gives the required
specialisation. On block stages we already have the specialisation,
and the generic supplies the new clopen neighbourhood. In both cases
every previously escaping family continues to escape.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
  {d H D J W e R F : ZFSet.{u}} {hd : d ∈ V} {hH : H ∈ V} {hD : D ∈ V}

theorem Copy.special (h : Copy (colourOrder hd hH) W e R) (he : Labels V d W e)
    (hu : V ⊆ U) (hm : F ∈ U) (hf : Slot V W R F) : ∃ c ∈ U, Special d H c := by
  obtain ⟨f, hs⟩ := exists_decoding (colourOrder hd hH) he.width he.mem
  obtain ⟨G, hG, hg, -⟩ := hs.generic he.width he.lists (colour_codes hd hH)
    (fun _ ↦ rfl) h hf hu hm
  exact ⟨_, sUnion_mem hG, generic_special hd hH hg fun _ ↦ ZFSet.mem_sUnion⟩

theorem Copy.selected (h : Copy (blockOrder hd hH hD) W e R) (he : Labels V d W e)
    (hs : D ⊆ d) (hu : V ⊆ U) (hm : F ∈ U) (hf : Slot V W R F)
    (hj : ∀ t ∈ d, ZFSet.pair d t ∈ J ↔ ¬ ∃ i ∈ F, apply e i = probe t) :
    ∃ G, IsGeneric (blockOrder hd hH hD) G ∧
      ∀ t ∈ d, ZFSet.pair d t ∈ J ↔ Selected H G t := by
  obtain ⟨f, hk⟩ := exists_decoding (blockOrder hd hH hD) he.width he.mem
  obtain ⟨G, -, hg, ha⟩ := hk.generic he.width he.lists (block_codes hd hH hD hs)
    (block_top hd hH hD) h hf hu hm
  refine ⟨_, hg, fun t ht ↦ (hj _ ht).trans ?_⟩
  rw [selected_iff hg ht]
  exact not_congr (ha _ (probe_mem hd hH hD ht) (probe_ne hd hH hD t)).symm

theorem Next.advance {P : ZFSet.{u} → Prop} (hn : Next d H J P) (hd : d ∈ V)
    (hu : V ⊆ U) (hJ : J ∈ U) (o : ZFSet.IsOrdinal d) (hr : Rows V d H)
    (hs : ∃ c ∈ U, Special d H c) (hp : Ready V d H P)
    (ha : ∀ A ∈ V, Petals d A → Escapes d H A → Escapes (insert d d) J A) :
    Advance V U d H J := by
  obtain ⟨c, hc, hsp⟩ := hs
  have he : Same (insert d d) J J := fun _ _ _ _ ↦ Iff.rfl
  exact ⟨he.rows (ZFSet.isOrdinal_succ o) hu (hn.rows hd o hr hp),
    hsp.extend hn.1 (hu hd) hJ hc, ha⟩

theorem Next.isolated (hn : Next d H J (fun _ ↦ False)) (hd : d ∈ V)
    (hu : V ⊆ U) (hJ : J ∈ U) (o : ZFSet.IsOrdinal d) (hr : Rows V d H)
    (hs : ∃ c ∈ U, Special d H c) : Advance V U d H J :=
  hn.advance hd hu hJ o hr hs (ready_empty hd) fun _ _ ha h ↦ hn.singleton_escapes hd ha h

omit [TransitiveModel V] [TransitiveModel U] in
theorem Sound.special_up (h : Sound V d H) (ho : ¬ IsLimitOrdinal d) (hu : V ⊆ U) :
    ∃ c ∈ U, Special d H c := by
  obtain ⟨c, hc, hs⟩ := h.special ho
  exact ⟨c, hu hc, hs⟩

theorem Copy.advance (h : Copy (blockOrder hd hH hD) W e R) (he : Labels V d W e)
    (hs : D ⊆ d) (hc : IsCountableIn V D) (hu : V ⊆ U) (hm : F ∈ U) (hf : Slot V W R F)
    (hj : ∀ t ∈ d, ZFSet.pair d t ∈ J ↔ ¬ ∃ i ∈ F, apply e i = probe t)
    (hJ : J ∈ U) (ho : ¬ IsLimitOrdinal d) (o : ZFSet.IsOrdinal d)
    (hr : Sound V d H) (ha : Same d H J) (hl : Lower (insert d d) J) :
    Advance V U d H J := by
  obtain ⟨G, hg, hp⟩ := h.selected he hs hu hm hf hj
  have hen : Next d H J (Selected H G) := ⟨ha, hl, hp⟩
  exact hen.advance hd hu hJ o hr.rows (hr.special_up ho hu)
    (ready_selected hg o hr.rows hs hc) fun _ hA ha he ↦
      hen.escapes hd ha fun _ ht ↦ selected_avoids hg o hr.rows hs hA ha he ht

end TopologyByExample.Forcing.DowCompacta
