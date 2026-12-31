/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UniformSpace.UniformConvergenceTopology
public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.Theorems.PointwiseCountableType
import TopologyByExample.Theorems.Consolidated.GeneralLayer011

/-!
# A pseudometrizable image for countably many group neighbourhoods

For each identity neighbourhood take a uniformly continuous pseudometric
subordinate to the corresponding entourage. The distance functions are
points of a uniform power of the real line. A countable product of these
powers lets us control the chosen neighbourhoods simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function
open scoped Uniformity

namespace TopologyByExample.Alpha.Feathered

open OpenProblems.Solutions.DieudonneComplete

variable {X : Type*}

/-- A uniform power of the real line is pseudometrizable. -/
theorem coordinates (X : Type*) : PseudoMetrizableSpace (UniformFun X ℝ) := by
  obtain ⟨B, hb⟩ := (𝓤 ℝ).exists_antitone_basis
  have := (UniformFun.hasBasis_uniformity_of_basis X ℝ hb.toHasBasis).isCountablyGenerated
  infer_instance

variable [TopologicalSpace X] [Group X] [IsTopologicalGroup X]

/-- A single neighbourhood at the identity gives a continuous
coordinate with small fibres over suitable neighbourhoods. -/
private theorem single {U : Set X} (hu : U ∈ 𝓝 (1 : X)) :
    ∃ f : X → UniformFun X ℝ, Continuous f ∧
      ∀ x, ∃ V ∈ 𝓝 (f x), ∀ y, f y ∈ V → y * x⁻¹ ∈ U := by
  let u := IsTopologicalGroup.rightUniformSpace X
  have he : {p : X × X | p.2 * p.1⁻¹ ∈ U} ∈ @uniformity X u :=
    Filter.mem_comap.mpr ⟨U, hu, Subset.rfl⟩
  obtain ⟨d, h0, hs, ht, -, hd, hsmall⟩ := @exists_bounded_pseudometric_of_mem_uniformity X u _ he
  let f (x : X) := UniformFun.ofFun (d x)
  have hf : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    rw [ContinuousAt, tendsto_def]
    intro W hw
    obtain ⟨D, hd', hs'⟩ := (UniformFun.hasBasis_nhds X ℝ _).mem_iff.mp hw
    obtain ⟨ε, hε, hdε⟩ := Metric.mem_uniformity_dist.mp hd'
    have hn : {y | d x y < ε} ∈ 𝓝 x := by
      rw [@UniformSpace.nhds_eq_comap_uniformity X u x]
      exact mem_comap.mpr ⟨_, hd ε hε, Subset.rfl⟩
    refine mem_of_superset hn fun y hy ↦ hs' ?_
    intro z
    apply hdε
    change dist (d x z) (d y z) < ε
    rw [Real.dist_eq, abs_sub_lt_iff]
    change d x y < ε at hy
    constructor
    · linarith [ht x y z]
    linarith [ht y x z, hs x y]
  refine ⟨f, hf, fun x ↦ ?_⟩
  let e : UniformFun X ℝ → ℝ := Function.eval x ∘ UniformFun.toFun
  have he' : Continuous e := (UniformFun.uniformContinuous_eval ℝ x).continuous
  refine ⟨e ⁻¹' Iio 1, he'.continuousAt.preimage_mem_nhds
    (isOpen_Iio.mem_nhds (show d x x < 1 by rw [h0]; exact zero_lt_one)), ?_⟩
  intro y hy
  exact hsmall x y (by rw [hs]; exact hy)

/-- The map controls all prescribed identity neighbourhoods. -/
theorem coordinates_map (U : ℕ → Set X) (hu : ∀ n, U n ∈ 𝓝 (1 : X)) :
    ∃ f : X → ℕ → UniformFun X ℝ, Continuous f ∧
      ∀ x n, ∃ V ∈ 𝓝 (f x), ∀ y, f y ∈ V → y * x⁻¹ ∈ U n := by
  choose g hg hsmall using fun n ↦ single (hu n)
  let f (x : X) (n : ℕ) := g n x
  refine ⟨f, continuous_pi hg, fun x n ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := hsmall n x
  exact ⟨_, (continuous_apply n).continuousAt.preimage_mem_nhds hv, hs⟩

end TopologyByExample.Alpha.Feathered
