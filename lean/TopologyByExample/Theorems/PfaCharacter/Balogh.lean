/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Transfer
import TopologyByExample.Theorems.DeLaVega.GdeltaDensity
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA

/-!
# Sequentiality and dense countable character under PFA

Each nonempty open set contains a nonempty closed Gδ. A point of countable character
in that subspace is also of countable character in the whole space. Applying the
local result in every closed subspace and using C-closedness gives Balogh's theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CountablyTightSpace X]

open OpenProblems.Solutions.TbeOp0080

/-- Under PFA points of countable character are dense in a compact Hausdorff space
of countable tightness. -/
theorem dense_countable_character_of_pfa (hp : SetTheory.PFA) :
    Dense {x : X | CardinalFunctions.localCharacter x ≤ ℵ₀} := by
  refine dense_iff_inter_open.mpr ?_
  rintro O ho ⟨z, hz⟩
  obtain ⟨H, hc, hg, hzH, hdis⟩ := exists_isClosed_isGδ_mem_disjoint ho.isClosed_compl
    (show z ∉ Oᶜ from not_not.mpr hz)
  have : Nonempty H := ⟨⟨z, hzH⟩⟩
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc.isCompact
  have : CountablyTightSpace H := CountablyTightSpace.subtype _
  obtain ⟨x, hx⟩ := exists_countable_character_of_pfa (X := H) hp
  exact ⟨x.val, notMem_compl_iff.mp (disjoint_left.mp hdis x.property),
    (localCharacter_le_aleph0_iff_isCountablyGenerated _).mpr (countable_character_of_isGδ hg hx)⟩

/-- Balogh's theorem. PFA makes every countably tight compact Hausdorff space sequential. -/
theorem sequential_of_pfa (hp : SetTheory.PFA) : SequentialSpace X := by
  apply sequentialSpace_of_isCClosed_exists_localCharacter_le_aleph0 (isCClosed_of_pfa hp)
  intro F hf hn
  have : Nonempty F := hn.to_subtype
  have : CompactSpace F := isCompact_iff_compactSpace.mp hf.isCompact
  have : CountablyTightSpace F := CountablyTightSpace.subtype F
  exact (dense_countable_character_of_pfa hp).nonempty

/-- Under PFA a compact Hausdorff space of countable tightness is sequentially compact. -/
theorem seqCompact_of_pfa (hp : SetTheory.PFA) : SeqCompactSpace X := by
  have : SequentialSpace X := sequential_of_pfa hp
  exact seqCompactSpace_of_compactSpace_t2_sequentialSpace

end TopologyByExample.CompactHausdorff
