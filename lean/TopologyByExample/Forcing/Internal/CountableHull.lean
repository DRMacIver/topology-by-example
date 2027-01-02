/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.SmallClosures

/-!
# Small families closed under countable requirements

A requirement on each countable subset may be witnessed by any small
set. The witnesses need neither be unique nor form a monotone operation.
It is enough that an enlarged family continues to satisfy a requirement
once it has been met.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {x y U V A B : ZFSet.{u}}


/-- Enlarge a small subset of `D` until every countable requirement is met. -/
theorem Small.countable_hull {D : ZFSet.{u}} (h : Small M A)
    (hd : D ∈ M) (ha : A ∈ powersetIn M D) {H : ZFSet.{u} → ZFSet.{u} → Prop}
    (mono : ∀ {B C Y}, H B C → C ⊆ Y → H B Y)
    (step : ∀ B ∈ cntSubsetsIn M D, ∃ Y ∈ powersetIn M D, Small M Y ∧ H B Y)
    (definable : Definable2 M H := by in_model) :
    ∃ Y ∈ powersetIn M D, A ⊆ Y ∧ Small M Y ∧ ∀ B ∈ cntSubsetsIn M Y, H B Y := by
  let R (C Y : ZFSet.{u}) := A ⊆ Y ∧ ∀ B ∈ cntSubsetsIn M D, B ⊆ C → H B Y
  obtain ⟨ham, has⟩ := (mem_powersetIn hd).mp ha
  have hp := powersetIn_mem hd
  have hu := cntSubsetsIn_mem hd
  have ds : Definable1 M (Small M) := by in_model
  have next : ∀ C ∈ powersetIn M D, Small M C →
      ∃ Y ∈ powersetIn M D, Small M Y ∧ R C Y := by
    intro C hc hs
    obtain ⟨hm, hcs⟩ := (mem_powersetIn hd).mp hc
    have hi := cntSubsetsIn_mem hm
    obtain ⟨f, hf⟩ := Map.select hi hp (P := fun B Y ↦ Small M Y ∧ H B Y)
      (fun B hb ↦ by
        obtain ⟨hbm, hbs, hbc⟩ := (mem_cntSubsetsIn hm).mp hb
        exact step B ((mem_cntSubsetsIn hd).mpr ⟨hbm, fun _ hh ↦ hcs (hbs hh), hbc⟩))
      (by zfdef [ds, definable])
    have hsm := (hs.countable_parts hm).sUnion_ran hi f.mem f.func fun B hb ↦ (hf B hb).1
    have hs' : ZFSet.sUnion (ran f.graph) ⊆ D := by
      intro x hx
      obtain ⟨B, hb, hx⟩ := (mem_sUnion_ran f.func).mp hx
      exact ((mem_powersetIn hd).mp (f.maps hb)).2 hx
    have hr := sUnion_mem f.ran_mem
    refine ⟨A ∪ ZFSet.sUnion (ran f.graph), (mem_powersetIn hd).mpr
      ⟨union_mem ham hr, fun _ hh ↦ (ZFSet.mem_union.mp hh).elim
        (fun hh ↦ has hh) (fun hh ↦ hs' hh)⟩,
      h.union hsm ham hr, fun _ hh ↦ ZFSet.mem_union.mpr (.inl hh), fun B hb hb' ↦ ?_⟩
    obtain ⟨hbm, _, hbc⟩ := (mem_cntSubsetsIn hd).mp hb
    have hb : B ∈ cntSubsetsIn M C := (mem_cntSubsetsIn hm).mpr ⟨hbm, hb', hbc⟩
    exact mono (hf _ hb).2 fun _ hx ↦ ZFSet.mem_union.mpr
      (.inr ((mem_sUnion_ran f.func).mpr ⟨B, hb, hx⟩))
  obtain ⟨s, hs⟩ := Stages.run hd next (by unfold R; zfdef [definable])
  refine ⟨s.total, s.part, fun _ hx ↦ s.mem_total.mpr ⟨_, omega_mem_aleph1In,
    (hs _ omega_mem_aleph1In).1 hx⟩, s.small_total, fun B hb ↦ ?_⟩
  obtain ⟨hbm, hbs, hbc⟩ := (mem_cntSubsetsIn s.total_mem).mp hb
  obtain ⟨α, hα, hb'⟩ := s.bounded hbm hbs hbc
  have hsub := ((mem_powersetIn hd).mp s.part).2
  have hb : B ∈ cntSubsetsIn M D :=
    (mem_cntSubsetsIn hd).mpr ⟨hbm, fun _ hh ↦ hsub (hbs hh), hbc⟩
  exact mono ((hs _ hα).2 B hb hb') fun _ hx ↦ s.mem_total.mpr ⟨_, hα, hx⟩

end TopologyByExample.Forcing.Internal
