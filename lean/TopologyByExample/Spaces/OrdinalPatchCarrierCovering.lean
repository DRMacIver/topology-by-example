/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchCarrierExtent
public import TopologyByExample.Spaces.OrdinalPatchSubsets
public import TopologyByExample.Theorems.Compactness

/-!
# Covering and separation tests for a closed carrier

An uncountable carrier prevents metacompactness and the Gδ property.
In one case it would be compact, and in the other it would have countable spread.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System.Carrier

open Set Topology

variable {P : System} {A : Set OmegaOne} (h : P.Carrier A)

include h

theorem gdelta_iff : GDeltaSpace P.Space ↔ A.Countable := by
  constructor
  · intro hg
    let S := P.point '' A
    have : GDeltaSpace S := GDeltaSpace.of_isInducing IsEmbedding.subtypeVal.isInducing
    have : CountablyCompactSpace S :=
      (Homeomorph.countablyCompactSpace_iff h.homeo).mp h.countably_compact
    have hs : S.Countable := (spread_iff S).mp (GDeltaSpace.countableSpread
      (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace))
    exact (hs.preimage P.point.injective).mono (subset_preimage_image _ _)
  intro hc
  have := h.metrizable hc
  exact GDeltaSpace.of_perfectlyNormal

theorem metacompact_iff : MetacompactSpace P.Space ↔ A.Countable := by
  constructor
  · intro hm
    let S := P.point '' A
    have : MetacompactSpace S := h.clopen.isClosed.isClosedEmbedding_subtypeVal.metacompactSpace
    have : CountablyCompactSpace S :=
      (Homeomorph.countablyCompactSpace_iff h.homeo).mp h.countably_compact
    have hs : S.Countable :=
      P.compact_countable (isCompact_iff_compactSpace.mpr compactSpace_of_pseudocompact_metacompact)
    exact (hs.preimage P.point.injective).mono (subset_preimage_image _ _)
  intro hc
  have := h.metrizable hc
  have := paracompactSpace_of_pseudoMetrizableSpace (X := P.Space)
  infer_instance

end TopologyByExample.OrdinalPatches.System.Carrier
