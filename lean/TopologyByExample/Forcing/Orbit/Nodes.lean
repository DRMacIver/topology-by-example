/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Regular

/-!
# All the translated nodes and their tests in an initial extension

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

variable {p : Plan M} {hα : B.Index α}

local notation "P" => B.poset hα

variable (hG : IsGeneric (B.poset hα) G)

local notation "V" => CTM.carrier (CTM.extend M _ hG)
local notation "H" => genericSet P G

theorem answers_mem (p : Plan M) : p.answers V α H ∈ V := by
  have hv : M.carrier ⊆ V := B.subset_ext _ hG
  exact readings_mem (hv (fsDomain_mem (B.index_mem hα))) (hv p.table.mem)
    (hv (apply_mem p.lists.mem (B.index_mem hα))) (genericSet_mem_genericExtension _ hG.toIsFilter)

theorem Regular.answer_zero (s : p.Regular B) :
    apply (p.answers V α H) ∅ = B.listed hα (apply p.F α) G := by
  have hv : M.carrier ⊆ V := B.subset_ext _ hG
  have a := s.action hα
  rw [answer a hv (B.aleph1_stage _ hG) (empty_mem_finSubsetsIn aleph1In_mem) hG
    (genericSet_mem_genericExtension _ hG.toIsFilter), a.move_empty hG]

theorem branch_mem (p : Plan M) : branch W p.D (B.coord G ∅) ∈ V := by
  have hv : M.carrier ⊆ V := B.subset_ext _ hG
  rw [← OrbitReals.read_eq hG]
  exact OrbitReals.read_mem (hv aleph1In_mem) (hv p.layout.start.table)
    (genericSet_mem_genericExtension _ hG.toIsFilter)

theorem Regular.nodes (s : p.Regular B) (hpos : ∅ ∈ α) :
    ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ ξ ∈ aleph1In V,
      node (add (branch W p.D (B.coord G ∅)) g) ξ ∈ p.N := by
  have hv : M.carrier ⊆ V := B.subset_ext _ hG
  have hw := B.aleph1_stage _ hG
  rw [flips_eq hv hw, hw]
  exact fun _ hg _ hξ ↦ p.layout.start.node_mem (coord_generic s.first.good s.first.eq hG hpos)
    hg hξ

end Plan

end TopologyByExample.Forcing.Orbit
