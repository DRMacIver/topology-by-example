/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Stages
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.FilledTowers.Orbit.BitChanges
import TopologyByExample.Forcing.FilledTowers.Orbit.Fixed
import TopologyByExample.Forcing.FreeHechler.Outside
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Specialising all the forests rules out uncountable `Q`-sets

A flag in a single block reverses the first coin of that block.
If every task specialises the forest, the resulting generic agrees
with the original on each countable model omitting the block and
containing the fixed parameters. This is the two-model bit test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel Book

private theorem change {O C δ : ZFSet.{u}} (h : Blocks O C) (hδ : δ ∈ O) :
    ∃ g ∈ C, Only O δ g ∅ ∧ Toggle g δ ∅ := by
  let g : ZFSet.{u} := {ZFSet.pair δ ∅}
  have hv : ZFSet.pair δ ∅ ∈ ZFSet.prod O ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.omega_zero⟩
  refine ⟨g, h.mem.mpr ⟨fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ hv, ?_⟩, ?_, ?_⟩
  · exact (Set.finite_singleton (ZFSet.pair δ ∅)).subset fun _ hx ↦ ZFSet.mem_singleton.mp hx
  · intro i _ hne n _
    simp only [g, ZFSet.mem_singleton, ZFSet.pair_inj, hne, false_and, ZFSet.notMem_empty]
  intro he
  have hi := (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp
    (he.mp (ZFSet.mem_singleton.mpr rfl)))).2
  exact empty_ne_zfNat_one hi.symm

/-- The iteration using only specialisation for its relation tasks has
no uncountable `Q`-set. -/
theorem Follows.noQ {M : CTM.{u}} {B : Book M} {c : Config.{u}} {G : Set ZFSet.{u}}
    (h : Follows c B) (hs : ∀ β, c.Special β) (hg : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsQSetIn (M.extend _ hg).carrier := by
  refine FlipsOutside.noQ ?_ h.list.mem h.parameters h.inside.stage h.layout.stage.1 hg
  intro U hu δ hδ
  obtain ⟨g, hg, ho, ht⟩ := change h.table.blocks hδ
  obtain ⟨V, hv, hm⟩ := h.exists_image hg (h.carries _ g hg) B.index_top hu
  refine ⟨V, hv, h.bit_changed hu hv hm hδ ZFSet.omega_zero ht, ?_⟩
  intro θ K k hk hout
  simp only [Config.parameters, List.forall_mem_cons] at hk
  obtain ⟨ha, he, hx, hn, hc, hi, -⟩ := hk
  exact h.fixedOutside k hn hc hi ha he hx hs hδ hout B.index_top g hg ho hu hv hm

end TopologyByExample.Forcing.MixedTower.Orbit
