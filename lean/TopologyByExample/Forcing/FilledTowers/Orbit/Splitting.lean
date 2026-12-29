/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Stages
public import TopologyByExample.Forcing.Combinatorics.Splitting
import TopologyByExample.Forcing.FilledTowers.Dense
import TopologyByExample.Forcing.FilledTowers.Hechler.Bits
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
  have ho := aleph1In_mem (M := M.carrier)
  have hd := invFunc_mem (prod_mem ho omega_mem) ho h.inside.stage
  refine FlipsAt.splitting (xs := [c.A, c.D.E, ZFSet.sUnion c.D.X, c.raw, c.E,
    invFunc (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (aleph1In M.carrier) c.L.stage])
    ?_ h.list.mem
    (by simp only [List.forall_mem_cons, h.list.mem, h.ok.E_mem, sUnion_mem h.ok.X_mem,
      h.names, h.codes, hd, List.not_mem_nil, false_implies, implies_true, and_self])
    h.inside.stage h.layout.stage hg
  intro θ K k hk hout p hp
  simp only [List.forall_mem_cons] at hk
  obtain ⟨ha, he, hx, hn, hc, hi, -⟩ := hk
  obtain ⟨r, hr, hle, -, n, -, L, ht⟩ :=
    exists_normal_le h.ok h.tower B.index_top (fun _ hβ _ ↦ h.good hβ) 0 hp
  have hδ := k.inter_aleph1_isOrdinal.2
  obtain ⟨g, h0, ho, U, V, hu, hv, hru, hrv, hm, D, hd, hf⟩ := h.couple hr ⟨n, L, ht⟩ hδ
  have eq := h.fixed k hn hc hi ha he hx hout B.index_top g h0 ho hu hv hm
  refine ⟨U, V, hu, hv, hu.upward hru hp hle, hv.upward hrv hp hle, eq, D, hd, fun m hω ↦ ?_⟩
  intro β hβd hb
  have hpair := ZFSet.pair_mem_prod.mpr ⟨hδ, hω⟩
  have hf' := h.free _ hpair
  have ho' : β ∈ aleph1In M.carrier := apply_mem_codomain h.layout.stage.1 hpair
  have hβ := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In ho'
  have hj := B.index_lt hβ
  have hcoin := h.coin β hβ hf' ho'
  have h₁ := hcoin _ (res_generic B.index_top hj (B.index_subset hj) hu)
  have h₂ := hcoin _ (res_generic B.index_top hj (B.index_subset hj) hv)
  have hflip := h.bit B.index_top hv hm hβ hf' ho'
  have hchange : β ∈ changes (aleph1In M.carrier) c.L.stage g :=
    (h.layout.change hδ hω).mpr (hf _ hω hβd)
  simp only [hchange, iff_true] at hflip
  exact iff_not_self (((WithHechler.bit_iff h₂).symm.trans hb.symm).trans
    ((WithHechler.bit_iff h₁).trans hflip))

end TopologyByExample.Forcing.MixedTower.Orbit
