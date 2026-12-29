/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Nodes
public import TopologyByExample.Forcing.Orbit.Agreement
public import TopologyByExample.Forcing.OrbitList.Stage

/-!
# The scheduled thin relations can be amalgamated

Checking edges alone would miss common upper bounds appearing after
the two branches separate. The second list provides precisely these
tests on finite sets of levels.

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

theorem Regular.amalgam_data (s : p.Regular B) (hn : α ≠ ∅)
    (ha : Accurate B p.F p.U p.c hα) :
    Data V (branch W p.D (B.coord G ∅)) (apply p.C α) p.j (p.answers V α H) := by
  have hv : M.carrier ⊆ V := B.subset_ext _ hG
  have hw := B.aleph1_stage _ hG
  have hΓ := flips_eq hv hw
  have a := s.action (B.index_lt hα)
  have hm := genericSet_mem_genericExtension _ hG.toIsFilter
  have ht := p.layout.start
  have hd := s.nodes hG (empty_mem_of_isOrdinal (isOrdinal_aleph2In.mem hα) hn)
  rw [hΓ, hw] at hd
  refine ⟨branch_mem hG p, hv (apply_mem p.layout.sets (trans aleph2In_mem hα)),
    hv ht.numbers, answers_mem hG p, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [hΓ]
  · rw [hw]
    exact fun _ hg _ hξ ↦ apply_mem_codomain ht.num.1 (hd _ hg _ hξ)
  · rw [hw]
    exact fun _ hg _ hh _ hξ _ hη ↦ ht.num.apply_inj (hd _ hg _ hξ) (hd _ hh _ hη)
  · rw [hw]
    exact fun _ hg _ hξ _ hη ↦ ht.num_mono (hd _ hg _ hξ) (hd _ hg _ hη)
  · intro g hg _
    rw [answer a hv hw hg hG hm]
    have h := (ha _ (a.generic hg hG)).1
    simp only [a.extension_eq hg hG] at h
    exact h
  · rw [hw]
    intro g hg hgc h hh hhc ξ hξ he i hi
    exact (s.edge (hα := hα) (b := branch W p.D (B.coord G ∅)) hG hg hgc hh hhc hξ he
      (ZFSet.mem_insert_of_mem _ hi) (ZFSet.mem_insert _ _)).mp
  rw [hw]
  intro g hg hgc h hh hhc ξ hξ he t hy hs
  rw [answer a hv hw hg hG hm, answer a hv hw hh hG hm]
  unfold Upper
  rw [← (ha _ (a.generic hg hG)).2 t hy, ← (ha _ (a.generic hh hG)).2 t hy]
  exact (s.agree (hα := hα) (b := branch W p.D (B.coord G ∅)) (F := apply p.U α)
    (i := apply p.c t) (j := apply p.c t) hG hg hgc hh hhc hξ he
    fun δ hδ hlt ↦ p.fixed.upper α hα ξ hξ δ hδ hlt t hy hs).mp

end Plan

end TopologyByExample.Forcing.Orbit
