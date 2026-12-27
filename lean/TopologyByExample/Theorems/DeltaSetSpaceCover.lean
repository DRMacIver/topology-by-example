/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpace
public import TopologyByExample.Theorems.EverySubsetGDelta
public import TopologyByExample.Theorems.DenseSections
public import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Countable covers in Δ-spaces

A Q-space satisfies the Δ property, which is closed under countable
closed unions and implies countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- The two indices of a closed decomposition can be paired into one. -/
theorem EverySubsetGDelta.deltaSet (h : EverySubsetGDelta X) : DeltaSetSpace X := by
  refine DeltaSetSpace.iff_closed_covers.mpr fun H hm he ↦ ?_
  choose F hf hcov using fun i ↦ h.closed_cover (H i)
  refine ⟨fun n ↦ F n.unpair.1 n.unpair.2, fun n ↦ ⟨hf _ _, ?_⟩, ?_⟩
  · exact (subset_iUnion _ _).trans ((hcov _).subset.trans (hm (Nat.unpair_left_le n)))
  rw [Set.iUnion_unpair]
  simpa only [hcov] using he

namespace DeltaSetSpace

/-- Decreasing sequences of closed sets are a special case. -/
theorem countablyMetacompact (h : DeltaSetSpace X) : CountablyMetacompactSpace X := by
  refine countablyMetacompactSpace_of_open_supersets fun H _ hm he ↦ ?_
  obtain ⟨V, hv, hi⟩ := h H hm he
  exact ⟨V, fun i ↦ (hv i).1, fun i ↦ (hv i).2, hi⟩

/-- Combine the closed refinements on each member of a countable closed cover. -/
theorem of_closed_iUnion (S : ℕ → Set X) (hs : ∀ i, IsClosed (S i))
    (hd : ∀ i, DeltaSetSpace (S i)) (he : (⋃ i, S i) = univ) :
    DeltaSetSpace X := by
  refine iff_closed_covers.mpr fun H hm hcov ↦ ?_
  choose F hf hF using fun i ↦ iff_closed_covers.mp (hd i)
    (fun n ↦ Subtype.val ⁻¹' H n) (fun _ _ h ↦ preimage_mono (hm h))
    (by rw [← preimage_iUnion, hcov, preimage_univ])
  let G (i j : ℕ) := Subtype.val '' F i j
  refine ⟨fun n ↦ G n.unpair.1 n.unpair.2, fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · exact (hs _).isClosedEmbedding_subtypeVal.isClosedMap _ (hf _ _).1
  · exact (image_subset_iff.mpr (hf _ _).2).trans (hm (Nat.unpair_right_le n))
  rw [Set.iUnion_unpair]
  simp only [G, ← image_iUnion, hF, image_univ, Subtype.range_coe, he]

end DeltaSetSpace

end TopologyByExample
