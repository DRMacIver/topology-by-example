/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneNodec
import all TopologyByExample.Theorems.AlphaTypeOneTests
import all TopologyByExample.Theorems.CountablyParacompactRelative

/-!
# Relatively compact neighbourhoods from the closed subspace test

When the closure of each set way below the space is compact, both
core-compactness and weak local compactness give open neighbourhoods
with compact closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]

/-- Both kinds of neighbourhoods have countably compact closure. -/
theorem relative_test (hc : ∀ {K : Set X}, IsClosed K → IsCountablyCompact K → IsCompact K) :
    (CoreCompactSpace X → LocallyRelativelyCompactSpace X) ∧
      (WeaklyLocallyCompactSpace X → LocallyRelativelyCompactSpace X) :=
  ⟨fun _ ↦ CountablyParacompactSpace.of_core hc,
    fun _ ↦ CountablyParacompactSpace.of_weak hc⟩

/-- In a σ-discrete space countably compact sets are compact. -/
theorem relative_sigma [SigmaDiscreteSpace X] :
    (CoreCompactSpace X → LocallyRelativelyCompactSpace X) ∧
      (WeaklyLocallyCompactSpace X → LocallyRelativelyCompactSpace X) :=
  relative_test fun _ ↦ compact_sigma

/-- The same upgrade in a Δ-space. -/
theorem relative_delta (hd : DeltaSetSpace X) :
    (CoreCompactSpace X → LocallyRelativelyCompactSpace X) ∧
      (WeaklyLocallyCompactSpace X → LocallyRelativelyCompactSpace X) :=
  relative_test fun _ ↦ compact_delta hd

/-- The same upgrade for spaces with Gδ diagonal. -/
theorem relative_diagonal (hd : IsGδ (diagonal X)) :
    (CoreCompactSpace X → LocallyRelativelyCompactSpace X) ∧
      (WeaklyLocallyCompactSpace X → LocallyRelativelyCompactSpace X) :=
  relative_test fun _ ↦ compact_diagonal hd

/-- The same upgrade in a nodec space. -/
theorem relative_nodec (hd : NodecSpace X) :
    (CoreCompactSpace X → LocallyRelativelyCompactSpace X) ∧
      (WeaklyLocallyCompactSpace X → LocallyRelativelyCompactSpace X) := by
  apply relative_test
  intro F _ hf
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  exact isCompact_iff_compactSpace.mpr (hd.of_isEmbedding IsEmbedding.subtypeVal).compact

end TopologyByExample.Alpha
