/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Shrink
public import TopologyByExample.Theorems.HlcDimension.Reduction
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Open crossings and small closed links

In a domain without local cut points there is an open connected
crossing avoiding a ball about any one point. Shrink a connected
neighborhood of that point to fit within a much smaller ball.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

open Metric

variable {X : Type*} [MetricSpace X]

/-- An open connected region with two designated ends. -/
structure Domain (X : Type*) [MetricSpace X] where
  /-- The ambient region. -/
  area : Set X
  /-- First end. -/
  start : Set X
  /-- Second end. -/
  goal : Set X
  /-- Openness of the region. -/
  area_open : IsOpen area
  /-- Connectedness of the region. -/
  connected : IsConnected area
  /-- Openness of the first end. -/
  start_open : IsOpen start
  /-- Openness of the second end. -/
  goal_open : IsOpen goal
  /-- Both ends are occupied. -/
  start_nonempty : start.Nonempty
  /-- The second end is occupied. -/
  goal_nonempty : goal.Nonempty
  /-- The first end lies inside the region. -/
  start_sub : start ⊆ area
  /-- The second end lies inside the region. -/
  goal_sub : goal ⊆ area
  /-- The ends are disjoint. -/
  disjoint : Disjoint start goal

namespace Domain

variable (d : Domain X)

/-- A closed connected set in the region reaching its first end. -/
structure Arm (K : Set X) : Prop where
  /-- It is closed even in the ambient space. -/
  closed : IsClosed K
  /-- The set is connected. -/
  connected : IsConnected K
  /-- It remains within the domain. -/
  sub : K ⊆ d.area
  /-- It reaches the first end. -/
  start : (K ∩ d.start).Nonempty

/-- A crossing of the domain by an open connected set. -/
structure Crossing (U : Set X) : Prop where
  /-- The crossing is open. -/
  isOpen : IsOpen U
  /-- The crossing is connected. -/
  connected : IsConnected U
  /-- The crossing stays in the region. -/
  sub : U ⊆ d.area
  /-- The crossing reaches the first end. -/
  start : (U ∩ d.start).Nonempty
  /-- The crossing reaches the second end. -/
  goal : (U ∩ d.goal).Nonempty

/-- Two disjoint closed connected crossings exist. -/
def Split : Prop :=
  ∃ K L, d.Arm K ∧ d.Arm L ∧ (K ∩ d.goal).Nonempty ∧ (L ∩ d.goal).Nonempty ∧ Disjoint K L

/-- A small closed connected set with a much larger ball still bypassable. -/
structure Link where
  /-- The closed connected link. -/
  piece : Set X
  /-- Center of a containing ball. -/
  center : X
  /-- Radius of the containing ball. -/
  radius : ℝ
  /-- Closedness of the link. -/
  closed : IsClosed piece
  /-- Connectedness of the link. -/
  connected : IsConnected piece
  /-- The link lies in the region. -/
  sub : piece ⊆ d.area
  /-- Its radius is positive. -/
  pos : 0 < radius
  /-- The link lies in the prescribed ball. -/
  small : piece ⊆ ball center radius
  /-- A crossing avoids a much larger concentric ball. -/
  avoid : ∃ U, d.Crossing U ∧ Disjoint U (ball center (100 * radius))

variable [LocallyConnectedSpace X]

theorem avoiding (h : NoLocalCuts X) (x : X) :
    ∃ r : ℝ, 0 < r ∧ ∃ U, d.Crossing U ∧ Disjoint U (ball x (100 * r)) := by
  obtain ⟨a, ha⟩ := d.start_nonempty
  obtain ⟨b, hb⟩ := d.goal_nonempty
  have hs := two_of_open d.connected d.start_open ⟨d.start_sub ha, ha⟩
    (d.goal_sub hb) (disjoint_left.mp d.disjoint.symm hb)
  have ht := two_of_open d.connected d.goal_open ⟨d.goal_sub hb, hb⟩
    (d.start_sub ha) (disjoint_left.mp d.disjoint ha)
  obtain ⟨p, hp, hpx⟩ := hs.exists_ne x
  obtain ⟨q, hq, hqx⟩ := ht.exists_ne x
  have hp' : p ∈ d.area \ {x} := ⟨hp.1, hpx⟩
  have hq' : q ∈ d.area \ {x} := ⟨hq.1, hqx⟩
  obtain ⟨U, hu, hc, hpu, hqu, he⟩ := shrink_pair (d.area_open.sdiff isClosed_singleton)
    ⟨⟨p, hp'⟩, h _ d.area_open d.connected x⟩ hp' hq'
  have hn : x ∉ closure U := fun hm ↦ (he hm).2 rfl
  obtain ⟨r, hr, hs'⟩ := Metric.isOpen_iff.mp isClosed_closure.isOpen_compl x hn
  refine ⟨r / 100, by linarith, U, ⟨hu, hc, subset_closure.trans (he.trans sdiff_subset),
    ⟨p, hpu, hp.2⟩, ⟨q, hqu, hq.2⟩⟩, ?_⟩
  rw [show 100 * (r / 100) = r by linarith]
  exact disjoint_left.mpr fun _ h₁ h₂ ↦ hs' h₂ (subset_closure h₁)

theorem link_cover (h : NoLocalCuts X) {x : X} (hx : x ∈ d.area) :
    ∃ L : d.Link, x ∈ interior L.piece := by
  obtain ⟨r, hr, he⟩ := d.avoiding h x
  obtain ⟨V, hv, hc, hxv, hs⟩ := shrink_point (d.area_open.inter isOpen_ball)
    ⟨hx, mem_ball_self hr⟩
  exact ⟨⟨closure V, x, r, isClosed_closure, hc.closure, hs.trans inter_subset_left,
    hr, hs.trans inter_subset_right, he⟩, interior_maximal subset_closure hv hxv⟩

end Domain

end TopologyByExample.HlcDimension
