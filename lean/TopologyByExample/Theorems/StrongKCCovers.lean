/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DeltaClosedFamilyDiagonal
public import TopologyByExample.Theorems.SigmaDiscreteCompact
import TopologyByExample.Theorems.DeltaSetSpaceLocal

/-!
# Closedness of countably compact subspaces

In either class below, the countably compact subspaces are precisely the compact ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [KCSpace X]

/-- In a KC Δ-space, every countably compact subspace is closed. -/
theorem DeltaSetSpace.stronglyKC (h : DeltaSetSpace X) : StronglyKCSpace X := by
  refine ⟨fun K hk ↦ KCSpace.isClosed_of_isCompact K ?_⟩
  have := isCountablyCompact_iff_countablyCompactSpace.mp hk
  exact isCompact_iff_compactSpace.mpr (h.subtype K).compact_of_countablyCompact

/-- In a σ-discrete KC space, every countably compact subspace is closed. -/
theorem SigmaDiscreteSpace.stronglyKC [SigmaDiscreteSpace X] : StronglyKCSpace X := by
  refine ⟨fun K hk ↦ KCSpace.isClosed_of_isCompact K ?_⟩
  have := isCountablyCompact_iff_countablyCompactSpace.mp hk
  have : SigmaDiscreteSpace K :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  exact isCompact_iff_compactSpace.mpr SigmaDiscreteSpace.compact_of_countablyCompact

end TopologyByExample
