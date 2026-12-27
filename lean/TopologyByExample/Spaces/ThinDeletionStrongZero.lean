/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionLift
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.DeltaPytkeevClopen
import TopologyByExample.Theorems.Refinements

/-!
# Separation of zero sets by clopen sets

Over a zero-dimensional Lindelöf space, disjoint zero sets
already have a clopen separator in the original topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem strong_zero [StronglyZeroDimensionalSpace X] :
    StronglyZeroDimensionalSpace (Space X κ) := by
  constructor
  intro A B ha hb hd
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  let i : X → Space X κ := toBase.symm
  obtain ⟨U, hu, hA, hB⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨f ∘ i, codense.continuous_of_regularSpace hf, rfl⟩
    ⟨g ∘ i, codense.continuous_of_regularSpace hg, rfl⟩ (hd.preimage i)
  exact ⟨toBase ⁻¹' U, hu.preimage continuous_toBase,
    fun x hx ↦ hA (show f (i (toBase x)) = 0 from hx),
    fun x hx ↦ hB (show g (i (toBase x)) = 0 from hx)⟩

theorem strong_lindelof [LindelofSpace X] [ZeroDimensionalSpace X] :
    StronglyZeroDimensionalSpace (Space X κ) := by
  have : UltraparacompactSpace X := ultra_of_zero_lindelof
  have : StronglyZeroDimensionalSpace X := by
    constructor
    intro A B ha hb hd
    obtain ⟨U, hu, hA, hB⟩ := UltraparacompactSpace.clopen_interpolation A Bᶜ
      ha.isClosed hb.isClosed.isOpen_compl (disjoint_left.mp hd)
    exact ⟨U, hu, hA, fun _ hx h ↦ hB h hx⟩
  exact strong_zero

end TopologyByExample.ThinDeletion
