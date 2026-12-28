/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.Theorems.PolishSpacesOrderDim
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# The two formulations of van Douwen's rigid analytic space question

Embed a second-countable zero-dimensional metrizable space into the real line.
The parametrization by Baire space composes with this embedding. Conversely,
a parametrization of a nonempty analytic subset can be restricted to its range.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AnalyticRigidReal

/-- The abstract separable metrizable formulation and the real-subspace
formulation are equivalent. -/
public theorem op4301_iff_op3429 :
    PearlTopologyProceedings1.PearlH07RigidZeroDimAnalyticSeparableMetric ↔
      EncyclopediaAndHandbook.RigidZeroDimAnalyticRealSubspace := by
  constructor
  · rintro ⟨X, tx, hn, hs, hm, hz, ⟨f, hf, hsur⟩, hr⟩
    let _ := metrizableSpaceMetric X
    obtain ⟨g, hg⟩ :=
      (PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine (X := X)).out
    let e : X ≃ₜ range g := hg.toHomeomorph
    refine ⟨range g, Or.inr ⟨g ∘ f, hg.continuous.comp hf, ?_⟩, e.injective.nontrivial,
      (Homeomorph.zeroDimensionalSpace_iff e).mp hz, ?_⟩
    · rw [range_comp, hsur.range_eq, image_univ]
    intro h y
    obtain ⟨x, rfl⟩ := e.surjective y
    simpa using congrArg e (hr ((e.trans h).trans e.symm) x)
  · rintro ⟨A, ha, hn, hz, hr⟩
    refine ⟨A, inferInstance, hn, inferInstance, inferInstance, hz, ?_, hr⟩
    rcases ha with h | ⟨g, hg, rfl⟩
    · obtain ⟨a⟩ := (inferInstance : Nonempty A)
      exact ((show A.Nonempty from ⟨a.val, a.property⟩).ne_empty h).elim
    exact ⟨rangeFactorization g, hg.subtype_mk _, rangeFactorization_surjective⟩

end TopologyByExample.OpenProblems.Resolved.AnalyticRigidReal
