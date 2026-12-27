/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphStrongCovers
public import TopologyByExample.Spaces.MooreGraphSampleMetric
public import TopologyByExample.Spaces.MooreGraphCountableTests

/-!
# Metrizability from collectionwise Hausdorff reflection

Small samples solve all small subproblems. Reflecting the separation
of vertices in the bipartite graph gives thresholds for the entire
conflict matrix, hence a strong development.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Topology TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- Every small restriction of the demand graph has simultaneous thresholds. -/
theorem Bases.small_solution (B : Bases X) (hk : ℵ₀ ≤ κ) (h : MetricUpTo κ X)
    (S T : Set (X × ℕ)) (hs : #S ≤ κ) (ht : #T ≤ κ) : B.matrix.Solvable S T := by
  obtain ⟨P, hp⟩ := B.sample_exists hk hs ht
  have := h P.Y hp
  exact P.solvable

/-- Reflecting collectionwise Hausdorffness is enough to reflect metrizability
among first countable T₁ spaces. -/
theorem Reflection.metrizable (h : Reflection κ) (hk : ℵ₀ ≤ κ)
    [T1Space X] [FirstCountableTopology X] (hx : MetricUpTo κ X) : MetrizableSpace X := by
  have := hx.regular hk
  obtain ⟨B⟩ := Bases.exists_bases X
  obtain ⟨f, g, hf⟩ := B.matrix.solve h (B.small_solution hk hx)
  exact B.metrizable_of_solution ⟨f, g, fun d _ r _ ↦ hf d r⟩

end TopologyByExample.MooreGraphs
