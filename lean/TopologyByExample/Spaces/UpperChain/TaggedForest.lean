/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceTags
public import TopologyByExample.Spaces.UpperChain.Forest
public import TopologyByExample.Spaces.UpperChain.Tagged

/-!
# A coherent extension of the ordinal forests with incidence tags

The tags make the lower space rigid without compromising coherence.
The Scott chain removes isolated points while preserving both coherence
and continuity of the group operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedForest

local notation "K" => ForestChain.Lower

/-- Well-order the vertices and original points together. -/
abbrev order : LinearOrder K := (exists_ord_eq_type_lt K).choose

attribute [local instance] order

private theorem wf : WellFoundedLT K := (exists_ord_eq_type_lt K).choose_spec.choose

/-- The coherent extension with its incidence tags. -/
abbrev Lower := IncidenceTags.Point K order

/-- The tagged extension below the Scott chain. -/
abbrev Space := UpperChain.Point Lower

/-- The original ultrafilters retain their topology. -/
theorem contains : ContainsBetaNat Space :=
  ⟨_, UpperChain.lowerEmbedding.isEmbedding.comp
    (IncidenceTags.oldEmbedding.isEmbedding.comp OrdinalTree.embedding)⟩

/-- The comparisons and chain preserve the cardinal bound. -/
theorem size : #Space ≤ 2 ^ continuum :=
  UpperChain.cardinal (IncidenceTags.size ForestChain.cardinal)

/-- Each added layer is discrete or countable. -/
theorem dimension : CountableDimensionalSpace Space :=
  UpperChain.countableDimensional_of_lower (IncidenceTags.dimension OrdinalTree.dimension)

/-- Well-ordered nets detect closure. -/
theorem pseudo : RadialMore.Pseudo Space :=
  UpperChain.pseudoradial (IncidenceTags.pseudo OrdinalTree.pseudo)

/-- Compact Hausdorff tests detect openness. -/
theorem generated : CompactlyGeneratedSpace Space :=
  UpperChain.generated_of_lower (IncidenceTags.generated OrdinalTree.generated)

/-- The subspaces and their points remain distinguishable. -/
theorem t0 : T0Space Space := by
  have : T0Space K := OrdinalTree.t0
  have : T0Space Lower := IncidenceTags.t0
  exact UpperChain.t0

/-- Nonempty irreducible closed sets retain generic points. -/
theorem sober : QuasiSober Space := by
  have : QuasiSober Lower := IncidenceTags.sober OrdinalTree.sober
  exact UpperChain.quasiSober

/-- The tagged extension preserves compact intersections of compact saturated sets. -/
theorem coherent : CoherentSpace Space :=
  UpperChain.coherent_of_lower (IncidenceTags.coherent OrdinalTree.coherent)

/-- The invariant rigid lower part gives continuity of composition and inversion. -/
theorem compactOpen : CompactOpenHomeoGroup Space := by
  have : Nontrivial (Ultrafilter ℕ) := Ultrafilter.pure_injective.nontrivial
  have : Nontrivial K := (OrdinalTree.embedding (X := Ultrafilter ℕ)).injective.nontrivial
  have : T0Space K := OrdinalTree.t0
  have := wf
  have : RigidSpace Lower := IncidenceTags.rigid
  exact UpperChain.compactOpen_of_rigid IncidenceTags.incomparable

end TopologyByExample.TaggedForest
