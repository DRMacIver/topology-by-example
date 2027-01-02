/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.CorsonRelation
public import TopologyByExample.Forcing.Internal.Subspace
public import TopologyByExample.Forcing.Internal.SpaceLaw
public import TopologyByExample.Forcing.Internal.RelabelCovers
public import TopologyByExample.Forcing.Preservation.Relations

/-!
# Agreement on Corson witnesses and hereditary paracompactness

First pass to unindexed covers and relations on the power set of the
carrier. Their bounded domains are common to both models. This also
handles subspaces, without assuming that the original index sets
belong to the lower model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Internal

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {e : Agreement M N} {X τ A : ZFSet.{u}}

namespace Agreement.OnSpace

variable (h : e.OnSpace X τ)
include h

theorem paracompact (ho : IsTopology M X τ) :
    Paracompact N X τ ↔ Paracompact M X τ := by
  rw [paracompact_iff_covers (e.subset h.carrier.mem) (e.subset h.opens.mem)
      (h.topology.mpr ho),
    paracompact_iff_covers h.carrier.mem h.opens.mem ho,
    ParacompactCovers, ParacompactCovers, h.opens.powerset]
  refine forall₂_congr fun U hu ↦ imp_congr_right fun _ ↦
    exists_congr fun V ↦ and_congr_right fun hv ↦ ?_
  rw [Internal.LocallyFinite, Internal.LocallyFinite, e.finsets (h.opens.part hv).mem]

theorem hereditaryParacompact (hp : e.Bounded (powersetIn M X)) (ho : IsTopology M X τ) :
    HereditarilyParacompact N X τ ↔ HereditarilyParacompact M X τ := by
  rw [HereditarilyParacompact, HereditarilyParacompact, h.carrier.powerset]
  refine forall₂_congr fun Y hy ↦ ?_
  have hy' := h.carrier.part hy
  have hm := subspaceOpens_mem h.opens.mem hy'.mem
  have eq : subspaceOpens N τ Y = subspaceOpens M τ Y := by
    rw [subspaceOpens, subspaceOpens, hy'.powerset]
  rw [eq]
  let S : Space M := ⟨X, τ, h.carrier.mem, h.opens.mem, ho⟩
  have ht : IsTopology M Y (subspaceOpens M τ Y) := (S.part hy).traces_topology
  have hs : subspaceOpens M τ Y ⊆ powersetIn M X := by
    intro W hw
    exact (mem_powersetIn h.carrier.mem).mpr ⟨trans hm hw, fun _ hz ↦
      ((mem_powersetIn h.carrier.mem).mp hy).2 (ht.subset hw hz)⟩
  exact (OnSpace.mk hy' (hp.of_subset hm hs)).paracompact ht

theorem corson (hp : e.Bounded (powersetIn M X)) :
    HasCorsonFamily N X τ ↔ HasCorsonFamily M X τ := by
  rw [hasCorsonFamily_iff_relation (e.subset h.carrier.mem),
    hasCorsonFamily_iff_relation h.carrier.mem, HasCorsonRelation, HasCorsonRelation,
    h.carrier.powerset, hp.relations hp]
  refine exists_congr fun R ↦ and_congr_right fun hr ↦ ?_
  have hm := trans (powersetIn_mem (prod_mem hp.mem hp.mem)) hr
  rw [CorsonRelation, CorsonRelation]
  exact and_congr_right fun _ ↦ and_congr
    (forall₂_congr fun _ hx ↦ e.countable (incident_mem hm (trans h.carrier.mem hx))) Iff.rfl

end Agreement.OnSpace

namespace Internal

/-- The local test of Hp and its preservation under agreement. -/
def Hp.law : SpaceLaw.{u} Hp where
  test := _
  spec _ _ := Iff.rfl
  agrees h hp ho := by
    rw [h.compact, h.completelyNormal, h.corson hp, h.hereditaryParacompact hp ho]
  invariant e h := by
    rw [e.compact h, e.hausdorff h, e.completelyNormal h, e.corson h, e.hereditaryParacompact h]

end Internal

end TopologyByExample.Forcing
