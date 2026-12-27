/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofDeleted
public import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Lindelöf deleted squares of Noetherian spaces and open extensions

In the open extension every point off the diagonal specialises to a point on
one of two closed copies of the old space in the deleted square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every subspace of the square of a Noetherian space is compact. -/
theorem LindelofDeletedSquare.of_noetherian [NoetherianSpace X] : LindelofDeletedSquare X :=
  (NoetherianSpace.isCompact (diagonal X)ᶜ).isLindelof

/-- Deleting the diagonal leaves a closed copy of the complement of each closed point. -/
theorem LindelofDeletedSquare.puncture (h : LindelofDeletedSquare X) {x : X}
    (hx : IsClosed ({x} : Set X)) : IsLindelof ({x} : Set X)ᶜ := by
  have hr : range (fun y : X ↦ (y, x)) = Prod.snd ⁻¹' {x} := by
    ext z
    exact ⟨by rintro ⟨y, rfl⟩; exact rfl, fun e ↦ ⟨z.1, Prod.ext rfl (Eq.symm e)⟩⟩
  exact (isEmbedding_prodMkLeft x).isInducing.isLindelof_preimage
    (hr ▸ hx.preimage continuous_snd) h

namespace OpenExtension

/-- The cross through the new point detects Lindelöfness off the diagonal. -/
theorem lindelofDeletedSquare_iff :
    LindelofDeletedSquare (OpenExtension X) ↔ LindelofSpace X := by
  constructor
  · intro h
    rw [← isLindelof_univ_iff, isEmbedding_some.isLindelof_iff, image_univ, range_some]
    exact h.puncture isClosed_singleton_point
  intro h
  let l : X → OpenExtension X × OpenExtension X := fun x ↦ (some x, point)
  let r : X → OpenExtension X × OpenExtension X := fun x ↦ (point, some x)
  have hl : Continuous l := continuous_some.prodMk continuous_const
  have hr : Continuous r := continuous_const.prodMk continuous_some
  have hs : range l ∪ range r ⊆ (diagonal (OpenExtension X))ᶜ := by
    rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
    · exact some_ne_point x
    · exact point_ne_some x
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U hu hcov
  obtain ⟨t, ht, hc⟩ := ((isLindelof_range hl).union (isLindelof_range hr)).elim_countable_subcover
    U hu (hs.trans hcov)
  refine ⟨t, ht, ?_⟩
  have ho : IsOpen (⋃ i ∈ t, U i) := isOpen_biUnion fun i _ ↦ hu i
  rintro ⟨x, y⟩ hn
  cases x with
  | coe a =>
    exact ((specializes_refl (some a)).prod (specializes_point y)).mem_open ho
      (hc (.inl ⟨a, rfl⟩))
  | point =>
    cases y with
    | point => exact (hn rfl).elim
    | coe b => exact hc (.inr ⟨b, rfl⟩)

end OpenExtension

end TopologyByExample
