/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WidelyConnectedRefinements
public import TopologyByExample.Spaces.CantorTreeBiconnected
public import TopologyByExample.Spaces.LiphamDoubledWitnesses
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PseudocompactMeta

/-!
# The metacompact refinement of the Cantor tree biconnected set

The Cantor tree biconnected set is widely connected, so its metacompact refinement is widely
connected too. The refinement keeps the countable dispersion set of the original space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MetricZFC

/-- The Cantor tree biconnected set is connected. -/
instance : ConnectedSpace Planar := ⟨inferInstance⟩

/-- Connected subsets of the Cantor tree biconnected set are dense or nowhere dense. -/
instance : ConnectedDichotomySpace Planar :=
  WidelyConnectedSpace.connectedDichotomySpace

/-- The Cantor tree biconnected set is not pseudocompact. -/
theorem not_pseudocompactSpace_planar : ¬PseudocompactSpace Planar := fun _ ↦ by
  have : CompactSpace Planar := compactSpace_of_pseudocompact_metacompact
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Planar
  exact hxy (PolishSpaces.sigmaCompact_t2_normal_biconnected_subsingleton.elim x y)

end TopologyByExample.MetricZFC
