/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Outcome

/-!
# Eventual service of every request

Given a request for a particular point, wait for two lifts of its projection.
The request is served by then, and any future state retains the resulting
row. Thus sufficiently late blocks of a single row work at each level at
which the request is tested.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- The requirements on a single request, in the final tables. -/
structure Witness (V : Set ZFSet.{u}) [TransitiveModel V] (H t r : ZFSet.{u}) : Prop where
  mem : r ∈ V
  sound : Sound V (aleph1In V) r
  source : ∀ n ∈ ZFSet.omega, ∃ D ∈ block t n, block r n ⊆ D
  hits : ∀ b ∈ aleph1In V, high t ⊆ b → ∀ U ∈ basic V b,
    Touches H (high t) b (pin t) U →
      Late fun n ↦ Within H (low t) b (block r n) (centre t) U

namespace Outcome

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T g L a b s r t q z : ZFSet.{u}} (h : Outcome V T g L)

include h

theorem supplies (hq : q ∈ logged V L) (hz : z ∈ pin q) :
    ∃ a ∈ aleph1In V, ∃ r ∈ rowsOf (apply L a), Supplies r (focus q z) := by
  obtain ⟨a, ha, hq'⟩ := (ZFSet.mem_sep.mp hq).2
  have hw := (h.chain.state a ha).work
  have hp := ((hw.valid q hq').1.present hz)
  have ht := hp.centre_mem hw.frame
  have hl := below_small hw.frame.small hp.1
  rw [← (h.agree ha).same _ hp.1] at ht
  obtain ⟨b, hb, hl', hf⟩ := h.split _ hl _ ht
  obtain ⟨c, hc, he, he'⟩ := h.chain.common ha hb
  have hbc := before_last (mem_up_to (h.chain.ord.mem hc) (h.chain.ord.mem hb) he')
  rw [(h.agree hc).same _ hbc] at hf
  have ht' := (h.chain.frame hc).lift_fork hbc hl' hf
  rw [low_focus, centre_focus] at ht'
  exact ⟨_, hc, (h.chain.state _ hc).work.served _ ((h.chain.le ha hc he).requests hq') z hz ht'⟩

private theorem active_hit (ha : a ∈ aleph1In V) (hr : r ∈ rowsOf (apply L a))
    (hb : b ∈ aleph1In V) (hl : high r ⊆ b) {U : ZFSet.{u}} (hu : U ∈ basic V b)
    (ht : Touches (table V L) (high r) b (pin r) U) :
    Late fun n ↦ Within (table V L) (low r) b (block r n) (centre r) U := by
  obtain ⟨c, hc, he, he'⟩ := h.chain.common ha hb
  have hi := succ_mem_aleph1 hc
  have hbc : b ⊆ insert c c := fun _ hm ↦ before_last (he' hm)
  have hr' := (h.chain.le ha hc he).rows hr
  have hv := (h.chain.state c hc).work.act
  have hs := hv.sound r hr'
  have hg := hv.grows r hr'
  rw [← (h.agree hc).same _ (last _)] at hg
  have hm := trans aleph1In_mem hb
  have hu' := basic_mono hm (trans aleph1In_mem hi) hbc hu
  have hsu := basic_support hm hu
  obtain ⟨x, hx, hx', hh⟩ := ht
  obtain ⟨y, hy, hy'⟩ := h.chain.onto _ hb _ hi hbc _ hx
  refine (hg.hits hu' ⟨_, hy, (cut_eq hy' hl).trans hx',
    (inter_hits hsu).mp (hy' ▸ hh)⟩).mono ?_
  intro n hn hn'
  obtain ⟨d, hd, hh'⟩ := hn'
  refine ⟨d, hd, hs.away hn hd, fun x hx hx' ↦ ?_⟩
  obtain ⟨y, hy, hy'⟩ := h.chain.onto _ hb _ hi hbc _ hx
  rw [← hy']
  exact (inter_hits hsu).mpr (hh' y hy ((cut_eq hy' (fun _ hm ↦ hl (hs.le hm))).trans hx'))

theorem witness (hq : q ∈ logged V L) (hz : z ∈ pin q) :
    ∃ r, Witness V (table V L) (focus q z) r := by
  obtain ⟨a, ha, r, hr, hs⟩ := h.supplies hq hz
  have hv := (h.chain.state _ ha).work.act
  refine ⟨r, trans hv.mem hr, (hv.sound r hr).mono (successor_le ha h.chain.ord),
    hs.2.2.2, ?_⟩
  intro b hb
  rw [← hs.2.1, ← hs.2.2.1, ← hs.1, ← hs.centre_eq]
  exact fun hl _ hu ht ↦ h.active_hit ha hr hb hl hu ht

end Outcome

end TopologyByExample.Forcing.SplittingLimit.Build
