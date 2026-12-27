/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.DiscCrosscuts
import TopologyByExample.Theorems.PlaneTopology.ContactSeparation
import TauCetiPlane.Topology.ConnectedComponents
import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Intersections of closed interior components

Two components of the interior of a compact locally connected
plane set with connected complement can meet in their closures
only at a single point. Two contacts would give crosscuts through
the two components with a disconnected intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set Topology TauCeti

namespace TopologyByExample

/-- The boundary of an interior component lies in the original
boundary in any locally connected space. -/
theorem frontier_component_interior_subset {X : Type*} [TopologicalSpace X]
    [LocallyConnectedSpace X] (K : Set X) (x : X) :
    frontier (connectedComponentIn (interior K) x) ⊆ frontier K :=
  fun _ h ↦ ⟨closure_mono ((connectedComponentIn_subset _ _).trans interior_subset) h.1,
    frontier_connectedComponentIn_subset_compl isOpen_interior x h⟩

variable {K : Set ℂ} {x y : ℂ} [LocallyConnectedSpace K]

/-- Two different interior components of a locally connected full
compactum have at most one common boundary point. -/
theorem subsingleton_frontier_inter_of_ne_component (hk : IsCompact K)
    (hu : IsPreconnected Kᶜ) (hx : x ∈ interior K) (hy : y ∈ interior K)
    (hne : connectedComponentIn (interior K) x ≠ connectedComponentIn (interior K) y) :
    (frontier (connectedComponentIn (interior K) x) ∩
      frontier (connectedComponentIn (interior K) y)).Subsingleton := by
  let U := connectedComponentIn (interior K) x
  let V := connectedComponentIn (interior K) y
  intro p hp q hq
  by_contra hpq
  obtain ⟨e, -, -, he, -⟩ := exists_homeomorph_image_ball_component_interior hk hu hx
  obtain ⟨f, -, -, hf, -⟩ := exists_homeomorph_image_ball_component_interior hk hu hy
  obtain ⟨A, ha, hca, hua, hpa, hqa, ha'⟩ :=
    exists_full_crosscut_of_ball e he hp.1 hq.1 hpq
  obtain ⟨B, hb, hcb, hub, hpb, hqb, hb'⟩ :=
    exists_full_crosscut_of_ball f hf hp.2 hq.2 hpq
  have hpqA : ({p, q} : Set ℂ) ⊆ A := insert_subset hpa (singleton_subset_iff.mpr hqa)
  have hpqB : ({p, q} : Set ℂ) ⊆ B := insert_subset hpb (singleton_subset_iff.mpr hqb)
  have hpqK : ({p, q} : Set ℂ) ⊆ K := by
    have hpK := hk.isClosed.frontier_subset (frontier_component_interior_subset K x hp.1)
    have hqK := hk.isClosed.frontier_subset (frontier_component_interior_subset K x hq.1)
    exact insert_subset hpK (singleton_subset_iff.mpr hqK)
  have hsub : A ∪ B ⊆ K := union_subset
    (ha'.trans (union_subset ((connectedComponentIn_subset _ _).trans interior_subset) hpqK))
    (hb'.trans (union_subset ((connectedComponentIn_subset _ _).trans interior_subset) hpqK))
  have hi := isPreconnected_inter_of_separate_components hk.isBounded hu ha hb hca hcb
    hua hub hsub (fun _ h ↦ (ha' h.1).resolve_right fun h' ↦ h.2 (hpqB h'))
    (fun _ h ↦ (hb' h.1).resolve_right fun h' ↦ h.2 (hpqA h')) hne
  have heq : A ∩ B ⊆ {p, q} := by
    intro z hz
    by_contra h
    have hu : z ∈ U := (ha' hz.1).resolve_right h
    have hv : z ∈ V := (hb' hz.2).resolve_right h
    exact hne ((connectedComponentIn_eq hu).trans (connectedComponentIn_eq hv).symm)
  have hfin := ((finite_singleton q).insert p).subset heq
  exact hpq (hi.isDiscrete_iff_subsingleton.mp hfin.isDiscrete ⟨hpa, hpb⟩ ⟨hqa, hqb⟩)

/-- The same contact bound holds for the entire closures. -/
theorem subsingleton_closure_inter_of_ne_component (hk : IsCompact K)
    (hu : IsPreconnected Kᶜ) (hx : x ∈ interior K) (hy : y ∈ interior K)
    (hne : connectedComponentIn (interior K) x ≠ connectedComponentIn (interior K) y) :
    (closure (connectedComponentIn (interior K) x) ∩
      closure (connectedComponentIn (interior K) y)).Subsingleton := by
  apply (subsingleton_frontier_inter_of_ne_component hk hu hx hy hne).anti
  intro z hz
  have hn : z ∉ interior K := by
    intro h
    have h₁ := (closure_connectedComponentIn_inter_self _ x).le ⟨hz.1, h⟩
    have h₂ := (closure_connectedComponentIn_inter_self _ y).le ⟨hz.2, h⟩
    exact hne ((connectedComponentIn_eq h₁).trans (connectedComponentIn_eq h₂).symm)
  exact ⟨⟨hz.1, fun h ↦ hn (connectedComponentIn_subset _ _ (interior_subset h))⟩,
    hz.2, fun h ↦ hn (connectedComponentIn_subset _ _ (interior_subset h))⟩

end TopologyByExample
