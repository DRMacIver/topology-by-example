/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Static
public import TopologyByExample.Theorems.AlphaProductsTestSpace
public import TopologyByExample.Theorems.FrechetProductConverse
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Countable witnesses for the timing principles

All the separating models used here have one nonisolated point and a
strongly Fréchet–Urysohn countable power. Their standard disjoint rows
converge to that point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing

open Choice TopologyByExample.Alpha.Matrix PowerMatrices

/-- Shared topological properties of the countable models. -/
structure Model {X : Type} [TopologicalSpace X] (x : X) : Prop where
  /-- The ground set is countable. -/
  countable : Countable X
  /-- Distinct points have disjoint neighbourhoods. -/
  hausdorff : T2Space X
  /-- Exactly one point is nonisolated. -/
  almostDiscrete : AlmostDiscreteSpace X
  /-- The distinguished point is the only possible exception. -/
  isolated : ∀ y ≠ x, IsOpen ({y} : Set X)
  /-- Closure can be witnessed by sequences. -/
  frechet : FrechetUrysohnSpace X
  /-- Even in the countable power one can select along decreasing sequences. -/
  power : StronglyFrechetUrysohn (ℕ → X)

variable {X : Type} [TopologicalSpace X] {x : X} {I : Set (Set ℕ)}

/-- Only the distinguished point needs to be tested. -/
theorem Model.static_iff (hx : Model x) (hi : Law I) :
    (∀ y : X, Static y (· ∉ I)) ↔ Static x (· ∉ I) := by
  refine ⟨fun h ↦ h x, fun h y ↦ ?_⟩
  by_cases he : y = x
  · exact he.symm ▸ h
  refine (Choice.static_iff hi.proper).mpr fun _ hs _ ↦ ?_
  exact ((hs 0).2.1 (((hs 0).2.2 _ ((hx.isolated y he).mem_nhds rfl)).of_sdiff
    (finite_singleton y))).elim

/-- The distinguished point of a matrix model. -/
abbrev corner (m : Data) : PowerMatrices.Point m := (0, 0)

/-- Every realization by the matrix construction has the promised
topological properties. -/
theorem model (m : Data) : Model (corner m) := by
  have := PowerMatrices.t1 m
  have ho (y : PowerMatrices.Point m) (hy : y ≠ corner m) : IsOpen {y} :=
    fun h ↦ (hy h.symm).elim
  refine ⟨inferInstance, ?_, PowerMatrices.almostDiscrete m, ho, PowerMatrices.frechet m,
    StronglyFrechetUrysohn.countable_power (frechet_power m)⟩
  constructor
  intro x y h
  by_cases hx : x = corner m
  · exact ⟨{y}ᶜ, {y}, isClosed_singleton.isOpen_compl, ho _ (fun e ↦ h (hx.trans e.symm)),
      h, rfl, disjoint_compl_left⟩
  exact ⟨{x}, {x}ᶜ, ho _ hx, isClosed_singleton.isOpen_compl, rfl, h.symm, disjoint_compl_right⟩

/-- The standard fibres form a converging array. -/
theorem rows (m : Data) : Rows (corner m) row :=
  fun i ↦ ⟨to_countable _, row_infinite _, (converges_iff _ _).mpr (m.rows i)⟩

/-- Distinct standard fibres have no point in common. -/
theorem disjoint_rows : Pairwise (Disjoint on row) :=
  fun _ _ h ↦ disjoint_left.mpr fun z hi hj ↦ h ((show z.1 = _ from hi).symm.trans hj)

end TopologyByExample.Alpha.Timing
