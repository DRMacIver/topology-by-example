/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Step
import TopologyByExample.Forcing.MixedIteration.CccOrder

/-!
# The three ordinary tasks in the new iteration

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

private theorem Runs.pre (s : q.Runs B) (hn : α ≠ ∅) (hg : IsGeneric P G) :
    Hechler.IsPre W (B.rel hα G) := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := B.subset_ext _ hg
  have hw := B.aleph1_stage _ hg
  have hp := (p.layout.codes.up hv hw).pre
    (A := p.orders (M.extend _ hg).carrier α (genericSet P G)) Orbit.factors_pre
  rw [flips_eq hv hw, hw] at hp
  rcases s.decision (hα := hα) hn hg with ⟨-, he⟩ | ⟨-, -, ⟨-, he⟩ | ⟨-, he⟩⟩ | ⟨-, -, he⟩
  · rw [he]
    exact hp
  · rw [he]
    exact hp
  · rw [he]
    have hf := Book.isCccOrder_full (N := M.carrier)
    exact ⟨fun _ hx ↦ hx, hp.zero, hf.refl, hf.top, hf.trans⟩
  rw [he]
  exact q.labels.pre (q.pre _ (q.visits _ hα))

/-- The iteration uses its assigned relation at every stage. -/
theorem Runs.good (s : q.Runs B) (h : q.Support U) (α) (hα : α ∈ κ) : B.Good α := by
  by_cases hn : α = ∅
  · subst α
    exact s.anchor.good
  refine (B.good_iff hα).mpr fun K hK ↦ ?_
  have hp := s.pre (hα := hα) hn hK
  have hv : M.carrier ⊆ (M.extend _ hK).carrier := B.subset_ext _ hK
  let Q := pos (hv aleph1In_mem) (B.rel_mem_ext hα hK) hp
  have hc := s.step (hα := hα) hK h (fun i ↦ lift_hasCCC_of_prod
    (B.hasCCC (B.index_lt hα)) (s.product h (B.index_lt hα) i) hK) Q rfl rfl ⟨_, q.visits _ hα⟩
  exact ⟨hp.refl, hp.top, hp.trans, fun A ha hs hat ↦ hasCCC_of_prod hc A ha ⟨hs, hat⟩⟩

/-- All three ordinary tasks and the symmetries survive the additional stages. -/
theorem Runs.core (s : q.Runs B) (h : q.Support U) : p.Core B :=
  ⟨s.anchor, s.good h, s.action, fun _ hα hk ↦ s.first hα (.inr hk)⟩

end Scheme

end TopologyByExample.Forcing.OrbitReserve
