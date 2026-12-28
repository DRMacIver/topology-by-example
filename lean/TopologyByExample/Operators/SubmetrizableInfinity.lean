/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.StrongFrechetCompactFibres
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SparseTwin012
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Strong Fréchet selection for locally compact submetrizable spaces at infinity

Apply the compact fibre criterion to a continuous injection into a metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

universe u

/-- Strong Fréchet selection on the one-point compactification of a locally compact
submetrizable space, without any separability assumption. -/
theorem StronglyFrechetUrysohn.onePoint_of_submetrizable {X : Type u} [TopologicalSpace X]
    [WeaklyLocallyCompactSpace X] [SubmetrizableSpace X] :
    StronglyFrechetUrysohn (OnePoint X) := by
  have hinj : ∃ (Y : Type u) (_ : MetricSpace Y) (_ : Nonempty Y) (f : X → Y),
      Continuous f ∧ Function.Injective f := by
    cases isEmpty_or_nonempty X with
    | inl h =>
      exact ⟨ULift Unit, inferInstance, inferInstance, fun _ ↦ default, continuous_const,
        fun x ↦ (h.false x).elim⟩
    | inr h =>
      obtain ⟨t, hle, hm⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
      exact ⟨X, @metrizableSpaceMetric X t hm, h, id, continuous_id_of_le hle,
        Function.injective_id⟩
  obtain ⟨Y, _, _, f, hf, hi⟩ := hinj
  have : FirstCountableTopology X := firstCountable_of_weaklyLocallyCompact_compression hf hi
  exact StrictlyFrechetUrysohn.of_firstCountable.strong.onePoint_of_metacompact_fibres hf
    fun y ↦ ((finite_singleton y).preimage hi.injOn).isCompact

end TopologyByExample
