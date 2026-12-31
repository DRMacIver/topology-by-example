/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneExactCompact
public import TopologyByExample.Theorems.AlphaOneExactSequence
public import TopologyByExample.Theorems.AlphaTypeOneTests
public import TopologyByExample.Theorems.StronglyKCTests
import all TopologyByExample.Theorems.AlphaTypeOneTests
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal

/-!
# Applying the strong KC criterion at infinity

Under strong KC the compact subspaces are all closed. This allows us
to test compactness on closed countably compact subsets and sequential
compactness on closed compact subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open Alpha

variable {X : Type*} [TopologicalSpace X]

variable [StronglyKCSpace X] [CompactlyCoherentSpace X]

/-- The subspace test for sequentiality applies if the compactification
is sequentially compact. -/
theorem sequential_of_seqCompact [h : SeqCompactSpace (OnePoint X)] : SequentialSpace X :=
  StronglyKCSpace.sequential_of_compact_tests fun K hk ↦ isSeqCompact_iff_seqCompactSpace.mp
    (seqCompact_iff.mp h K (StronglyKCSpace.out _ hk.isCountablyCompact) hk)

/-- Closed subspaces of a submetacompact space are submetacompact. -/
theorem strong_submeta [SubmetacompactSpace X] : StronglyKCSpace (OnePoint X) :=
  (strong_closed_iff fun _ ↦ compact_of_submeta).mpr ⟨inferInstance, inferInstance⟩

/-- Closed subspaces of a meta-Lindelöf space are meta-Lindelöf. -/
theorem strong_meta [MetaLindelofSpace X] : StronglyKCSpace (OnePoint X) :=
  (strong_closed_iff fun _ ↦ compact_of_meta).mpr ⟨inferInstance, inferInstance⟩

/-- Closed countably compact subspaces of a D-space are compact. -/
theorem strong_d (hd : VanDouwenDSpace X) : StronglyKCSpace (OnePoint X) :=
  (strong_closed_iff fun _ ↦ hd.compact_of_countablyCompact).mpr ⟨inferInstance, inferInstance⟩

/-- A complete uniformity restricts to one on each closed subspace. -/
theorem strong_dieudonne [DieudonneCompleteSpace X] : StronglyKCSpace (OnePoint X) := by
  refine (strong_closed_iff ?_).mpr ⟨inferInstance, inferInstance⟩
  intro F hf hc
  have := DieudonneCompleteSpace.of_closedEmbedding hf.isClosedEmbedding_subtypeVal
  have := isCountablyCompact_iff_countablyCompactSpace.mp hc
  exact isCompact_iff_compactSpace.mpr SatV2.compactSpace_of_countablyCompact_dieudonneComplete

end TopologyByExample.OnePointTests
