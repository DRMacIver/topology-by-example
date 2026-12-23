/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaloghLayers
public import TopologyByExample.Theorems.BaloghSymmetricDiagonal
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.CompleteBernsteinSpace
public import TopologyByExample.Theorems.KnasterDowkerBouquet

/-!
# Balogh's Dowker space and three connected spaces over it

The diagonal transformation is chosen from its existence theorem, so that countable sets of the
layered space are closed. The layered space
and its complete arc, complete Bernstein and Knaster–Kuratowski constructions all contain
a closed copy of the same space failing countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Balogh

/-- Balogh's continuum-sized layered Dowker space, over a transformation that avoids countable sets
and is symmetric. -/
abbrev Space := Layers exists_symmetric_diagonal.choose

/-- The complete arc space with Balogh's space as its vertex set. -/
abbrev Arcs := CompleteArcSpace Space

/-- The complete Bernstein space with Balogh's space as its vertex set. -/
abbrev Bernstein := CompleteBernsteinSpace Space

/-- The Knaster–Kuratowski bouquet indexed by Balogh's space. -/
abbrev Bouquet := KnasterDowkerBouquet Space

/-- Some countable open cover of Balogh's space has no point-finite open refinement. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space :=
  not_countablyMetacompactSpace_of_diagonal _ exists_symmetric_diagonal.choose_spec.1

/-- The closed vertex space obstructs countable metacompactness of the arc space. -/
theorem not_countablyMetacompactArcs : ¬CountablyMetacompactSpace Arcs :=
  CompleteArcSpace.not_countablyMetacompactSpace_of_not not_countablyMetacompactSpace

/-- The closed vertex space obstructs countable metacompactness of the Bernstein space. -/
theorem not_countablyMetacompactBernstein : ¬CountablyMetacompactSpace Bernstein :=
  CompleteBernsteinSpace.not_countablyMetacompactSpace_of_not not_countablyMetacompactSpace

/-- The closed subspace of feet obstructs countable metacompactness of the bouquet. -/
theorem not_countablyMetacompactBouquet : ¬CountablyMetacompactSpace Bouquet :=
  KnasterDowkerBouquet.not_countablyMetacompactSpace_of_not not_countablyMetacompactSpace

end TopologyByExample.Balogh
