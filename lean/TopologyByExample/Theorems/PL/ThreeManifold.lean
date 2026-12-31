/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.LocallyFinite.Links
public import TopologyByExample.Theorems.PL.LocallyFinite.Matching
public import TopologyByExample.Theorems.PL.InfiniteMatching.Chart
public import TopologyByExample.Theorems.PL.InfiniteMatching.Infinite
public import TopologyByExample.Theorems.PL.Subdivision.Homeomorph
public import TopologyByExample.Theorems.PL.Triangulation.Weak
public import TopologyByExample.Theorems.PL.CombinatorialMotion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point-free motions of triangulated three-manifolds

A topological three-manifold with a triangulation carries an isotopy
moving every point at every positive time. Each vertex has a finite
star with spherical link, so the faces admit a perfect matching and
each matched pair has a finite chart. Subdivision and all gluing use
the weak topology, with no compactness assumption on the manifold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

open scoped unitInterval

variable {X V : Type*} [TopologicalSpace X] {K : PreAbstractSimplicialComplex V}

/-- The combinatorial motion theorem for arbitrary complexes with
finite stars and spherical vertex links. -/
theorem motion_of_spherical_restrictions [DecidableEq V]
    (h : InfiniteMatching.SphericalRestrictions K) :
    ∃ H : Isotopy (WeakRealization K), ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  obtain ⟨m, hm, hc⟩ := exists_matching_of_finite_stars K h
  exact transport_motion (weakSubdivisionHomeomorph K)
    (motion_of_local_matching m hm hc fun _ hp ↦ finiteChart_of_finite_stars h hp)

/-- A weak simplicial realization locally modeled on three-space admits
a motion with no stationary points after the initial time. -/
theorem WeakRealization.motion_of_three
    (h : ∀ x : WeakRealization K, LocalModels.At x (Fin 3 → ℝ)) :
    ∃ H : Isotopy (WeakRealization K), ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  classical
  exact motion_of_spherical_restrictions (spherical_restrictions_of_three h)

namespace Triangulation

/-- On any triangulated topological three-manifold without boundary the
identity is isotopic to a fixed-point-free homeomorphism. The entire
isotopy is fixed-point-free after time zero. -/
theorem motion_of_three (T : Triangulation X V)
    (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    ∃ H : Isotopy X, ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x :=
  transport_motion T.homeomorph (WeakRealization.motion_of_three
    ((LocalModels.charts_iff T.homeomorph).mpr ⟨h⟩).out)

/-- A triangulated three-manifold without boundary fails the homeomorphism
fixed-point property, even if it is noncompact or disconnected. -/
theorem not_homeomorphismFixedPointProperty_of_three (T : Triangulation X V)
    (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    ¬HomeomorphismFixedPointProperty X := by
  obtain ⟨H, hf⟩ := T.motion_of_three h
  intro hp
  obtain ⟨x, hx⟩ := hp.out (H.map 1)
  exact hf 1 zero_lt_one x hx

assert_standard_axioms motion_of_three
assert_standard_axioms not_homeomorphismFixedPointProperty_of_three

end Triangulation

end TopologyByExample.PL
