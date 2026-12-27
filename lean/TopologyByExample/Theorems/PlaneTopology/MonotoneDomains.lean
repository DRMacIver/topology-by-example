/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneRetractions
public import TauCetiPlane.Analysis.Normed.Module.FilledHull
public import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import TauCetiPlane.Topology.ConnectedComponents
import TopologyByExample.Theorems.PlaneTopology.FrontierBasic

/-!
# Small invariant domains for monotone retractions

Around a point of the retract, impose the same bound on the point and its
image. The resulting set has connected complement. Its component through
the chosen point has connected complement too, and is invariant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Bornology TauCeti

namespace TopologyByExample

/-- In a locally connected preconnected space, each component of an open set
with preconnected complement has preconnected complement. -/
theorem isPreconnected_compl_connectedComponentIn_of_isPreconnected_compl
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] [PreconnectedSpace X]
    {U : Set X} (ho : IsOpen U) (hu : IsPreconnected Uᶜ) (x : X) :
    IsPreconnected (connectedComponentIn U x)ᶜ := by
  refine isPreconnected_of_frontier_subset hu ?_ (compl_subset_compl.mpr
    (connectedComponentIn_subset U x))
  rw [frontier_compl]
  exact frontier_connectedComponentIn_subset_compl ho x

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]

/-- A bounded set in a nontrivial real normed space with preconnected complement contains
every point of its filled hull. -/
theorem filledHull_eq_of_isPreconnected_compl {U : Set E}
    (hb : IsBounded U) (hu : IsPreconnected Uᶜ) : filledHull U = U := by
  apply filledHull_eq_self hu
  intro h
  have hl : IsBounded (univ : Set E) := by simpa only [union_compl_self] using hb.union h
  exact NormedSpace.unbounded_univ ℝ E hl

/-- In dimension at least two a monotone retraction preserves arbitrarily small full domains
about each point of the retract. -/
theorem IsMonotoneRetraction.exists_invariant_domain {K : Set E} {r : E → E}
    (hr : IsMonotoneRetraction r K) (hd : 1 < Module.rank ℝ E)
    {x : E} (hx : x ∈ K) {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set E, x ∈ V ∧ IsOpen V ∧ IsConnected V ∧ V ⊆ ball x ε ∧
      filledHull V = V ∧ MapsTo r V V := by
  let B := ball x ε
  let U := B ∩ r ⁻¹' B
  have hB : x ∈ B := mem_ball_self hε
  have hxU : x ∈ U := ⟨hB, show r x ∈ B by rwa [hr.fix _ hx]⟩
  have ho : IsOpen U := isOpen_ball.inter (isOpen_ball.preimage hr.continuous)
  have hBc : IsPreconnected Bᶜ := by
    apply isPreconnected_compl_of_isPreconnected_frontier isOpen_ball
    rw [frontier_ball _ hε.ne']
    exact (isConnected_sphere hd _ hε.le).isPreconnected
  have hsub : connectedComponentIn U x ⊆ B :=
    (connectedComponentIn_subset _ _).trans inter_subset_left
  refine ⟨_, mem_connectedComponentIn hxU, ho.connectedComponentIn,
    isConnected_connectedComponentIn_iff.mpr hxU, hsub, ?_, hr.mapsTo_component hx hB⟩
  exact filledHull_eq_of_isPreconnected_compl (isBounded_ball.subset hsub)
    (isPreconnected_compl_connectedComponentIn_of_isPreconnected_compl ho
      (hr.isPreconnected_compl_inter_preimage hBc) x)

end TopologyByExample
