/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionContinuous
public import TopologyByExample.Spaces.DeletionCategory
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.DeltaPytkeevClopen
import TopologyByExample.Theorems.Refinements

/-!
# Clopen separation of zero sets after countable deletions

Under the large-open-set hypothesis, refined zero sets are already
zero sets in the old topology. A clopen separator found there remains
clopen in the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- Zero sets in the refinement are old zero sets when each original
nonempty open set is uncountable. -/
theorem strong_zero [StronglyZeroDimensionalSpace X]
    (ho : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable) :
    StronglyZeroDimensionalSpace (CountableDeletion X) := by
  constructor
  intro A B ha hb hd
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  obtain ⟨U, hu, ha, hb⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨f ∘ mk, (continuous_iff ho).mp hf, rfl⟩ ⟨g ∘ mk, (continuous_iff ho).mp hg, rfl⟩
    (hd.preimage mk)
  exact ⟨out ⁻¹' U, hu.preimage continuousOut, fun x hx ↦ ha (show f (mk (out x)) = 0 from hx),
    fun x hx ↦ hb (show g (mk (out x)) = 0 from hx)⟩

/-- The Cantor and Baire cases use the clopen basis of their original
Polish spaces. -/
theorem strong_zero_lindelof [LindelofSpace X] [ZeroDimensionalSpace X] [BaireSpace X]
    [T1Space X] (hn : ¬ HasIsolatedPoint X) :
    StronglyZeroDimensionalSpace (CountableDeletion X) := by
  have : UltraparacompactSpace X := ultra_of_zero_lindelof
  have : StronglyZeroDimensionalSpace X := by
    constructor
    intro A B ha hb hd
    obtain ⟨U, hu, hA, hB⟩ := UltraparacompactSpace.clopen_interpolation A Bᶜ
      ha.isClosed hb.isClosed.isOpen_compl (disjoint_left.mp hd)
    exact ⟨U, hu, hA, fun _ hx h ↦ hB h hx⟩
  exact strong_zero (uncountable_open hn)

end TopologyByExample.CountableDeletion
