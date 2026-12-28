/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CompactSum
public import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Dimension of a compactified countable sum

Apply the closed sum theorem to the summands and the singleton
at infinity. Conversely, use the closed embeddings of all the
summands.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set Topology TopologicalSpace
open scoped _root_.OnePoint

namespace CompactSum

variable {X Y : ℕ → Type*} [∀ i, TopologicalSpace (X i)] [∀ i, TopologicalSpace (Y i)]

open PolishSpaces

variable [∀ i, CompactSpace (X i)] [∀ i, T2Space (X i)]

theorem dimension_iff {d : ℕ} : CoveringDimLe (Space X) d ↔ ∀ i, CoveringDimLe (X i) d := by
  constructor
  · exact fun h i ↦ coveringDimLe_of_isClosedEmbedding (closed_embedding i) h
  intro h
  let F : ℕ → Set (Space X)
    | 0 => {∞}
    | i + 1 => range (incl i)
  refine coveringDimLe_of_iUnion_isClosed F ?_ ?_ ?_
  · rintro (_ | i)
    · exact isClosed_singleton
    · exact (closed_embedding i).isClosed_range
  · refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
    cases z using OnePoint.rec with
    | infty => exact ⟨0, rfl⟩
    | coe x => exact ⟨x.1 + 1, x.2, rfl⟩
  · rintro (_ | i)
    · exact coveringDimLe_of_subsingleton (X := ({∞} : Set (Space X))) d
    · exact coveringDimLe_range (embedding i).isEmbedding (h i)

end CompactSum

end TopologyByExample.CellLike
