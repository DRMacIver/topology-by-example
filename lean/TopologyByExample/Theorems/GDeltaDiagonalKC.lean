/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle056
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Strongly KC spaces from KC spaces with a $G_\delta$-diagonal

Chaber's theorem shows without any separation hypothesis that every countably compact
space with a $G_\delta$-diagonal is compact. In a KC space, every compact subset is
closed, so every countably compact subset of a KC space with a $G_\delta$-diagonal is
closed.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

universe u

/-- A KC space with a `G_δ`-diagonal is strongly KC: each countably compact subset has a
`G_δ`-diagonal and is therefore compact by Chaber's theorem, hence closed. -/
theorem stronglyKC_of_kc_gdelta_diagonal {X : Type u} [TopologicalSpace X] [KCSpace X]
    (h : IsGδ (diagonal X)) : StronglyKCSpace X := by
  refine ⟨fun A hA ↦ ?_⟩
  have : CountablyCompactSpace A := isCountablyCompact_iff_countablyCompactSpace.1 hA
  have hΔ : IsGδ (diagonal A) := by
    have : diagonal A = Prod.map (Subtype.val : A → X) Subtype.val ⁻¹' diagonal X := by
      ext p
      simp [Subtype.ext_iff]
    rw [this]
    exact h.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)
  have := SatG.compact_of_countablyCompact_gdelta_diagonal hΔ
  exact KCSpace.isClosed_of_isCompact A (isCompact_iff_compactSpace.2 this)

end TopologyByExample
