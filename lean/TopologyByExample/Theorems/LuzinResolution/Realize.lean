/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Prescription
import TopologyByExample.Theorems.TotallyDisconnectedInterior
import TopologyByExample.Theorems.PolishSpacesOrderDim
import Mathlib.Order.Interval.Set.IsoIoo

/-!
# Prescribing an invariant of a Luzin resolution

The intrinsic subspace of singleton components can have any
nonempty zero-dimensional compact metric homeomorphism type.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Components

/-- Given a Luzin set, every nonempty zero-dimensional compact metric
space can be prescribed, up to homeomorphism, as the subspace of
singleton components of the locus with no second countable neighbourhood. -/
theorem realize (h : SetTheory.ExistsLuzinSet) (Y : Type*) [TopologicalSpace Y]
    [Nonempty Y] [CompactSpace Y] [MetrizableSpace Y] [ZeroDimensionalSpace Y] :
    ∃ E : Set ℝ, Thin E ∧ ¬E.Countable ∧ (∀ x ∈ E, |x| ≤ 1) ∧
      (∃ U, Placed E U) ∧ Nonempty (singletons (Space E) ≃ₜ Y) := by
  let := TopologicalSpace.metrizableSpaceMetric Y
  have := EMetric.secondCountable_of_sigmaCompact Y
  obtain ⟨f, hf⟩ := (PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine
    (X := Y)).out
  let g := (orderIsoIooNegOneOne ℝ).toHomeomorph
  let e := Subtype.val ∘ g ∘ f
  have he : IsEmbedding e := IsEmbedding.subtypeVal.comp (g.isEmbedding.comp hf)
  have hd : Dense (range e)ᶜ := by
    rw [dense_iff_closure_eq, closure_compl, interior_eq_empty_of_isTotallyDisconnected
      (he.isTotallyDisconnected_range.mpr inferInstance), compl_empty]
  have hb : range e ⊆ Ioo (-1 : ℝ) 1 := by
    rintro _ ⟨x, rfl⟩
    exact (g (f x)).property
  obtain ⟨E, ht, hu, hE, hp, ⟨i⟩⟩ := prescribe h (isCompact_range he.continuous).isClosed
    (range_nonempty e) hd hb
  exact ⟨E, ht, hu, hE, hp, ⟨i.trans he.toHomeomorph.symm⟩⟩

end Components

end TopologyByExample.LuzinResolution
