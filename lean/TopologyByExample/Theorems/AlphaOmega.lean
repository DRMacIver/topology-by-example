/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCountableTraces
public import TopologyByExample.Theorems.AlphaCompactFirst

/-!
# Selection in ω-bounded spaces

The compact closure of a countable set has a Hausdorff reflection
under either of two separation hypotheses. First countability on
these closures gives three selection conclusions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- With an R₁ or a k₁-Hausdorff hypothesis, hereditary Lindelöfness
of the compacta ensures that each compactum is first countable. -/
theorem first_on_compact_quotient (hs : R1Space X ∨ CompactTests.KOneHausdorff X)
    (h : ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsLindelof S)
    (K : Set X) (hk : IsCompact K) : FirstCountableTopology K := by
  have := isCompact_iff_compactSpace.mp hk
  rcases hs with hr | hh
  · have ht : PointwiseCountableType K := fun x ↦
      ⟨univ, mem_univ x, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩
    apply first_of_type ht
    intro _ _ S _
    rw [IsEmbedding.subtypeVal.isLindelof_iff]
    exact h K hk _ (image_subset_iff.mpr fun y _ ↦ y.property)
  exact first_on_compact (.inr h) K hk

/-- The three consequences of ω-boundedness when compact sets have
countable local bases at each point. -/
theorem omega_selection (ho : ∀ S : Set X, S.Countable → IsCompact (closure S))
    (h : ∀ K : Set X, IsCompact K → FirstCountableTopology K) :
    Space .one X ∧ SeqCompactSpace X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) :=
  ⟨(selection_of_omega ho h).1, seqCompact_of_omega ho h, (selection_of_omega ho h).2⟩

/-- In a k₁-Hausdorff space, countable pseudocharacter gives the requisite
first countability on compacta. -/
theorem omega_points [CompactTests.KOneHausdorff X]
    (ho : ∀ S : Set X, S.Countable → IsCompact (closure S))
    (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    Space .one X ∧ SeqCompactSpace X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) :=
  omega_selection ho (first_on_compact (.inl hg))

/-- With R₁ separation one may assume Gδ closed sets instead of Gδ points. -/
theorem omega_closed [R1Space X] [GDeltaSpace X]
    (ho : ∀ S : Set X, S.Countable → IsCompact (closure S)) :
    Space .one X ∧ SeqCompactSpace X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) :=
  omega_selection ho (first_on_compact_quotient (.inl ‹_›) compactHL_of_gdelta)

/-- Countability of compacta also suffices. -/
theorem omega_countable (hs : R1Space X ∨ CompactTests.KOneHausdorff X)
    (ho : ∀ S : Set X, S.Countable → IsCompact (closure S)) (hc : CompactSetsCountable X) :
    Space .one X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) :=
  selection_of_omega ho (first_on_compact_quotient hs (compactHL (.inr (.inr (.inr hc)))))

end TopologyByExample.Alpha
