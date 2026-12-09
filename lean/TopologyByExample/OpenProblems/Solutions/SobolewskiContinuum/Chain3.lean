/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Chain2
public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.General

/-!
# Sobolewski's chainable booklet `Z` is a chainable continuum

The booklet `Z` of M. Sobolewski (*A weakly chainable uniquely arcwise connected continuum
without the fixed point property*, Fund. Math. 228 (2015), 81–86; read in full),
realised concretely in `ℝ⁴` as `ZSpace`, is a chainable metric continuum. Compactness and
nontriviality are in `ZDefs`, the `ε`-maps in `Chain2`; connectedness follows from the
`ε`-maps by `connectedSpace_of_epsMaps`. The paper states chainability of `Z` without proof
(remarking that `Z` is an inverse limit of chainable finite booklets); the proof here, by
explicit `ε`-maps, is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-- The booklet is connected. -/
theorem connectedSpace_ZSpace : ConnectedSpace ZSpace :=
  connectedSpace_of_epsMaps exists_epsMap_ZSpace

/-- Sobolewski's booklet `Z` is a chainable continuum. -/
theorem isChainableContinuum_ZSpace : IsChainableContinuum ZSpace :=
  ⟨⟨⟨inferInstance, inferInstance, connectedSpace_ZSpace, inferInstance⟩, inferInstance⟩,
    exists_epsMap_ZSpace⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
