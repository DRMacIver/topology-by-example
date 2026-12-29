/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Nodes
public import TopologyByExample.Forcing.Orbit.Agreement
public import TopologyByExample.Forcing.Orbit.Selection
public import TopologyByExample.Forcing.OrbitTarget.Result

/-!
# A Q-set carried by the moving branch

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

open OrbitTree OrbitTarget

variable {p : Plan M} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

variable (hG : IsGeneric (B.poset (B.index_lt hα)) G)

local notation "V" => CTM.carrier (CTM.extend M _ hG)
local notation "H" => genericSet P G

/-- The promise set in the distinguished factor gives the desired trace
on the moving list. At every shared node all translates request the
same decision. -/
theorem Core.separates (s : p.Core B) (hn : α ≠ ∅) (hk : apply p.k α = zfNat 2) :
    Separates V (B.rel hα G) (B.listed (B.index_lt hα) (apply p.F α) G)
      (branch W p.D (B.coord G ∅)) p.z p.e := by
  have hpos := empty_mem_of_isOrdinal (isOrdinal_aleph2In.mem hα) hn
  have hv : M.carrier ⊆ V := B.subset_ext _ hG
  have hw := B.aleph1_stage _ hG
  have hi := OrbitTarget.labels hv p.layout.start.label
  have hc := hv (apply_mem p.layout.sets (trans aleph2In_mem hα))
  have he : p.parameter V α H =
      target V (branch W p.D (B.coord G ∅)) (apply p.C α) p.z (p.answers V α H) := by
    unfold parameter request
    rw [ite_eq_left hk, hw, OrbitReals.read_eq hG]
  have hs : p.parameter V α H ⊆ cantorRealsIn V := by
    rw [he]
    exact fun _ hx ↦ ran_subset_of_isFunc hi.1 (target_subset hx)
  have hr := s.small α hα (hk.symm ▸ zfNat_mem_iff.mpr (show 2 < 3 by decide))
  have h := s.kind (hα := hα) hn hG (.inr (.inr (.inl ⟨hk, hs⟩)))
  rw [hk, he] at h
  refine separates_of_target hi (s.nodes hG hpos) ?_
    (target_mem (branch_mem hG p) hc (hv p.layout.start.labels) (answers_mem hG p))
    (hr.later hn hG) factors_pre h.separation (s.answer_zero hG)
  rw [flips_eq hv hw, hw]
  intro g hg hgc ξ hξ hx
  exact s.edge (hα := hα) hG hg hgc (empty_mem_finSubsetsIn aleph1In_mem)
    (ZFSet.empty_subset _) hξ (by rw [add_empty]; exact hx)
    (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _)

theorem Core.movingQSet (s : p.Core B) (hg : IsGeneric (B.poset B.index_top) G) :
    OrbitReals.MovingQSet (M.extend _ hg).carrier (aleph1In M.carrier)
      (branch (aleph1In M.carrier) p.D (B.coord G ∅)) p.z :=
  OrbitTarget.movingQSet p.lists p.layout.codes p.layout.start s.good s.first.eq
    (fun _ hα hn hk _ hh ↦ s.separates (hα := hα) hh hn hk) hg

theorem Core.existsQSetIn (s : p.Core B) (hg : IsGeneric (B.poset B.index_top) G) :
    ExistsQSetIn (M.extend _ hg).carrier :=
  (s.movingQSet hg).existsQSetIn

end Plan

end TopologyByExample.Forcing.Orbit
