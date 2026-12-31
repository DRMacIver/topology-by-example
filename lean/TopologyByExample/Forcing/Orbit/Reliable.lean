/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Amalgam
import TopologyByExample.Forcing.OrbitFree.Result
public import TopologyByExample.Forcing.OrbitProduct.Upward

/-!
# Parameters that stay thin through the tail

Restricting a translated generic filter gives the translated restriction.
At a reliable stage all the relations in the amalgam are therefore thin
in the final model, even if this stage uses a different order.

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

open OrbitTree OrbitFree OrbitList

variable {p : Plan M} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

variable (hG : IsGeneric (B.poset (B.index_lt hα)) G)

local notation "V" => CTM.carrier (CTM.extend M _ hG)
local notation "H" => genericSet P G

variable {L : Set ZFSet.{u}}

theorem Core.res_move (s : p.Core B) (hα : α ∈ κ) (hg : g ∈ Γ) :
    B.res (move (B.poset B.index_top) p.A g L) α =
      move (B.poset (B.index_lt hα)) p.A g (B.res L α) := by
  have hi := B.index_lt hα
  exact Set.ext fun i ↦ ⟨fun h ↦ ⟨h.2, h.1.2, (s.action hi).point _ hg i h.2⟩,
    fun h ↦ ⟨⟨Book.domain_mono B.index_top hi (B.index_subset hi) h.1, h.2.1⟩, h.1⟩⟩

private theorem later_thin {U N : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel N]
    {A C j S : ZFSet.{u}} (hs : U ⊆ N) (hw : aleph1In N = aleph1In U)
    (h : Data U A C j S) (ht : ∀ g ∈ finSubsetsIn U (aleph1In U), FreePoset.Thin N (apply S g)) :
    FreePoset.Thin N (amalgam U A C j S) := by
  have hf : finSubsetsIn N (aleph1In N) = finSubsetsIn U (aleph1In U) := by
    rw [hw, finSubsetsIn_eq_of_subset hs aleph1In_mem]
  have d : Data N A C j S := by
    refine ⟨hs h.branch, hs h.club, hs h.code, hs h.rel, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      rw [hf] <;> try rw [hw]
    exacts [h.value, h.inj, h.inc, fun g hg _ ↦ ht g hg, h.edge, h.upper]
  have ha := d.amalgam_thin
  unfold amalgam at ha ⊢
  rwa [hf, hw] at ha

theorem Core.remains (s : p.Core B) (hn : α ≠ ∅) (hk : apply p.k α = zfNat 3)
    (ha : Reliable B p.F p.U p.c hα)
    (hl : IsGeneric (B.poset B.index_top) L) (hr : B.res L α = G) :
    FreePoset.Thin (M.extend _ hl).carrier (p.parameter V α H) := by
  subst G
  have hd := s.amalgam_data (hα := hα) hG hn ha.1
  have hi := B.index_lt hα
  have hu := Book.extend_mono B.index_top hi (B.index_subset hi) hl hG
  have hw := (B.aleph1_stage B.index_top hl).trans (B.aleph1_stage hi hG).symm
  have hn' : apply p.k α ≠ zfNat 2 := by rw [hk, Ne, zfNat_injective.eq_iff]; decide
  unfold parameter request
  rw [ite_eq_right hn', B.aleph1_stage _ hG, OrbitReals.read_eq hG]
  refine later_thin hu hw hd ?_
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := B.subset_ext _ hG
  rw [flips_eq hv (B.aleph1_stage hi hG)]
  intro g hg
  have a := s.action B.index_top
  have ht := ha.2 _ (a.generic hg hl)
  simp only [a.extension_eq hg hl, s.res_move hα hg] at ht
  rw [answer (s.action hi) hv (B.aleph1_stage hi hG) hg hG
    (genericSet_mem_genericExtension _ hG.toIsFilter)]
  exact ht

end Plan

end TopologyByExample.Forcing.Orbit
