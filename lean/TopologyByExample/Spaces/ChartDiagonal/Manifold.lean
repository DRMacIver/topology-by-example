/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Density
public import TopologyByExample.Theorems.ChartDiagonal.Geometry
public import TopologyByExample.Theorems.PiCharts
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# A perfectly normal three-manifold with a Gδ diagonal under CH

The space is a real line bundle over the surface constructed from the
continuum hypothesis. No countable family of open sets separates its
points, and it is hereditarily separable, so there is no continuous
injection into a metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface Cardinal

variable (h : (𝔠 : Cardinal.{0}) = ℵ₁)

/-- The plan for the underlying surface. -/
def seed : Plan := (plan h).some

/-- The translations over that surface. -/
def family : @Atlas (seed h).space (seed h) :=
  (@atlas (seed h).space (seed h) rfl).some

/-- The three-manifold, with the continuum hypothesis as a construction
parameter. -/
def Space (_ : (𝔠 : Cardinal.{0}) = ℵ₁) := Total Point

instance topology : TopologicalSpace (Space h) :=
  letI := (seed h).space
  ((family h).bundle rfl).space

theorem nontrivial : Nontrivial (Space h) := by
  let p : Point := ⟨0, 0⟩
  exact ⟨⟨(⟨p, 0⟩ : Total Point), ⟨p, 1⟩,
    fun he ↦ (zero_ne_one : (0 : ℝ) ≠ 1) (congrArg Total.label he)⟩⟩

theorem nonempty : Nonempty (Space h) := ⟨(⟨⟨0, 0⟩, 0⟩ : Total Point)⟩

theorem hausdorff : T2Space (Space h) :=
  @Atlas.hausdorff (seed h).space (seed h) rfl (family h) (topology h) rfl

theorem paths : PathConnectedSpace (Space h) :=
  @Atlas.paths (seed h).space (seed h) rfl (family h) (topology h) rfl

theorem perfect : PerfectlyNormalSpace (Space h) :=
  @Atlas.perfect (seed h).space (seed h) rfl (family h) (topology h) rfl

theorem hereditary : HereditarilySeparableSpace (Space h) :=
  @Atlas.hereditary (seed h).space (seed h) rfl (family h) (topology h) rfl

theorem gdelta : IsGδ (Set.diagonal (Space h)) :=
  @Atlas.gdelta (seed h).space (seed h) rfl (family h) (topology h) rfl

theorem not_submetrizable : ¬ SubmetrizableSpace (Space h) :=
  @Atlas.not_submetrizable (seed h).space (seed h) rfl (family h) (topology h) rfl

/-- Two points have identical membership patterns in any given countable
family of open sets. -/
theorem no_separation (U : Set (Set (Space h))) (hc : U.Countable) (ho : ∀ V ∈ U, IsOpen V) :
    ∃ p q : Space h, p ≠ q ∧ ∀ V ∈ U, p ∈ V ↔ q ∈ V :=
  @Atlas.no_separation (seed h).space (seed h) rfl (family h) (topology h) rfl U hc ho

/-- Every point has an open neighbourhood homeomorphic to Euclidean
three-space. -/
theorem chart (x : Space h) :
    ∃ V : Set (Space h), IsOpen V ∧ x ∈ V ∧ Nonempty (V ≃ₜ (Fin 3 → ℝ)) := by
  let _ := (seed h).space
  let A := family h
  let b := A.bundle rfl
  let _ := b.space
  let p : Total Point := x
  obtain ⟨i, hi⟩ := b.cover p.base
  exact ⟨b.over i, b.open_over rfl i, hi, ⟨A.euclidean rfl rfl i⟩⟩

theorem locally_euclidean : LocalModels.Fixed false (Space h) := by
  refine ⟨3, fun x ↦ ?_⟩
  obtain ⟨V, hv, hx, ⟨φ⟩⟩ := chart h x
  exact ((LocalModels.self (⟨x, hx⟩ : V)).change φ).push hv.isOpenEmbedding_subtypeVal

/-- The simultaneous properties, with half-space charts and no
global countability assumption on a manifold. -/
theorem example_of_ch :
    IsGδ (Set.diagonal (Space h)) ∧ LocalModels.Variable true (Space h) ∧
      NormalSpace (Space h) ∧ ¬ SubmetrizableSpace (Space h) := by
  have := perfect h
  exact ⟨gdelta h, (locally_euclidean h).withBoundary.variable, inferInstance,
    not_submetrizable h⟩

end TopologyByExample.ChartDiagonal
