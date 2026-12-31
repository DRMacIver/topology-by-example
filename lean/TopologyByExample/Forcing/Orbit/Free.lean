/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Amalgam
public import TopologyByExample.Forcing.Orbit.Selection
public import TopologyByExample.Forcing.OrbitFree.Result
public import TopologyByExample.Forcing.OrbitList.Free

/-!
# Pulling free sets back along a moving branch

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

/-- At an accurate stage the amalgam is thin. The identity branch embeds
the relation requested at that stage into the amalgam. -/
theorem Core.serves (s : p.Core B) (hn : α ≠ ∅) (hk : apply p.k α = zfNat 3)
    (ha : Accurate B p.F p.U p.c hα) (hr : p.At B hα) :
    Serves V (B.rel hα G) (B.listed (B.index_lt hα) (apply p.F α) G) p.e := by
  have hd := s.amalgam_data (hα := hα) hG hn ha
  have he : p.parameter V α H =
      amalgam V (branch W p.D (B.coord G ∅)) (apply p.C α) p.j (p.answers V α H) := by
    have hn' : apply p.k α ≠ zfNat 2 := by rw [hk, Ne, zfNat_injective.eq_iff]; decide
    unfold parameter request
    rw [ite_eq_right hn', B.aleph1_stage _ hG, OrbitReals.read_eq hG]
  have ht := hd.amalgam_thin
  have h := s.kind (hα := hα) hn hG (.inr (.inr (.inr ⟨hk, he.symm ▸ ht⟩)))
  rw [hk, he] at h
  have hb := hd.embeds (empty_mem_finSubsetsIn aleph1In_mem) (ZFSet.empty_subset _)
  rw [s.answer_zero hG] at hb
  exact ⟨_, hr.later hn hG, factors_pre, _, ht, h.free, _, hb⟩

theorem Regular.freeOrBoundedIn (s : p.Regular B) (hg : IsGeneric (B.poset B.index_top) G) :
    FreeOrBoundedIn (M.extend _ hg).carrier :=
  p.lists.freeOrBoundedIn p.layout.codes s.good
    (fun α hα hn hk ha _ hh ↦ s.serves (hα := hα) hh hn hk ha.1
      (s.rule α hα (hk.symm ▸ zfNat_mem_iff.mpr (show 3 < 4 by decide)))) hg

end Plan

end TopologyByExample.Forcing.Orbit
