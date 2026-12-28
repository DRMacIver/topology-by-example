/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPowers
public import TopologyByExample.Theorems.GroupableClosedSubspaces
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Basic properties of ultrafilter powers

Coordinate cylinders form a countable clopen base. The closed diagonal
transfers failure of groupable ω-subcovers to every nonempty power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter SelectionPrinciples

variable (p : Ultrafilter ℕ) (J : Type)

/-- A countable power of a subspace of Cantor space has a countable base. -/
theorem second_countable [Countable J] : SecondCountableTopology (Power p J) :=
  inferInstance

/-- The power is metrizable for a countable index set. -/
theorem metrizable [Countable J] : MetrizableSpace (Power p J) :=
  inferInstance

/-- Restricted product cylinders form a clopen basis. -/
theorem zero_dimensional : ZeroDimensionalSpace (Power p J) := by
  let := zeroDimensional p
  infer_instance

variable {p} [Nonempty J]

/-- Two constant arrays witness nontriviality. -/
theorem nontrivial (hp : p.toFilter ≤ cofinite) : Nontrivial (Power p J) := by
  let := ReznichenkoUltrafilter.nontrivial hp
  infer_instance

/-- A groupable ω-subcover would restrict to one on the closed diagonal. -/
theorem not_groupable (hp : p.toFilter ≤ cofinite) : ¬ OmegaChooseGroupable (Power p J) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  let f (x : Space p) : Power p J := fun _ ↦ x
  have hi : LeftInverse (fun y : Power p J ↦ y j) f := fun _ ↦ rfl
  have hf : IsClosedEmbedding f :=
    hi.isClosedEmbedding (continuous_apply j) (continuous_pi fun _ ↦ continuous_id)
  exact fun h ↦ not_omegaChooseGroupable hp (h.of_isClosedEmbedding hf)

end TopologyByExample.Canjar
