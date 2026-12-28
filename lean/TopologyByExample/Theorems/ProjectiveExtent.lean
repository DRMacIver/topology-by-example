/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveDiscrete
public import TopologyByExample.Theorems.ProjectiveThresholds

/-!
# Extent bounds from projective covering properties

For a perfectly normal space or a normal collectionwise Hausdorff space,
the discrete cardinal tests apply to every closed discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

open Projectively

variable {X : Type*} [TopologicalSpace X]

/-- A perfectly normal projectively Menger space has no closed discrete
subspace of size continuum. -/
theorem ProjectivelyMenger.no_closed_discrete_continuum_perfect [PerfectlyNormalSpace X]
    (h : ProjectivelyMenger X) :
    ¬∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hc, hd, hs⟩
  have := isDiscrete_iff_discreteTopology.mp hd
  exact (ProjectivelyMenger.small_discrete (menger_closed.closed h hc)).not_ge hs

/-- A normal collectionwise Hausdorff projectively Menger space has no
closed discrete subspace of size continuum. -/
theorem ProjectivelyMenger.no_closed_discrete_continuum_collectionwise [NormalSpace X]
    [CollectionwiseHausdorffSpace X] (h : ProjectivelyMenger X) :
    ¬∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hc, hd, hs⟩
  have := isDiscrete_iff_discreteTopology.mp hd
  exact (ProjectivelyMenger.small_discrete (menger_closed.closed_discrete h hc hd)).not_ge hs

/-- A perfectly normal projectively σ-compact space has countable extent. -/
theorem ProjectivelySigmaCompact.extent_perfect [PerfectlyNormalSpace X]
    (h : ProjectivelySigmaCompact X) :
    ∀ S : Set X, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) :=
  sigmaCompact_closed.extent_perfect h (fun hD ↦ countable_of_discrete hD)

/-- A normal collectionwise Hausdorff projectively σ-compact space has countable extent. -/
theorem ProjectivelySigmaCompact.extent_collectionwise [NormalSpace X]
    [CollectionwiseHausdorffSpace X] (h : ProjectivelySigmaCompact X) :
    ∀ S : Set X, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) :=
  sigmaCompact_closed.extent_collectionwise h (fun hD ↦ countable_of_discrete hD)

end TopologyByExample
