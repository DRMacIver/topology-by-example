/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Frame
public import TopologyByExample.Forcing.SplittingLimit.Build.Refine

/-!
# Requests whose centres have not yet split

At a point with a unique lift, stock at the original level still supplies every
finite request. Shrink the requested neighbourhoods to a common cylinder about the
original point. No active higher record can have its centre above this point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c H K t R F U C d x : ZFSet.{u}}

/-- Every neighbourhood of the projected point sees arbitrarily many members of
one available source, at each index. -/
def Seed (V : Set ZFSet.{u}) [TransitiveModel V] (H t : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ U ∈ basic V (low t), Hits (centre t) U →
    ∃ D ∈ block t n, D ⊆ apply H (low t) ∧
      ∀ B ∈ finSubsetsIn V (powersetIn V (low t)), ∃ d ∈ D,
        d ≠ centre t ∧ d ∉ B ∧ Hits d U

/-- A single point already in the inverse system. -/
def Present (a H t : ZFSet.{u}) : Prop :=
  low t ∈ insert a a ∧ high t ∈ insert a a ∧ low t ⊆ high t ∧ pin t ∈ apply H (high t)

theorem Present.target (ht : Present a H t) (h : Frame V a H) : Target a t :=
  ⟨h.ordinal ht.1, ht.2.2.1, h.below ht.2.1, h.subset ht.2.1 ht.2.2.2⟩

theorem Present.centre_mem (ht : Present a H t) (h : Frame V a H) :
    centre t ∈ apply H (low t) :=
  h.down _ ht.1 _ ht.2.1 ht.2.2.1 _ ht.2.2.2

theorem Present.lift (ht : Present a H t) (h : Frame V a H) :
    ∃ x ∈ apply H a, x ∩ high t = pin t := h.project ht.2.1 ht.2.2.2

theorem Fork.lower (h : Fork K c x) (hl : b ⊆ c) : Fork K b (x ∩ b) := by
  obtain ⟨y, hy, z, hz, he, he', hn⟩ := h
  exact ⟨y, hy, z, hz, cut_eq he hl, cut_eq he' hl, hn⟩

theorem Engaged.free (h : Engaged K R) (hs : F ⊆ R) (hn : ¬ Fork K (low t) (centre t))
    (d : ZFSet.{u}) : Free t F d := by
  intro r hr hl hc
  exact (hn (hc ▸ (h _ (hs hr)).lower hl)).elim

theorem Stock.seed (hs : Stock V a (apply H a) R t) (h : Frame V a H)
    (ht : Present a H t) (hr : R ∈ V) : Seed V H t := by
  intro n hn U hu hh
  have hb := h.at_mem ht.1
  have hu' := basic_mono hb h.am (h.below ht.1) hu
  have hf := singleton_mem_finSubsetsIn (basic_mem h.am) hu'
  obtain ⟨x, hx, he⟩ := ht.lift h
  have hh' : ∀ W ∈ ({U} : ZFSet.{u}), Meets (apply H a) (high t) (pin t) W := by
    intro W hw
    rw [ZFSet.mem_singleton.mp hw]
    exact ⟨x, hx, he, meet_centre (ht.target h) hb hu hh he⟩
  obtain ⟨D, hd, hv, hd'⟩ := hs n hn ∅ (empty_mem_finSubsetsIn hr) _ hf hh'
  refine ⟨D, hd, ?_, fun B hB ↦ ?_⟩
  · intro d hmem
    obtain ⟨x, hx, rfl⟩ := hv _ hmem
    exact h.drop ht.1 hx
  obtain ⟨d, hmem, hne, hnB, _, hi⟩ := hd' U (ZFSet.mem_singleton.mpr rfl) B hB
  exact ⟨d, hmem, hne, hnB, hi.hits hv hmem (basic_support hb hu)⟩

theorem Frame.common_unsplit (h : Frame V a H) (hb : b ∈ insert a a)
    (hn : ¬ Fork (apply H a) b x) (hc : C ∈ finSubsetsIn V (basic V a))
    (hu : ∀ U ∈ C, Meets (apply H a) b x U) :
    ∃ W ∈ basic V b, Hits x W ∧ ∀ U ∈ C, ∀ y ∈ apply H a, Hits y W → Hits y U := by
  obtain ⟨e, _, he⟩ := isCountableIn_of_mem_aleph1In (below_small h.small hb)
  have he' : ∀ U ∈ C, Late fun k ↦ ∀ y ∈ apply H a, Hits y (disc b e x k) → Hits y U := by
    intro U hm
    obtain ⟨W, hw, hh, hs⟩ := h.unsplit hb hn
      (subset_of_mem_finSubsetsIn (basic_mem h.am) hc hm) (hu U hm)
    exact (disc_refines (h.at_mem hb) he hw hh).mono fun _ _ hp y hy hd ↦ hs y hy (hp y hd)
  obtain ⟨k, hk, hl⟩ := (late_fin (finite_of_mem_finSubsetsIn (basic_mem h.am) hc) he').exists
  exact ⟨_, disc_mem (h.at_mem hb) he hk, hits_self, hl⟩

theorem Seed.stock (hs : Seed V H t) (h : Frame V a H) (ht : Present a H t) (hr : R ∈ V)
    (he : Engaged (apply H a) R) (hf : ¬ Fork (apply H a) (low t) (centre t)) :
    Stock V a (apply H a) R t := by
  intro n hn F hF C hC hc
  have hu : ∀ U ∈ C, Meets (apply H a) (low t) (centre t) U := by
    intro U hm
    obtain ⟨x, hx, he, hh⟩ := hc U hm
    exact ⟨x, hx, cut_eq he ht.2.2.1, hh⟩
  obtain ⟨W, hw, hh, hw'⟩ := h.common_unsplit ht.1 hf hC hu
  obtain ⟨D, hd, hsub, hd'⟩ := hs n hn W hw hh
  refine ⟨D, hd, h.visible ht.1 hsub, fun U hu B hB ↦ ?_⟩
  obtain ⟨d, hm, hne, hnb, hhit⟩ := hd' B hB
  exact ⟨d, hm, hne, hnb, he.free (subset_of_mem_finSubsetsIn hr hF) hf d,
    fun y hy he' ↦ hw' U hu y hy
      (Inside.of_hits hhit _ (basic_support (h.at_mem ht.1) hw) y hy he')⟩

theorem Seed.congr {H' : ZFSet.{u}} (h : Seed V H t)
    (he : apply H (low t) = apply H' (low t)) : Seed V H' t := by
  unfold Seed at *
  rwa [← he]

theorem seed_definable : Definable2 V (Seed V) := by
  unfold Seed
  zfdef

theorem present_definable : Definable3 V Present := by
  unfold Present
  zfdef

end TopologyByExample.Forcing.SplittingLimit.Build
