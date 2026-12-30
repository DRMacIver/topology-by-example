/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.OrderedCover
public import TopologyByExample.Theorems.ChartLoops.Aspherical
public import TopologyByExample.Theorems.ChartLoops.Algebra
import TopologyByExample.Theorems.HalfLineCharts

/-!
# Homotopy and homology of the spaces with bridges

The real charts form a well-ordered cover. Apart from the first chart,
each overlap with the earlier union has two components, and both meet
the first chart. This computes the fundamental group and homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open Bands Cardinal

variable {X : Type}

/-- The complete calculation, including higher homology over any
commutative coefficient ring. -/
def Calculation (T : Layout X) [Countable T.leaf] (κ : Cardinal.{0}) : Prop :=
  #(Index T) = κ ∧
    (∀ y : Space T, Nonempty (FundamentalGroup (Space T) y ≃* FreeGroup (Index T))) ∧
    AsphericalSpace (Space T) ∧
    Nonempty (SingularHomology ℤ (Space T) 1 ≃ₗ[ℤ] (Index T →₀ ℤ)) ∧
    ∀ (R : Type) [CommRing R] (n : ℕ), Subsingleton (SingularHomology R (Space T) (n + 2))

theorem calculate [TopologicalSpace X] [T1Space X] [Infinite X] (T : Layout X)
    [Countable T.leaf] (h : Realizes T) : Calculation T #X := by
  have := leaves_infinite T h
  have := (line_charts T).locally_path_connected
  let C := ordered T
  exact ⟨size T, C.free, C.aspherical, C.first, fun R _ ↦ C.higher R⟩

end TopologyByExample.HalfLineBridges
