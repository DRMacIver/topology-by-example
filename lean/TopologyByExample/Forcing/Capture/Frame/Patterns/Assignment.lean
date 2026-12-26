/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Generic

/-!
# The total assignment associated to a generic filter

A pattern belongs to the filter exactly when it is contained in the union
of the generic patterns. On any old countable set this union agrees with
a single condition in the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E B X s t p q r i j k : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace System

variable {wide : Bool}

variable {H : System V D B wide} {hE : E ∈ V}

/-- Enlarge the domain of a pattern to cover a countable set. -/
theorem enlarge (hp : p ∈ (H.poset hE).P) (hX : X ∈ V) (hx : X ⊆ D) (he : X ⊆ E)
    (hc : IsCountableIn V X) : ∃ q ∈ (H.poset hE).P, (H.poset hE).Le q p ∧ X ⊆ dom q := by
  obtain ⟨hs, hd⟩ := mem_poset.mp hp
  have hm := dom_mem (H.internal hs)
  obtain ⟨q, hq, hl, heq⟩ := H.extend hs (union_mem hm hX)
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ H.dom_subset hs h) fun h ↦ hx h)
    (isCountableIn_union hm hX (H.countable hs) hc) (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  have hq' : q ∈ (H.poset hE).P := mem_poset.mpr ⟨hq, by
    rw [heq]
    exact fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hd h) fun h ↦ he h⟩
  refine ⟨q, hq', le_iff.mpr ⟨hq', hp, hl⟩, ?_⟩
  rw [heq]
  exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- A generic filter contains a pattern covering any old countable set. -/
theorem covers (hG : IsGeneric (H.poset hE) G) (hX : X ∈ V) (hx : X ⊆ D) (he : X ⊆ E)
    (hc : IsCountableIn V X) : ∃ q ∈ G, X ⊆ dom q := by
  have hd : Definable1 V (fun q ↦ X ⊆ dom q) := by zfdef
  obtain ⟨q, hq, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd
    (fun _ hp _ ↦ enlarge hp hX hx he hc)
  exact ⟨q, hq, h⟩

/-- Compatible patterns agree on the whole domain of the smaller one if
the domains are nested. -/
theorem le_of_compat (hp : p ∈ (H.poset hE).P) (hq : q ∈ (H.poset hE).P)
    (hc : (H.poset hE).Compat p q) (hd : dom q ⊆ dom p) : (H.poset hE).Le p q := by
  refine le_iff.mpr ⟨hp, hq, fun z hz ↦ ?_⟩
  obtain ⟨i, j, rfl⟩ := (H.function (mem_poset.mp hq).1).1 _ hz
  obtain ⟨k, hk⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨j, hz⟩))
  exact ((compat_iff hp hq).mp hc i k j hk hz) ▸ hk

/-- One condition in the generic spans all the domains in a countable
family of patterns, and detects membership in the filter for that family. -/
theorem tests (hG : IsGeneric (H.poset hE) G) (hX : X ∈ V) (hx : X ⊆ (H.poset hE).P)
    (hc : IsCountableIn V X) :
    ∃ q ∈ G, ∀ p ∈ X, p ∈ G ↔ (H.poset hE).Le q p := by
  have hdom : IsCountableIn V (support X) :=
    hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hX hc
      (fun _ h ↦ H.countable (mem_poset.mp (hx h)).1)
  obtain ⟨q, hq, h⟩ := covers hG (support_mem hX) (by
    intro i hi
    obtain ⟨p, hp, hi⟩ := mem_support.mp hi
    exact H.dom_subset (mem_poset.mp (hx hp)).1 hi) (by
    intro i hi
    obtain ⟨p, hp, hi⟩ := mem_support.mp hi
    exact (mem_poset.mp (hx hp)).2 hi) hdom
  refine ⟨q, hq, fun p hp ↦ ⟨fun hpg ↦ le_of_compat (hG.subset hq) (hx hp)
    (hG.toIsFilter.compat hq hpg) (fun _ hi ↦ h (mem_support.mpr ⟨p, hp, hi⟩)),
    hG.upward hq (hx hp)⟩⟩

/-- The union of the generic patterns. -/
def total (_ : IsGeneric (H.poset hE) G) := ZFSet.sUnion (genericSet (H.poset hE) G)

/-- Membership in the union of the generic patterns. -/
theorem mem_total {hG : IsGeneric (H.poset hE) G} : s ∈ total hG ↔ ∃ p ∈ G, s ∈ p := by
  rw [total, ZFSet.mem_sUnion]
  exact exists_congr fun _ ↦ and_congr_left' (mem_genericSet hG.subset)

/-- The union belongs to the generic extension. -/
theorem total_mem (hG : IsGeneric (H.poset hE) G) :
    total hG ∈ genericExtension V (H.poset hE).P G :=
  by
    have := transitiveModel_genericExtension hG
    exact sUnion_mem (genericSet_mem_genericExtension _ hG.toIsFilter)

/-- Every pattern in the filter is part of the union. -/
theorem sub_total (hG : IsGeneric (H.poset hE) G) (hp : p ∈ G) : p ⊆ total hG :=
  fun _ h ↦ mem_total.mpr ⟨p, hp, h⟩

/-- The union is a function. -/
theorem total_function (hG : IsGeneric (H.poset hE) G) : IsFunction (total hG) := by
  constructor
  · intro z hz
    obtain ⟨p, hp, hz⟩ := mem_total.mp hz
    exact (H.function (mem_poset.mp (hG.subset hp)).1).1 z hz
  · intro i j k hj hk
    obtain ⟨p, hp, hj⟩ := mem_total.mp hj
    obtain ⟨q, hq, hk⟩ := mem_total.mp hk
    exact (compat_iff (hG.subset hp) (hG.subset hq)).mp (hG.toIsFilter.compat hp hq) i j k hj hk

/-- When the coordinates belong to `D`, the union is defined on the whole set. -/
theorem total_func (hG : IsGeneric (H.poset hE) G) (h : E ⊆ D) :
    ZFSet.IsFunc E (letters V wide) (total hG) := by
  refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨p, hp, hz⟩ := mem_total.mp hz
    obtain ⟨hs, hd⟩ := mem_poset.mp (hG.subset hp)
    obtain ⟨i, j, rfl⟩ := (H.function hs).1 _ hz
    exact ZFSet.pair_mem_prod.mpr ⟨hd (mem_dom.mpr ⟨_, hz⟩), H.value hs hz⟩
  · have hm := trans hE hi
    obtain ⟨p, hp, hd⟩ := covers hG (singleton_mem hm)
      (fun _ h' ↦ ZFSet.mem_singleton.mp h' ▸ h hi)
      (fun _ h' ↦ ZFSet.mem_singleton.mp h' ▸ hi) (isCountableIn_singleton hm)
    obtain ⟨j, hj⟩ := mem_dom.mp (hd (ZFSet.mem_singleton.mpr rfl))
    have hj' := sub_total hG hp hj
    exact ⟨j, hj', fun k hk ↦ (total_function hG).2 i k j hk hj'⟩

/-- Membership in the filter is equivalent to inclusion in the total assignment. -/
theorem mem_iff_sub_total (hG : IsGeneric (H.poset hE) G) (hp : p ∈ (H.poset hE).P) :
    p ∈ G ↔ p ⊆ total hG := by
  refine ⟨sub_total hG, fun h ↦ mem_of_compatible hG hp fun q hq ↦ ?_⟩
  exact (compat_iff hp (hG.subset hq)).mpr fun i j k hj hk ↦
    (total_function hG).2 i j k (h hj) (sub_total hG hq hk)

end System

end TopologyByExample.Forcing.CapturePatterns
