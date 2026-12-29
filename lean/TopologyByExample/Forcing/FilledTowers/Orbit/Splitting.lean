/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Stages
public import TopologyByExample.Forcing.Combinatorics.Splitting
import TopologyByExample.Forcing.FilledTowers.Dense
import TopologyByExample.Forcing.FilledTowers.Orbit.BitChanges
import TopologyByExample.Forcing.FilledTowers.Orbit.Fixed
import TopologyByExample.Forcing.FilledTowers.Orbit.Start

/-!
# A splitting family from the blocks

For a real name in the countable submodel, use the first block outside
the submodel. Its cofinite changes can preserve any prescribed condition
and fix all the conditions of the submodel. This suffices for splitting.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book

theorem Follows.splitting {M : CTM.{u}} {B : Book M} {c : Config.{u}} {G : Set ZFSet.{u}}
    (h : Follows c B) (hg : IsGeneric (B.poset B.index_top) G) :
    SplittingNumberEqAleph1In (M.extend _ hg).carrier := by
  refine FlipsAt.splitting ?_ h.list.mem h.parameters h.inside.stage h.layout.stage hg
  intro θ K k hk hout p hp
  simp only [Config.parameters, List.forall_mem_cons] at hk
  obtain ⟨ha, he, hx, hn, hc, hi, -⟩ := hk
  obtain ⟨r, hr, hle, -, n, -, L, ht⟩ :=
    exists_normal_le h.ok h.tower B.index_top (fun _ hβ _ ↦ h.good hβ) 0 hp
  have hδ := k.inter_aleph1_isOrdinal.2
  obtain ⟨g, h0, ho, U, V, hu, hv, hru, hrv, hm, D, hd, hf⟩ := h.couple hr ⟨n, L, ht⟩ hδ
  have eq := h.fixed k hn hc hi ha he hx hout B.index_top g h0 ho hu hv hm
  refine ⟨U, V, hu, hv, hu.upward hru hp hle, hv.upward hrv hp hle, eq, D, hd, fun m hω ↦ ?_⟩
  intro β hβd
  exact h.bit_changed hu hv hm hδ hω (hf _ hω hβd)

end TopologyByExample.Forcing.MixedTower.Orbit
