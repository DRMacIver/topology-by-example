/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateParameterObstruction
public import TopologyByExample.Theorems.CompatibleProper
import TopologyByExample.Theorems.ProperSecondCountable
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Strong infinite dimension of proper images of the product of rays

The coordinate covers of the product of rays rule out compatible
continuous choices. Hence this product admits no proper map into any
weakly infinite-dimensional space. The obstruction holds throughout
the countable power of the line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped NNReal

namespace TopologyByExample.Gate

variable {Y : Type*} [TopologicalSpace Y]

/-- The product of rays fails the compatible index condition. -/
theorem not_hasCompatibleIndices : ¬ HasCompatibleIndices Parameters := by
  intro h
  let E (i j : ℕ) := {x : Parameters | x i < j}
  have ho (i j : ℕ) : IsOpen (E i j) := isOpen_lt (continuous_apply _) continuous_const
  have hc (i : ℕ) (x : Parameters) : ∃ j, x ∈ E i j := exists_nat_gt (x i)
  have hm (i : ℕ) : Monotone (E i) :=
    fun _ _ h _ hx ↦ lt_of_lt_of_le hx (Nat.cast_le.mpr h)
  obtain ⟨u, hu, hf, hpair⟩ := h E ho hc hm
  exact no_compatible_functions u hu hf hpair

/-- No proper map from the product of rays to a space admitting
compatible continuous choices exists. -/
theorem not_proper_to_compatible_indices (hc : HasCompatibleIndices Y) (p : Parameters → Y) :
    ¬ IsProperMap p := fun hp ↦ not_hasCompatibleIndices (hc.of_proper hp)

/-- No proper map from the product of rays to a weakly infinite-dimensional
space exists. -/
theorem not_proper_to_weaklyInfiniteDimensional [WeaklyInfiniteDimensionalSpace Y]
    (p : Parameters → Y) : ¬ IsProperMap p := by
  let _ := TopologicalSpace.metrizableSpaceMetric Parameters
  exact fun hp ↦ not_hasCompatibleIndices (.of_proper_weaklyInfiniteDimensional hp)

/-- Every proper image of the product of rays is strongly infinite-dimensional. -/
theorem range_not_weaklyInfiniteDimensional {p : Parameters → Y} (hp : IsProperMap p) :
    ¬ WeaklyInfiniteDimensionalSpace (range p) :=
  fun _ ↦ not_proper_to_weaklyInfiniteDimensional _ (proper_rangeFactorization hp)

/-- No neighbourhood in the countable power of the real line admits a
proper map to a weakly infinite-dimensional space. -/
theorem not_proper_real_power_nhds_to_weaklyInfiniteDimensional [WeaklyInfiniteDimensionalSpace Y]
    {a : ℕ → ℝ} {U : Set (ℕ → ℝ)} (hu : U ∈ 𝓝 a) (p : U → Y) : ¬ IsProperMap p := by
  obtain ⟨f, hf⟩ := proper_into_real_power_nhds hu
  exact fun hp ↦ not_proper_to_weaklyInfiniteDimensional _ (hp.comp hf)

end TopologyByExample.Gate
