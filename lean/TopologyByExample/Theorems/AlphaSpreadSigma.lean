/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSpreadCompact
import TopologyByExample.Theorems.HereditarySeparability

/-!
# Countable compact covers of countable spread under Martin's axiom

A countable union of compact pieces inherits hereditary Lindelöfness
and hereditary separability from the pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.AlphaSpread

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]

/-- Under Martin's axiom both hereditary properties hold piecewise. -/
theorem sigma_spread [SigmaCompactSpace X] (hs : R1Space X ∨ CompactTests.KOneHausdorff X)
    (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    HereditarilyLindelofSpace X ∧ HereditarilySeparableSpace X := by
  have aux (n : ℕ) :
      HereditarilyLindelofSpace (compactCovering X n) ∧
      HereditarilySeparableSpace (compactCovering X n) := by
    obtain ⟨hl, he, -⟩ := on_compact hs h _ (isCompact_compactCovering X n)
    exact ⟨hl, he⟩
  refine ⟨⟨fun U _ ↦ ?_⟩, hereditarilySeparableSpace_of_iUnion
    (iUnion_compactCovering X) fun n ↦ (aux n).2⟩
  have hu (n : ℕ) : IsLindelof (compactCovering X n ∩ U) := by
    have := (aux n).1
    rw [← Subtype.image_preimage_val]
    exact (HereditarilyLindelofSpace.isLindelof _).image continuous_subtypeVal
  simpa only [← iUnion_inter, iUnion_compactCovering, univ_inter] using isLindelof_iUnion hu

end TopologyByExample.AlphaSpread
