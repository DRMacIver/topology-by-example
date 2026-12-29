/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Register

/-!
# Registering perfect subsets of earlier levels

At the time of registration take the closure of the unique lifts of the
prescribed perfect set. Only countably many points have several lifts.
Consequently every relative clopen hit contains a whole fibre over a point
of the prescribed set, and the closure is itself perfect.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H R Q D F U x : ZFSet.{u}}

/-- The unique lifts of points of D. -/
def singlePart (H a b D : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ x ∩ b ∈ D ∧ ¬ Fork (apply H a) b (x ∩ b)) (apply H a)

/-- The candidate for registration. -/
def hull (V : Set ZFSet.{u}) [TransitiveModel V] (H a b D : ZFSet.{u}) :=
  ZFSet.sep (Adh V a (singlePart H a b D)) (apply H a)

/-- Every hit on F contains a whole fibre over an element of D. -/
def Protects (V : Set ZFSet.{u}) [TransitiveModel V] (H a b D F : ZFSet.{u}) : Prop :=
  ∀ U ∈ basic V a, (∃ x ∈ F, Hits x U) → ∃ d ∈ D, Inside (apply H a) b d U

theorem mem_singlePart : x ∈ singlePart H a b D ↔
    x ∈ apply H a ∧ x ∩ b ∈ D ∧ ¬ Fork (apply H a) b (x ∩ b) := ZFSet.mem_sep

theorem mem_hull : x ∈ hull V H a b D ↔
    x ∈ apply H a ∧ Adh V a (singlePart H a b D) x := ZFSet.mem_sep

theorem singlePart_sub : singlePart H a b D ⊆ hull V H a b D :=
  fun x hx ↦ mem_hull.mpr ⟨(mem_singlePart.mp hx).1, fun _ _ hh ↦ ⟨x, hx, hh⟩⟩

theorem protects_hull : Protects V H a b D (hull V H a b D) := by
  rintro U hu ⟨x, hx, hh⟩
  obtain ⟨y, hy, hy'⟩ := (mem_hull.mp hx).2 U hu hh
  obtain ⟨hy, hd, hn⟩ := mem_singlePart.mp hy
  refine ⟨_, hd, fun z hz he ↦ ?_⟩
  by_cases heq : y = z
  · exact heq ▸ hy'
  exact (hn ⟨y, hy, z, hz, rfl, he, heq⟩).elim

theorem hull_mem (h : Frame V a H) (hb : b ∈ insert a a) (hd : D ∈ V) :
    hull V H a b D ∈ V := by
  have hb' := h.at_mem hb
  have hk := h.km
  have hs : singlePart H a b D ∈ V := sep_mem_of_definable (by zfdef) hk
  exact sep_mem_of_definable (by zfdef [definable_adh h.am]) hk

theorem hull_closed (h : Frame V a H) (b D : ZFSet.{u}) :
    Closed V a (hull V H a b D) := by
  refine ⟨fun _ hx ↦ h.top.1 (mem_hull.mp hx).1, fun x hx ha ↦ mem_hull.mpr
    ⟨h.top.2 _ hx ?_, ?_⟩⟩
  · intro U hu hh
    obtain ⟨y, hy, hy'⟩ := ha U hu hh
    exact ⟨_, (mem_hull.mp hy).1, hy'⟩
  intro U hu hh
  obtain ⟨y, hy, hy'⟩ := ha U hu hh
  exact (mem_hull.mp hy).2 U hu hy'

theorem hull_perfect (h : Frame V a H) (hb : b ∈ insert a a) (hd : D ∈ V)
    (hs : D ⊆ apply H b) (hp : Perfect V b D) : Perfect V a (hull V H a b D) := by
  have hm := h.at_mem hb
  have hf := h.forks _ hb
  have hg := forked_mem h.mem h.am hm
  have hu {d} (hd : d ∈ D) (hne : d ∉ forked H a b) :
      ∃ x ∈ singlePart H a b D, x ∩ b = d := by
    obtain ⟨x, hx, rfl⟩ := h.project hb (hs hd)
    exact ⟨_, mem_singlePart.mpr ⟨hx, hd, fun h ↦ hne (mem_forked.mpr ⟨hs hd, h⟩)⟩, rfl⟩
  refine ⟨hull_closed h _ _, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := hp.2.1
    obtain ⟨d, hd, _, hn⟩ := hp.exists_outside hm hd
      (hood_mem (x := x) hm (empty_mem_finSubsetsIn hm)) ⟨x, hx, hits_self⟩ hg hf
    obtain ⟨y, hy, -⟩ := hu hd hn
    exact ⟨_, singlePart_sub hy⟩
  intro x hx U hU hh
  obtain ⟨y, hy, hh'⟩ := (mem_hull.mp hx).2 U hU hh
  obtain ⟨hy, hdy, hn⟩ := mem_singlePart.mp hy
  obtain ⟨W, hw, hdw, hW⟩ := h.unsplit hb hn hU ⟨y, hy, rfl, hh'⟩
  have hxm := inter_mem (trans h.km (mem_hull.mp hx).1) hm
  obtain ⟨d, hdd, hwd, he⟩ := hp.exists_outside hm hd hw ⟨_, hdy, hdw⟩
    (insert_mem hxm hg) (isCountableIn_insert hxm hg hf)
  obtain ⟨z, hz, hze⟩ := hu hdd (fun h ↦ he (ZFSet.mem_insert_of_mem _ h))
  have hzw := (inter_hits (basic_support hm hw)).mp
    (show Hits (z ∩ b) W from by rwa [hze])
  refine ⟨z, singlePart_sub hz, ?_, hW z (mem_singlePart.mp hz).1 hzw⟩
  exact fun he' ↦ he (ZFSet.mem_insert_iff.mpr
    (.inl (hze.symm.trans (congrArg (fun z ↦ z ∩ b) he'))))

end TopologyByExample.Forcing.SplittingLimit.Build
