/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Regular
public import TopologyByExample.Forcing.Orbit.Parameter
public import TopologyByExample.Forcing.Orbit.Anchor
public import TopologyByExample.Forcing.Orbit.Countable
public import TopologyByExample.Forcing.OrbitChoice.Lift
import TopologyByExample.Forcing.Preservation.GCH

/-!
# Selecting a suitable order at the identity coordinate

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

open OrbitChoice

/-- The first two kinds need no parameter. For the last two, the parameter
must describe a family of reals or a thin relation, respectively. -/
@[expose] def Valid (V : Set ZFSet.{u}) [TransitiveModel V] (k x : ZFSet.{u}) : Prop :=
  k = ∅ ∨ k = zfNat 1 ∨ (k = zfNat 2 ∧ x ⊆ cantorRealsIn V) ∨
    (k = zfNat 3 ∧ FreePoset.Thin V x)

theorem Valid.exists_kind {V V' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel V']
    {k x : ZFSet.{u}} (h : Valid V' k x) (he : Extension V V') (hx : x ∈ V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Kind V' k x R := by
  rcases h with rfl | rfl | ⟨rfl, hs⟩ | ⟨rfl, ht⟩
  · exact he.hechler x
  · exact he.prikry x
  · exact he.separation hx hs
  · exact he.free hx ht

variable {p : Plan M} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

/-- The orbit extension supplies a numbered order of the required kind.
Hence the search along the ground list of names succeeds. -/
theorem Regular.kind (s : p.Regular B) (hn : α ≠ ∅) (hG : IsGeneric P G)
    (h : Valid (M.extend _ hG).carrier (apply p.k α)
      (p.parameter (M.extend _ hG).carrier α (genericSet P G))) :
    Kind (M.extend _ hG).carrier (apply p.k α)
      (p.parameter (M.extend _ hG).carrier α (genericSet P G))
      (apply (p.orders (M.extend _ hG).carrier α (genericSet P G)) ∅) := by
  have a := s.action (B.index_lt hα)
  have hc := apply_mem p.layout.sets (trans aleph2In_mem hα)
  have hcc := B.hasCCC (B.index_lt hα)
  have hg := a.sat_generic hc hG
  have hcc' := a.ccc hc hcc
  have hw := B.aleph1_stage _ hG
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := B.subset_ext _ hG
  have hpos := empty_mem_of_isOrdinal (isOrdinal_aleph2In.mem hα) hn
  have ha := p.table.anchored p.layout s.first a hpos hG (p.fixed.prefix α hα)
  have hu : Extension (M.extend _ hg).carrier (M.extend _ hG).carrier :=
    ⟨a.sat_sub hc hG, hw.trans (ccc_aleph1In_eq M _ hcc' hg).symm,
      fun _ hx hi _ hy hs hcy ↦ a.countable hc hG hcc ha hx hi hy hs hcy,
      gchIn_implies_chIn (ccc_small_preserves_gchIn M _ hcc'
        (hasInjectionIn_fsDomain_aleph1 hα) p.gch hg)⟩
  obtain ⟨R, hr, -, hk⟩ := h.exists_kind hu (parameter_mem s.first a hpos hc hG)
  have hs := p.listing.kind (Q := a.preorder hc)
    (Book.domain_mono B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)))
    hg hw hr hk
  rw [a.sat_set hc hG] at hs
  rw [at_orders a hv hw (empty_mem_finSubsetsIn aleph1In_mem) hG, a.move_empty hG]
  unfold selected factor
  rw [flips_eq hv hw]
  exact hs

end Plan

end TopologyByExample.Forcing.Orbit
