/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.AlphaProperties
import Mathlib.Tactic.TypeStar

/-!
# Dense sets and the Katětov extension

Every dense open set belongs to every free open trace, which transfers
both submaximality and the nodec condition. The embedding also reflects
the five α-properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X]

private theorem open_of_dense_trace {U : Set (KatetovExtension X)}
    (ho : IsOpen (base ⁻¹' U)) (hd : Dense (base ⁻¹' U)) : IsOpen U :=
  ⟨ho, fun p _ ↦ p.mem_iff.mpr ⟨ho, p.supported.choose_spec.1 _ ho hd⟩⟩

/-- A dense subset has a dense trace on the original open subspace. -/
theorem submaximal_iff : SubmaximalSpace (KatetovExtension X) ↔ SubmaximalSpace X := by
  refine ⟨SubmaximalSpace.of_isEmbedding embedding.isEmbedding, fun h U hu ↦ ?_⟩
  have hd := hu.preimage embedding.isOpenMap
  exact open_of_dense_trace (h _ hd) hd

/-- The complement of each nowhere dense trace is open and dense. -/
theorem nodec_iff : NodecSpace (KatetovExtension X) ↔ NodecSpace X := by
  refine ⟨NodecSpace.of_isEmbedding embedding.isEmbedding, fun h A ha ↦ ?_⟩
  have hn : IsNowhereDense (base ⁻¹' A) := by
    rw [IsNowhereDense,
      ← embedding.isOpenMap.preimage_closure_eq_closure_preimage embedding.continuous,
      ← embedding.isOpenMap.preimage_interior_eq_interior_preimage embedding.continuous,
      show interior (closure A) = ∅ from ha, preimage_empty]
  obtain ⟨ho, hd⟩ := isClosed_isNowhereDense_iff_compl.mp ⟨h _ hn, hn⟩
  exact isOpen_compl_iff.mp (open_of_dense_trace ho hd)

/-- Each α-property descends to the original subspace. -/
theorem of_alpha {k : Alpha.Kind} (h : Alpha.Space k (KatetovExtension X)) : Alpha.Space k X :=
  Alpha.of_embedding embedding.isEmbedding

end TopologyByExample.KatetovExtension
