/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SeparationQuotient

/-!
# Weight of the separation quotient

A base of the separation quotient pulls back to a base of the space of no greater cardinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set TopologicalSpace Cardinal

namespace SeparationQuotient

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A base of the separation quotient pulls back to a base of the space, so a bound on the
weight of the quotient is a bound on the weight of the space. -/
theorem weightAtMostContinuum_of_weightAtMostContinuum
    [h : TopologyByExample.WeightAtMostContinuum (SeparationQuotient X)] :
    TopologyByExample.WeightAtMostContinuum X := by
  obtain ⟨B, hB, hc⟩ := h.out
  exact ⟨⟨preimage mk '' B, isInducing_mk.isTopologicalBasis hB, mk_image_le.trans hc⟩⟩

end SeparationQuotient
