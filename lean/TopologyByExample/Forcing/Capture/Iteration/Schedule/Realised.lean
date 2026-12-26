/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Run
public import TopologyByExample.Forcing.PowerCollapse.Realised
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Rows

/-!
# The three profiles with large bounding and splitting numbers and a Souslin tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

open CaptureFormula UniverseProfile CreatureQSet

namespace Source

/-- The three choices for the power and the graph family all have the same
values of the other cardinal characteristics and of Borel's conjecture. -/
theorem common (s : Source.{u}) {S : ZFSet.{u}} {L : Auxiliary.{u}}
    (D : s.Parameters S) (K : s.base.Calendar T d) (hsp : speeds ⊆ T)
    (B : s.base.Built (jobs L) (D.token Z) d f s.base.κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric B.iter.poset G)
    (hcov : MeagreCoveringEqAleph1In (s.middle.extend _ hG).carrier)
    (p : Bool) (hp : p ↔ ¬ PowerAleph1EqContinuumIn (s.middle.extend _ hG).carrier) :
    (withTree p false true true false true false false).Cell (s.middle.extend _ hG).carrier := by
  have hb := B.not_bounding s.length s.ccc hG
  have hc := mt chIn_implies_boundingNumberEqAleph1In hb
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hs := B.not_splitting s.length s.ccc hG
  have hB := B.not_borel D (fun _ h ↦ h) rfl s.length s.ccc hG K hsp
  constructor <;> simp [withTree, hb, hc, hd, hn, hP, hs, hB, hcov, hp]

/-- With a large power use the function schedule. Collapsing the power gives
the corresponding profile without an uncountable Q-set at small power. -/
theorem realised_power (h : IdleRuns.{u}) :
    (withTree true false true true false true false false).Realised.{u} ∧
    (withTree false false true true false true false false).Realised.{u} := by
  obtain ⟨s, hp⟩ := power.{u}
  obtain ⟨S, hb, ⟨D⟩⟩ := s.data
  obtain ⟨d, K⟩ := s.base.speed_schedule s.length s.prepared.ch
  obtain ⟨f, B, G, hG, hcov⟩ := s.build D (empty_mem _) K (h s S hb D d K)
  have he := B.power s.length s.prepared.ch s.ccc hG hp
  have hcell := s.common D K (fun _ h ↦ h) B hG hcov true (iff_of_true rfl he)
  have hT := s.souslin B.iter hG
  exact ⟨realised_of_power _ hcell hT, realised_withTree_of_power _ hcell hT
    (B.continuum s.length s.prepared.ch s.ccc hG)⟩

/-- With small power schedule all sets of indices and obtain an uncountable Q-set. -/
theorem realised_graphs (h : GraphRuns.{u}) :
    (withQSet false true true false true false false false).Realised.{u} := by
  obtain ⟨s, hp⟩ := graphs.{u}
  obtain ⟨S, hb, ⟨D⟩⟩ := s.data
  obtain ⟨P⟩ := exists_params s.prepared.ch
  obtain ⟨d, K⟩ := s.base.graph_schedule s.length s.prepared.ch hp
  obtain ⟨f, B, G, hG, hcov⟩ := s.build D (D.graphs_mem P) K (h s S hb D P d K)
  have hQ := B.qset D P (fun _ h ↦ h) rfl s.length s.ccc hG K indices_subset
  have hT := s.souslin B.iter hG
  have hcell := s.common D K speeds_subset B hG hcov false
    (by simp [hQ.powerAleph1EqContinuumIn])
  refine realised_withQSet (s.middle.extend _ hG) ?_ (by simp [hT]) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)
  exact ⟨hcell.ch, hcell.largePower, hcell.smallSplitting, hcell.largeBounding,
    hcell.largeDominating, hcell.largeCovering, hcell.largeUniformity, hcell.borel,
    hcell.closedPartition⟩

end Source

end Plan

end TopologyByExample.Forcing.CaptureIteration
