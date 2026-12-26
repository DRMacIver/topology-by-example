/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorFanImages
public import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.Spaces.SpokedCircleLiftArc

/-!
# A continuous image of the Cantor fan with no null-homotopic self-surjection

The spoked circle gives the counterexample both in terms of uniform paths and
as an image of the Cantor fan.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.SpokedCircle

/-- A nontrivial path-connected compact metric space can be uniformly
pathwise connected and a continuous image of the Cantor fan without
having a null-homotopic surjection onto itself. -/
theorem counterexample :
    ∃ (X : Type) (_ : MetricSpace X), Nontrivial X ∧ CompactSpace X ∧ PathConnectedSpace X ∧
      UniformPaths.UniformlyPathwiseConnected X ∧
      (∃ f : OnePoint ((ℕ → Bool) × ↥(Ico (0 : ℝ) 1)) → X, Continuous f ∧ Surjective f) ∧
      ∀ g : C(X, X), Surjective g → ¬ g.Nullhomotopic := by
  let _ := compact_space
  let _ := pathConnected_space
  let _ := metrizable_space
  let _ := metrizableSpaceMetric Space
  exact ⟨Space, inferInstance, nontrivial_space, compact_space, pathConnected_space,
    (UniformPaths.uniformlyPathwiseConnected_iff_cantorFanImage Space).mpr cantorFanImage,
    cantorFanImage, not_nullhomotopic_of_surjective⟩

end TopologyByExample.SpokedCircle
