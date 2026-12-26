/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Cardinals.StandardQualitative
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.NetworkValues

/-!
# Countable networks and compact subspaces of R₁ spaces

Compact R₁ subspaces with a countable network have a countable basis,
as one sees by passing to the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [R1Space X] [CountableNetwork X]

private theorem compact_basis {K : Set X} (hk : IsCompact K) : SecondCountableTopology K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CountableNetwork K := CountableNetwork.of_isInducing IsInducing.subtypeVal
  have : CompactSpace (SeparationQuotient K) :=
    KolmogorovQuotient.compactSpace_iff.mpr inferInstance
  have : CountableNetwork (SeparationQuotient K) :=
    CountableNetwork.of_isInducing KolmogorovQuotient.isInducing_mkSection
  exact KolmogorovQuotient.secondCountableTopology_iff.mp
    Cardinals.Standard.secondCountable_of_compact

/-- In a hemicompact R₁ space, a countable network gives a countable k-network. -/
public theorem CountableKNetwork.of_hemicompact_r1_network [h : CompactTests.Hemicompact X] :
    CountableKNetwork X := by
  obtain ⟨K, hk, hcof⟩ := h.out
  exact of_stages K (fun n ↦ compact_basis (hk n)) hcof

/-- In a weakly locally compact R₁ space, a countable network gives a countable base. -/
public theorem secondCountable_of_weaklyLocallyCompact_r1_network [WeaklyLocallyCompactSpace X] :
    SecondCountableTopology X := by
  have : HereditarilyLindelofSpace X := CountableNetwork.hereditarilyLindelof
  choose K hk hx using fun x : X ↦ exists_compact_mem_nhds x
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior) (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hx x)⟩)
  let U (x : s) := interior (K x.val)
  have : ∀ x : s, SecondCountableTopology (U x) := by
    intro x
    have := compact_basis (hk x.val)
    exact (IsEmbedding.inclusion interior_subset).isInducing.secondCountableTopology
  have := hs.to_subtype
  refine secondCountableTopology_of_countable_cover (U := U) (fun _ ↦ isOpen_interior)
    (eq_univ_of_forall fun x ↦ ?_)
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact mem_iUnion.mpr ⟨⟨y, hy⟩, hxy⟩

end TopologyByExample
