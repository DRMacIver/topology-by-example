/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteTransfer
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Subspaces.CompactTests
import all TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Compactness tests on large powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

variable {I X : Type} [TopologicalSpace X]

theorem realcompact [T3Space X] [SecondCountableTopology X] : RealcompactSpace (I → X) := by
  have : RealcompactSpace X := realcompactSpace_of_lindelofSpace
  infer_instance

theorem not_stronglyKC [Uncountable I] [Nontrivial X] : ¬StronglyKCSpace (I → X) :=
  fun _ ↦ not_countable (α := I) (countable_index_of_stronglyKC_power (X := X))

theorem not_k [Uncountable I] [T1Space X] [SecondCountableTopology X] (h : ¬CompactSpace X) :
    ¬CompactlyCoherentSpace (I → X) := by
  obtain ⟨f, hf⟩ := factor h
  have he : IsClosedEmbedding (fun t : I → ℕ ↦ fun i ↦ f (t i)) :=
    IsClosedEmbedding.piMap fun _ ↦ hf
  exact fun _ ↦ CompactTests.not_coherent_power I (Subspaces.kOne he)

/-- Projection to any free coordinate takes a basic neighbourhood
onto the entire noncompact factor. -/
theorem nowhere [Infinite I] (h : ¬CompactSpace X) :
    NowhereLocallyCompactSpace (I → X) := by
  classical
  apply nowhereLocallyCompactSpace_iff_no_compact_nhds.mpr
  rintro x ⟨K, hu, hk⟩
  obtain ⟨F, A, ha, hs⟩ := isOpen_pi_iff.mp isOpen_interior x
    (mem_interior_iff_mem_nhds.mpr hu)
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  have he : (fun y : I → X ↦ y i) '' K = univ := by
    apply eq_univ_of_forall
    intro a
    refine ⟨update x i a, interior_subset (hs ?_), update_self ..⟩
    intro j hj
    rw [update_of_ne (show j ≠ i from fun he ↦ hi (he ▸ hj))]
    exact (ha j hj).2
  exact h ⟨he ▸ hk.image (continuous_apply i)⟩

end TopologyByExample.WideDiscrete
