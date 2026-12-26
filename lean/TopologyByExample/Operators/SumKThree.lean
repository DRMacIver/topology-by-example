/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
import Mathlib.Topology.LocalAtTarget
import Mathlib.Tactic.TypeStar

/-!
# Compact Hausdorff tests on closed subspaces and disjoint sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CompactTests

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Closed subspaces of a `k₃`-space are `k₃`-spaces. -/
theorem KThree.of_isClosedEmbedding (hf : IsClosedEmbedding f) [h : KThree Y] : KThree X where
  out A hA := by
    suffices hc : IsClosed (f '' A) by
      simpa only [preimage_image_eq _ hf.injective] using hc.preimage hf.continuous
    apply h.out
    intro K hK _
    rw [← image_restrictPreimage]
    exact (hf.restrictPreimage K).isClosedMap _ (hA _ (hf.isCompact_preimage hK)
      (hf.isEmbedding.restrictPreimage K).t2Space)

private theorem isClosed_preimage_of_tests (hf : IsEmbedding f) [h : KThree X] {A : Set Y}
    (hA : ∀ K : Set Y, IsCompact K → T2Space K → IsClosed ((Subtype.val : K → Y) ⁻¹' A)) :
    IsClosed (f ⁻¹' A) := by
  apply h.out
  intro K hK _
  let e := hf.homeomorphImage K
  exact (hA _ (hK.image hf.continuous) e.t2Space).preimage e.continuous

/-- A disjoint sum is a `k₃`-space if and only if both summands are. -/
theorem kThree_sum_iff : KThree (X ⊕ Y) ↔ KThree X ∧ KThree Y := by
  constructor
  · intro _
    exact ⟨KThree.of_isClosedEmbedding (IsClosedEmbedding.inl (Y := Y)),
      KThree.of_isClosedEmbedding (IsClosedEmbedding.inr (X := X))⟩
  rintro ⟨_, _⟩
  constructor
  intro A hA
  exact isClosed_sum_iff.mpr ⟨isClosed_preimage_of_tests IsEmbedding.inl hA,
    isClosed_preimage_of_tests IsEmbedding.inr hA⟩

end TopologyByExample.CompactTests
