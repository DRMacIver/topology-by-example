/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import TopologyByExample.Theorems.PfaCompactness.CClosed

/-!
# Compact subspaces of completely normal strongly KC spaces

A compact test suffices for sequentiality. Compact neighbourhoods
allow the convergent sequence to be taken at the original point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X] [StronglyKCSpace X]

/-- Countable compactness and complete normality give Fréchet selection in
the presence of the strong KC property. -/
theorem frechet_of_countablyCompact_stronglyKC [CountablyCompactSpace X] :
    FrechetUrysohnSpace X := by
  have : T1Space X := ⟨fun _ ↦ StronglyKCSpace.out _ isCompact_singleton.isCountablyCompact⟩
  exact CompactHausdorff.frechetUrysohn_of_countablyCompact_t5_stronglyKC

/-- A compact subspace inherits complete normality and the strong KC property. -/
private theorem frechet_compact_test {K : Set X} (hk : IsCompact K) : FrechetUrysohnSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : StronglyKCSpace K := stronglyKC_of_embedding IsEmbedding.subtypeVal
  exact frechet_of_countablyCompact_stronglyKC

/-- Weak local compactness suffices to select a convergent sequence. -/
theorem frechet_of_local_stronglyKC [WeaklyLocallyCompactSpace X] :
    FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  obtain ⟨K, hk, hkn⟩ := exists_compact_mem_nhds x
  have : FrechetUrysohnSpace K := frechet_compact_test hk
  let y : K := ⟨x, mem_of_mem_nhds hkn⟩
  have hy : y ∈ closure ((Subtype.val : K → X) ⁻¹' A) := by
    rw [closure_subtype, Subtype.image_preimage_val]
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨z, ⟨hz, hkz⟩, ha⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hu hkn)
    exact ⟨z, hz, hkz, ha⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
  exact ⟨fun n ↦ (u n).val, hu, tendsto_subtype_rng.mp ht⟩

/-- Sequential closedness can be tested on compact subspaces. -/
theorem sequential_of_compactlyCoherent_stronglyKC [CompactlyCoherentSpace X] :
    SequentialSpace X := by
  constructor
  intro A ha
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  have : FrechetUrysohnSpace K := frechet_compact_test hk
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

end TopologyByExample.Alpha
