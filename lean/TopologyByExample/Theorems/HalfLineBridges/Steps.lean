/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Ports

/-!
# Extending a tile to the next mark

A tile followed by a connector uses only its own cells and the first port of
the next tile. The initial port is still free.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Ports

variable {X Y : Type} {L : Set X} {P : Ports Y L} {b : Bool}

namespace Tile

variable {S T : Set X} (t : P.Tile b S) (u : P.Tile b T) (c : P.Links) (h : Disjoint S T)

theorem joins (h : Disjoint S T) : t.path.Joins (c b t.target u.source).path where
  eq := t.last.trans (c b t.target u.source).first.symm
  common y hy hk := by
    rcases (c b t.target u.source).support hk with hg | hg
    · exact t.final y hy hg
    exact (disjoint_left.mp (P.disjoint h) (t.support hy) (P.port_subset u.source_mem b hg)).elim

/-- Travel through the whole tile and continue as far as the next tile. -/
def step (h : Disjoint S T) : Route Y := Route.cat (t.joins u c h)

@[simp] theorem step_first : (t.step u c h).first = P.mark t.source b :=
  (Route.cat_first _).trans t.first

@[simp] theorem step_last : (t.step u c h).last = P.mark u.source b :=
  (Route.cat_last _).trans (c b t.target u.source).last

@[simp] theorem step_from : (t.step u c h).fromFirst = P.inner t.source b :=
  (Route.cat_fromFirst _).trans t.starts

@[simp] theorem step_to : (t.step u c h).toLast = P.outer u.source b :=
  (Route.cat_toLast _).trans (c b t.target u.source).ends

theorem step_track : (t.step u c h).track = t.path.track ∪ (c b t.target u.source).path.track :=
  Route.cat_track _

theorem step_inside : (t.step u c h).track ⊆ P.region S ∪ P.port u.source b := by
  rw [step_track]
  exact union_subset (t.support.trans subset_union_left) (fun _ hy ↦
    ((c b t.target u.source).support hy).imp (fun hh ↦ P.port_subset t.target_mem (!b) hh) id)

theorem step_region : (t.step u c h).track ⊆ P.region S ∪ P.region T :=
  (t.step_inside u c h).trans (union_subset_union_right _ (P.port_subset u.source_mem b))

theorem step_initial {y : Y} (hy : y ∈ (t.step u c h).track) (hw : y ∈ P.port t.source b) :
    y = (t.step u c h).first := by
  rw [step_first, ← t.first]
  rw [step_track] at hy
  rcases hy with hy | hy
  · exact t.initial y hy hw
  rcases (c b t.target u.source).support hy with hg | hg
  · have he : t.target = t.source :=
      Subtype.ext (P.unique (P.inside _ _ hg) (P.inside _ _ hw))
    rw [he] at hg
    exact (disjoint_left.mp (P.separate t.source b) hw hg).elim
  exact (disjoint_left.mp (P.disjoint h) (P.port_subset t.source_mem b hw)
    (P.port_subset u.source_mem b hg)).elim

theorem step_follows {G : Y → Filter Y} (hc : Compatible c G) (hf : t.path.Follows G) :
    (t.step u c h).Follows G := by
  refine Route.cat_follows _ hf (hc.follows _ _ _) ?_
  rw [t.ends, Connector.starts, t.last, hc.mark]

end Tile

end Ports

end TopologyByExample.HalfLineBridges
