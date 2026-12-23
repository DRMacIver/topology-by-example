/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# Compact sets and tightness of Balogh's Dowker space

Countable sets of Balogh's Dowker space are closed. Hence its compact sets are finite and its
tightness is uncountable. The symmetry of the diagonal transformation gives two disjoint open sets
with a common closure point. The connected spaces that contain a copy of the space also have
uncountable tightness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Balogh

/-- Every countable subset of Balogh's Dowker space is closed. -/
theorem countableSetsClosed : CountableSetsClosed Space :=
  ⟨fun _ ↦ isClosed_of_countable exists_symmetric_diagonal.choose_spec.2.1⟩

/-- Compact subsets of Balogh's Dowker space are finite. -/
theorem anticompactSpace : AnticompactSpace Space :=
  anticompactSpace_of_avoidsCountable exists_symmetric_diagonal.choose_spec.2.1

/-- Balogh's Dowker space does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space :=
  not_countablyTightSpace_of exists_symmetric_diagonal.choose_spec.1
    exists_symmetric_diagonal.choose_spec.2.1

/-- Balogh's Dowker space is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space :=
  not_extremallyDisconnected_of exists_symmetric_diagonal.choose_spec.1
    exists_symmetric_diagonal.choose_spec.2.2

/-- The arc space over Balogh's space does not have countable tightness. -/
theorem not_countablyTightArcs : ¬CountablyTightSpace Arcs :=
  fun _ ↦ not_countablyTightSpace (CompactHausdorff.countablyTight_of_isEmbedding
    CompleteArcSpace.isClosedEmbedding_vertex.isEmbedding)

/-- The Bernstein space over Balogh's space does not have countable tightness. -/
theorem not_countablyTightBernstein : ¬CountablyTightSpace Bernstein :=
  fun _ ↦ not_countablyTightSpace (CompactHausdorff.countablyTight_of_isEmbedding
    CompleteBernsteinSpace.isClosedEmbedding_vertex.isEmbedding)

/-- The bouquet indexed by Balogh's space does not have countable tightness. -/
theorem not_countablyTightBouquet : ¬CountablyTightSpace Bouquet :=
  fun _ ↦ not_countablyTightSpace (CompactHausdorff.countablyTight_of_isEmbedding
    KnasterDowkerBouquet.isClosedEmbedding_base.isEmbedding)

/-- The bridge tree over Balogh's space does not have countable tightness. -/
theorem not_countablyTightBridge : ¬CountablyTightSpace BridgeProfiles.BaloghOnly :=
  fun _ ↦ not_countablyTightSpace (CompactHausdorff.countablyTight_of_isEmbedding
    BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding)

end TopologyByExample.Balogh
