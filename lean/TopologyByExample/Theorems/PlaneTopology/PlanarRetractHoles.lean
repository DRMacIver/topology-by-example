/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractDirection
public import TauCetiPlane.Analysis.Normed.Module.FilledHull
import TauCetiPlane.Topology.ConnectedComponents
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Holes obstruct contractibility in the plane

The direction from an omitted point in a bounded region detects an
essential circle-valued map on any space containing the region's boundary.
Thus boundaries of bounded sets with interior are never contractible.
Conversely, compact contractible planar sets have connected complement,
as do compact simply connected, locally path connected planar sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Set TauCeti

namespace TopologyByExample

variable {D K : Set ℂ} {p : ℂ}

/-- A set surrounding an omitted point carries a circle-valued map that
cannot be lifted to a real-valued map. -/
theorem exists_map_not_liftable_of_frontier_subset
    (hb : IsBounded D) (hp : p ∈ interior D) (hs : frontier D ⊆ K) (hn : p ∉ K) :
    ∃ f : C(K, Circle), ¬ ∃ u : C(K, ℝ), ∀ z, Circle.exp (u z) = f z := by
  have hsub : K ⊆ {p}ᶜ := fun _ hx ↦ ne_of_mem_of_not_mem hx hn
  have h := (continuousOn_direction p).mono hsub
  exact ⟨⟨_, h.domRestrict⟩, not_exists_argument_of_frontier_subset hb hp hs⟩

/-- The surrounding set carries a map to the circle which is not
nullhomotopic. -/
theorem exists_map_not_nullhomotopic_of_frontier_subset
    (hb : IsBounded D) (hp : p ∈ interior D) (hs : frontier D ⊆ K) (hn : p ∉ K) :
    ∃ f : C(K, Circle), ¬ f.Nullhomotopic := by
  obtain ⟨f, hf⟩ := exists_map_not_liftable_of_frontier_subset hb hp hs hn
  exact ⟨f, fun h ↦ hf (exists_lift_of_nullhomotopic Circle.isCoveringMap_exp
    Circle.exp_surjective h)⟩

/-- No set surrounding an omitted point can be contractible. -/
theorem not_contractibleSpace_of_frontier_subset
    (hb : IsBounded D) (hp : p ∈ interior D) (hs : frontier D ⊆ K) (hn : p ∉ K) :
    ¬ ContractibleSpace K := by
  obtain ⟨f, hf⟩ := exists_map_not_nullhomotopic_of_frontier_subset hb hp hs hn
  exact fun _ ↦ hf ((id_nullhomotopic K).comp_right f)

/-- A bounded planar set with nonempty interior has noncontractible
frontier. Neither closedness nor local connectedness is needed. -/
theorem not_contractibleSpace_frontier_of_nonempty_interior
    (hb : IsBounded K) (hi : (interior K).Nonempty) : ¬ ContractibleSpace (frontier K) := by
  obtain ⟨p, hp⟩ := hi
  exact not_contractibleSpace_of_frontier_subset hb hp Subset.rfl (fun h ↦ h.2 hp)

/-- Circle-valued maps on a simply connected locally path connected
space admit continuous arguments. -/
theorem exists_circle_lift_of_simplyConnectedSpace {X : Type*} [TopologicalSpace X]
    [SimplyConnectedSpace X] [LocallyPathConnectedSpace X] (f : C(X, Circle)) :
    ∃ u : C(X, ℝ), ∀ z, Circle.exp (u z) = f z := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨u, hu⟩ := Circle.exp_surjective (f x)
  obtain ⟨g, ⟨-, hg⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts f x u hu
  exact ⟨g, congrFun hg⟩

/-- A locally path connected frontier of a bounded planar set with
interior cannot be simply connected. -/
theorem not_simplyConnectedSpace_frontier_of_nonempty_interior
    [LocallyPathConnectedSpace (frontier K)] (hb : IsBounded K)
    (hi : (interior K).Nonempty) : ¬ SimplyConnectedSpace (frontier K) := by
  obtain ⟨p, hp⟩ := hi
  obtain ⟨f, hf⟩ := exists_map_not_liftable_of_frontier_subset hb hp
    (K := frontier K) Subset.rfl (fun h ↦ h.2 hp)
  exact fun _ ↦ hf (exists_circle_lift_of_simplyConnectedSpace f)

/-- If all circle-valued maps of a closed planar set lift, that set
already contains its entire filled hull. -/
theorem filledHull_eq_of_forall_exists_circle_lift (hk : IsClosed K)
    (hl : ∀ f : C(K, Circle), ∃ u : C(K, ℝ), ∀ z, Circle.exp (u z) = f z) :
    filledHull K = K := by
  refine Subset.antisymm ?_ subset_filledHull
  intro p hp
  by_contra hn
  have hi : p ∈ interior (connectedComponentIn Kᶜ p) := by
    rw [hk.isOpen_compl.connectedComponentIn.interior_eq]
    exact mem_connectedComponentIn hn
  have hs : frontier (connectedComponentIn Kᶜ p) ⊆ K := by
    simpa only [compl_compl] using frontier_connectedComponentIn_subset_compl hk.isOpen_compl p
  obtain ⟨f, hf⟩ := exists_map_not_liftable_of_frontier_subset
    (mem_filledHull_iff.mp hp) hi hs hn
  exact hf (hl f)

/-- Every contractible compact planar set has connected complement. -/
theorem isConnected_compl_of_contractibleSpace (hk : IsCompact K) [ContractibleSpace K] :
    IsConnected Kᶜ := by
  have h := filledHull_eq_of_forall_exists_circle_lift hk.isClosed fun f ↦
    exists_lift_of_nullhomotopic Circle.isCoveringMap_exp Circle.exp_surjective
      ((id_nullhomotopic K).comp_right f)
  rw [← h]
  exact isConnected_compl_filledHull
    (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) hk.isBounded

/-- A compact, locally path connected, simply connected planar set has
connected complement. -/
theorem isConnected_compl_of_simplyConnectedSpace (hk : IsCompact K)
    [SimplyConnectedSpace K] [LocallyPathConnectedSpace K] : IsConnected Kᶜ := by
  have h := filledHull_eq_of_forall_exists_circle_lift hk.isClosed
    exists_circle_lift_of_simplyConnectedSpace
  rw [← h]
  exact isConnected_compl_filledHull
    (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) hk.isBounded

end TopologyByExample
