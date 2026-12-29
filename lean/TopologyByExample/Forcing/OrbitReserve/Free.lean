/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Core
public import TopologyByExample.Forcing.Orbit.Free
public import TopologyByExample.Forcing.OrbitVisit.Coord
import TopologyByExample.Forcing.OrbitVisit.Result

/-!
# Free sets and generic filters

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

open Orbit.Plan OrbitProduct

namespace Scheme

variable {p : Orbit.Plan M} {q : Scheme p} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

variable {U : ForcingPoset M.carrier}

open OrbitList

theorem Runs.late (s : q.Runs B) {S} (hS : S ∈ q.X) : OrbitVisit.Late B (copy W q.w S) := by
  intro α hα
  obtain ⟨β, hβ, h, hk, he⟩ := q.late _ hS _ hα
  have hn : β ≠ ∅ := fun e ↦ ZFSet.notMem_empty _ (e ▸ h)
  exact ⟨_, hβ, h, fun K hK ↦ by rw [s.reserved (hα := hβ) hn hk hK, he]⟩

/-- The final extension contains a generic filter over the ground for
each order on the reserved list. -/
theorem Runs.supplies (s : q.Runs B) (h : q.Support U) (hg : IsGeneric (B.poset B.index_top) G)
    {S} (hS : S ∈ q.X) :
    ∃ g ∈ (M.extend _ hg).carrier, Hechler.IsGenericSet M.carrier W S g := by
  obtain ⟨g, hm, hh⟩ := OrbitVisit.supplies (s.good h) (s.late hS) hg
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := B.subset_ext _ hg
  exact q.labels.generic hv aleph1In_mem q.values (trans q.mem hS) (q.pre _ hS) hm hh

private theorem proposal (p : Orbit.Plan M) (hn : α ≠ ∅) (hg : IsGeneric P G) :
    p.proposed (M.extend _ hg).carrier α (genericSet P G) ∈ (M.extend _ hg).carrier ∧
      Orbit.Rule (M.extend _ hg).carrier (p.proposed (M.extend _ hg).carrier α (genericSet P G))
        (genericSet P G) α p.R p.A p.C p.F p.D p.z p.j p.k p.L p.e := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := B.subset_ext _ hg
  have hw := B.aleph1_stage _ hg
  obtain ⟨r, hm, -, hr⟩ := p.choice hα hg
  have he : r = p.proposed (M.extend _ hg).carrier α (genericSet P G) := by
    rcases hr with ⟨he, -⟩ | ⟨-, he⟩
    · exact (hn he).elim
    rw [he, fsDomain_eq_of_subset hv hw (trans aleph2In_mem hα), flips_eq hv hw, hw]
  exact he ▸ And.intro hm hr

/-- At a reliable free stage the test always succeeds. The proposed product
is ccc even in every final extension. Later visits to the reserved orders
would turn a failure of the test into an uncountable antichain there. -/
theorem Runs.accepted (s : q.Runs B) (h : q.Support U) (ht : q.t = ∅)
    (hn : α ≠ ∅) (hk : apply p.k α = zfNat 3) (ha : Reliable B p.F p.U p.c hα) :
    p.At B hα := by
  intro K hK
  obtain ⟨hm, hr⟩ := proposal (hα := hα) p hn hK
  rcases s.free (hα := hα) hn hk hK with ⟨-, he⟩ | ⟨hf, -⟩
  · rwa [he]
  exfalso
  apply hf
  refine ⟨ht, fun S hS ↦ ?_⟩
  have hv : M.carrier ⊆ (M.extend _ hK).carrier := B.subset_ext _ hK
  exact (OrbitVisit.linked (s.good h) (s.late hS) hα hK hm
    (fun _ hl he ↦ (s.core h).through hK hn ha hl he)).of_copy (hv aleph1In_mem)
      (hv q.values) q.labels

theorem Runs.freeOrBoundedIn (s : q.Runs B) (h : q.Support U) (ht : q.t = ∅)
    (hg : IsGeneric (B.poset B.index_top) G) : FreeOrBoundedIn (M.extend _ hg).carrier :=
  p.lists.freeOrBoundedIn p.layout.codes (s.good h)
    (fun _ hα hn hk ha _ hh ↦ (s.core h).serves (hα := hα) hh hn hk ha.1
      (s.accepted h ht hn hk ha)) hg

end Scheme

end TopologyByExample.Forcing.OrbitReserve
