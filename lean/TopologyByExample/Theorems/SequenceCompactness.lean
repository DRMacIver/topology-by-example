/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaVisits
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.SigmaVisits
import TopologyByExample.Theorems.CompactSplitting
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.OpenProblemTheorems

/-!
# Sequential compactness from compact subspaces

Total countable compactness selects a subsequence in a compact set.
For scattered spaces and spaces of size below the continuum, a further
subsequence converges in that set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.TotallyCountablyCompactSpace

variable {X : Type*} [TopologicalSpace X]

/-- If all compact subspaces are sequentially compact, then total countable compactness
is equivalent to sequential compactness. -/
theorem iff_seqCompact_of_compact_subspaces
    (hc : ∀ K : Set X, IsCompact K → SeqCompactSpace K) :
    TotallyCountablyCompactSpace X ↔ SeqCompactSpace X :=
  ⟨fun h ↦ seqCompact_of_compacta h hc, fun _ ↦ of_seqCompact⟩

/-- A totally countably compact scattered space is sequentially compact. -/
theorem seqCompact_of_scattered (h : TotallyCountablyCompactSpace X) [ScatteredSpace X] :
    SeqCompactSpace X := by
  refine (iff_seqCompact_of_compact_subspaces ?_).mp h
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : ScatteredSpace K := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact OpenProblemTheorems.seqCompactSpace_of_compact_scattered

/-- A totally countably compact space smaller than the continuum is sequentially compact. -/
theorem seqCompact_of_lt_continuum (h : TotallyCountablyCompactSpace X) (hs : #X < 𝔠) :
    SeqCompactSpace X := by
  refine (iff_seqCompact_of_compact_subspaces ?_).mp h
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact CompactSplitting.sequential ((mk_le_of_injective Subtype.val_injective).trans_lt hs)

end TopologyByExample.TotallyCountablyCompactSpace
