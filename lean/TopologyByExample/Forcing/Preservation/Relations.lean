/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Agreement
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# No new binary relations on bounded sets

Read a relation by its sections. The first bound keeps the graph of
sections fixed and the second keeps the sections themselves fixed.
No cardinal arithmetic on the product is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Agreement.Bounded

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {e : Agreement M N} {X Y R : ZFSet.{u}}

theorem relation (hx : e.Bounded X) (hy : e.Bounded Y) (hr : R ∈ N)
    (hs : R ⊆ ZFSet.prod X Y) : R ∈ M := by
  have hm := hx.mem
  have hn := hy.mem
  have hx' := e.subset hm
  have hy' := e.subset hn
  obtain ⟨f, hf, hfn, h⟩ := exists_graph_of_definable hx' (powersetIn_mem hy')
    (P := fun x s ↦ s = ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ R) Y)
    (by zfdef) (fun x h ↦ by
      have hx := trans hx' h
      exact ⟨_, (mem_powersetIn hy').mpr
        ⟨sep_mem_of_definable (by zfdef) hy', ZFSet.sep_subset⟩, rfl⟩)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  rw [hy.powerset] at hfn
  have hf' := hx.graph (powersetIn_mem hn) hf hfn
  suffices R = ZFSet.pairSep (fun x y ↦ y ∈ apply f x) X Y from
    this.symm ▸ pairSep_mem (by zfdef) hm hn
  ext z
  constructor
  · intro hz
    obtain ⟨x, hxx, y, hyy, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact pair_mem_pairSep.mpr ⟨hxx, hyy, by rw [h x hxx]; exact ZFSet.mem_sep.mpr ⟨hyy, hz⟩⟩
  · intro hz
    obtain ⟨x, hxx, y, _, rfl, h'⟩ := ZFSet.mem_pairSep.mp hz
    rw [h x hxx] at h'
    exact (ZFSet.mem_sep.mp h').2

theorem relations (hx : e.Bounded X) (hy : e.Bounded Y) :
    powersetIn N (ZFSet.prod X Y) = powersetIn M (ZFSet.prod X Y) := by
  have h := prod_mem hx.mem hy.mem
  ext R
  rw [mem_powersetIn (e.subset h), mem_powersetIn h]
  exact ⟨fun ⟨hr, hs⟩ ↦ ⟨hx.relation hy hr hs, hs⟩, fun ⟨hr, hs⟩ ↦ ⟨e.subset hr, hs⟩⟩

end TopologyByExample.Forcing.Agreement.Bounded
