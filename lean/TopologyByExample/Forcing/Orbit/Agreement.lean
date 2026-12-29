/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Regular
public import TopologyByExample.Forcing.Orbit.Fixed

/-!
# Reading a test from the common node

The only changes that distinguish the two translates occur above the
level of their common node. Each such change fixes all the deciding
conditions of a test at or below that level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

namespace Plan

open OrbitTree

variable {p : Plan M} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

variable {b F i j : ZFSet.{u}}

theorem Regular.agree (s : p.Regular B) (hG : IsGeneric P G)
    (hg : g ∈ Γ) (hgc : g ⊆ apply p.C α) (hh : h ∈ Γ) (hhc : h ⊆ apply p.C α)
    (hξ : ξ ∈ W) (he : node (add b g) ξ = node (add b h) ξ)
    (hf : ∀ δ ∈ apply p.C α, ξ ∈ δ →
      ∀ q ∈ apply F (ZFSet.pair i j), apply (apply p.A {δ}) q = q) :
    ZFSet.pair i j ∈ B.listed (B.index_lt hα) F (move P p.A g G) ↔
      ZFSet.pair i j ∈ B.listed (B.index_lt hα) F (move P p.A h G) := by
  have a := s.action (B.index_lt hα)
  have hd := add_fin aleph1In_mem hg hh
  unfold Book.listed
  simp only [mem_fsEvalRel, mem_genericSet (a.generic hg hG).subset,
    mem_genericSet (a.generic hh hG).subset]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun q ↦ and_congr_right fun hq ↦ ?_
  unfold move
  change (_ ∧ _) ↔ (_ ∧ _)
  refine and_congr_right fun hq' ↦ ?_
  have hp := Book.domain_mono B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)) hq'
  have hx := p.table.fixed p.layout hd hp fun δ hδ ↦
    hf δ (add_sub hgc hhc hδ) (above_of_eq hg hh hξ he hδ) q hq
  have hy := a.mul g hg _ hd q hq'
  rw [hx, add_left_cancel] at hy
  rw [hy]

theorem Regular.edge (s : p.Regular B) (hG : IsGeneric P G)
    (hg : g ∈ Γ) (hgc : g ⊆ apply p.C α) (hh : h ∈ Γ) (hhc : h ⊆ apply p.C α)
    (hξ : ξ ∈ W) (he : node (add b g) ξ = node (add b h) ξ)
    (hi : i ∈ insert ξ ξ) (hj : j ∈ insert ξ ξ) :
    ZFSet.pair i j ∈ apply (p.answers (M.extend _ hG).carrier α (genericSet P G)) g ↔
      ZFSet.pair i j ∈ apply (p.answers (M.extend _ hG).carrier α (genericSet P G)) h := by
  have a := s.action (B.index_lt hα)
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := B.subset_ext _ hG
  have hw := B.aleph1_stage _ hG
  have hm := genericSet_mem_genericExtension _ hG.toIsFilter
  rw [answer a hv hw hg hG hm, answer a hv hw hh hG hm]
  exact s.agree (hα := hα) hG hg hgc hh hhc hξ he fun δ hδ hlt ↦
    p.fixed.edge α hα ξ hξ δ hδ hlt i hi j hj

end Plan

end TopologyByExample.Forcing.Orbit
