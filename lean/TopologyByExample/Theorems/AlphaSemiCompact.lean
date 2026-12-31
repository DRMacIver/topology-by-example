/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSemiBase
public import TopologyByExample.Theorems.AlphaCompactFirst
import TopologyByExample.Theorems.AlphaTypeThreeFrechet
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.SymmetricQuotients

/-!
# Symmetrizable spaces of pointwise countable type

In a k₁-Hausdorff space every compact set is closed. A closed compact
subspace of a symmetrizable space has countable extent and inherits
symmetrizability, so it is hereditarily Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Develop

open CompactTests

variable {X : Type*} [TopologicalSpace X] [Symmetrizable X]

/-- Every subset of a closed compact subspace is Lindelöf. -/
theorem compact_lindelof {K : Set X} (hk : IsCompact K) (hc : IsClosed K)
    (S : Set X) (hs : S ⊆ K) : IsLindelof S := by
  have := isCompact_iff_compactSpace.mp hk
  have : Symmetrizable K := Symmetrizable.of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal
  have : HereditarilyLindelofSpace K := hereditary_of_symm_extent fun A h ↦ by
    obtain ⟨x, -, hx⟩ := isCompact_univ.isCountablyCompact.exists_accPt_of_infinite
      (subset_univ A) (fun hf ↦ h hf.countable)
    exact ⟨x, hx⟩
  exact Alpha.CapturesLimits.lindelof_of_subset hs

/-- For k₁-Hausdorff spaces, pointwise countable type lets the Fréchet
test on compact subspaces upgrade a symmetric weak base to a semimetric. -/
theorem semi_of_type [KOneHausdorff X] (ht : PointwiseCountableType X) : Semi X := by
  have : KCSpace X := k1h_kc
  have : RadialMore.Weak X := RadialMore.weak_symm
  have : SequentialSpace X := RadialMore.sequential
  have : FrechetUrysohnSpace X := by
    refine Alpha.frechet_of_pointwise_compact ht fun K hk ↦ ?_
    have : FirstCountableTopology K :=
      Alpha.first_on_compact (.inr (fun S hs ↦
        compact_lindelof hs (KCSpace.isClosed_of_isCompact S hs))) K hk
    infer_instance
  have : UniqueSequentialLimitsSpace X := uniqueSequentialLimitsSpace_of_kcSpace
  exact semi_of_bounded WeakLimits.bounded_of_unique

end TopologyByExample.Develop
