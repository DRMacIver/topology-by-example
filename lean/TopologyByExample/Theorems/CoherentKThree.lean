/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.LeafBundle027

/-!
# Compact Hausdorff tests in a coherent space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CompactTests

/-- Coherence makes compact sets pass every compact Hausdorff closedness test. -/
theorem kc_of_coherent {X : Type*} [TopologicalSpace X] [CoherentSpace X] [KThree X] :
    KCSpace X := by
  have : T1Space X := three_t1
  have sat (S : Set X) : IsSaturated S := by
    refine isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦ ?_
    have he : x = y := by simpa [SpecLE] using hxy
    exact he ▸ hx
  refine ⟨fun A ha ↦ KThree.out A fun K hk ht ↦ ?_⟩
  apply IsCompact.isClosed
  rw [Subtype.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_coe]
  exact CoherentSpace.isCompact_inter A K ha (sat A) hk (sat K)

end TopologyByExample.CompactTests
