/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.Fibre
public import TopologyByExample.Forcing.Tracked.Rebuild.OffNode
import TopologyByExample.Forcing.Tracked.Exception.Closed
import TopologyByExample.Forcing.Tracked.Compact
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The clopen code of a set of terminal paths

For a set of paths in the extension, mark the traces of all basic sets it
meets. A finite family of old clopens is itself old, so the cover lemma
proves the finite cover test. This uses only compactness in the ground
model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y p s i A B C D : ZFSet.{u}}

private theorem hit_code (g : Agrees V W H F (aleph1In W))
    (h0 : Splits V H (aleph1In V)) (h : Splits W F (aleph1In W)) (hD : D ∈ W) :
    ∃ E ∈ W, (boundary V H).Hit E ∧ ∀ U ∈ (space W F).B,
      U ∩ paths V ∈ E ↔ ∃ x ∈ D, x ∈ U := by
  have hl := g.lifting h
  have hk := g.sub paths_mem
  have hm : (boundary V H).T.B ∈ V := base_mem h0.mem aleph1In_mem
  have hn : (space W F).B ∈ W := base_mem h.mem aleph1In_mem
  let E := ZFSet.sep
    (fun b ↦ ∃ U ∈ (space W F).B, U ∩ paths V = b ∧ ∃ x ∈ D, x ∈ U) (boundary V H).T.B
  have hE : E ∈ W := sep_mem_of_definable (by zfdef) (g.sub hm)
  have he (U) (hu : U ∈ (space W F).B) : U ∩ paths V ∈ E ↔ ∃ x ∈ D, x ∈ U := by
    refine ⟨fun hb ↦ ?_, fun hd ↦ ZFSet.mem_sep.mpr ⟨hl.trace _ hu, U, hu, rfl, hd⟩⟩
    obtain ⟨B, hb', eq, x, hd, hxb⟩ := (ZFSet.mem_sep.mp hb).2
    have hs : B ∩ paths V ⊆ U ∩ paths V := by rw [eq]
    exact ⟨x, hd, hl.mono B hb' U hu hs hxb⟩
  refine ⟨E, hE, ⟨ZFSet.sep_subset, ?_⟩, he⟩
  intro b hb C hf hc hcover
  obtain ⟨U, hu, rfl, x, hxd, hxu⟩ := (ZFSet.mem_sep.mp hb).2
  have hC := trans (finSubsetsIn_mem hm) (mem_finSubsetsIn_of_finite hm hf hc)
  change C ⊆ base V H (aleph1In V) at hc
  obtain ⟨B, hB, hxb, hbc⟩ := g.cover h0 h isOrdinal_aleph1In subset_rfl hu hxu hC
    (g.ord.symm ▸ hc) (fun _ hy ↦ ZFSet.mem_sUnion.mp (hcover hy))
  exact ⟨_, hbc, (he B hB).mpr ⟨x, hxd, hxb⟩⟩

/-- Adherence at a point in the remainder fills a fibre of old terminals. -/
theorem Agrees.saturate_old (g : Agrees V W H F (aleph1In W))
    (h0 : Splits V H (aleph1In V)) (h : Splits W F (aleph1In W))
    (hline : Lines W F (aleph1In W)) (hh : (boundary V H).Holds W)
    (D) (hD : D ∈ W) (hd : D ⊆ (space W F).X)
    (p) (hp : p ∈ (space W F).R) (had : (space W F).Adh D p) :
    ∃ a ∈ aleph1In W, ∀ y ∈ (boundary V H).T.X,
      (boundary V H).T.At p a y → (space W F).Adh D y := by
  have hl := g.lifting h
  have hp' : p ∈ (boundary V H).T.R := hl.rem ▸ hp
  obtain ⟨E, hE, he, hr⟩ := hit_code g h0 h hD
  have reach : (boundary V H).Reaches p E := by
    intro b hb hpb J hJ
    obtain ⟨U, hu, rfl⟩ := hl.lift _ hb
    obtain ⟨x, hx, hxu⟩ := had U hu (ZFSet.mem_inter.mp hpb).1
    have hj : J ∈ exceptions W := (exceptions_eq g.ord).symm ▸ hJ
    obtain ⟨hxk, hx'⟩ := ZFSet.mem_sdiff.mp (hd hx)
    obtain ⟨B, hB, hxb, hbj⟩ := (exception_closed h hline hj).avoid hxk
      (fun hxj ↦ hx' (exception_sub hj hxj))
    have hv := base_inter h.mem aleph1In_mem hu hB
    refine ⟨_, (hr _ hv).mpr ⟨x, hx, ZFSet.mem_inter.mpr ⟨hxu, hxb⟩⟩, fun y hy ↦ ?_⟩
    obtain ⟨hy', hyp⟩ := ZFSet.mem_inter.mp hy
    obtain ⟨hyu, hyb⟩ := ZFSet.mem_inter.mp hy'
    exact ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_inter.mpr ⟨hyu, hyp⟩, hbj y hyb⟩
  obtain ⟨a, ha, hs⟩ := hh E hE he p hp' reach
  exact ⟨a, ha, fun y hy ht U hu hyu ↦ (hr U hu).mp
    (hs y hy ht _ (hl.trace U hu) (ZFSet.mem_inter.mpr ⟨hyu, hl.oldX hy⟩))⟩

end TopologyByExample.Forcing.Tracked
