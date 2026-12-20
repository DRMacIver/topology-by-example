/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Spaces.LiphamConeWitnesses

/-!
# A compact-covering map onto the rationals

Following the catalogue notes for TBE-OP-3480, take one copy of every compact
subspace of the rationals as a summand of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RationalCompactCover

/-- Complete metrizability can be lost under a compact-covering map. -/
theorem not_preserved : ¬ PearlTopologyProceedings2.RudinH3CompactCoveringImageCompleteMetric := by
  intro h
  let I := {K : Set ℚ // IsCompact K}
  let A := fun i : I ↦ ↥i.val
  have : ∀ i : I, CompactSpace (A i) := fun i ↦ isCompact_iff_compactSpace.mp i.property
  have : ∀ i : I, IsCompletelyMetrizableSpace (A i) := fun i ↦ by
    have : CompactSpace (A i) := ‹∀ i : I, CompactSpace (A i)› i
    infer_instance
  let f : (Σ i, A i) → ℚ := fun x ↦ x.2.val
  apply LiphamCone.rat_not_isCompletelyMetrizableSpace
  refine h _ ℚ f inferInstance inferInstance ⟨?_, ?_, ?_⟩
  · exact continuous_sigma_iff.mpr fun _ ↦ continuous_subtypeVal
  · exact fun x ↦ ⟨⟨⟨{x}, isCompact_singleton⟩, ⟨x, rfl⟩⟩, rfl⟩
  · intro K hK
    let i : I := ⟨K, hK⟩
    let j : A i → Σ i, A i := Sigma.mk i
    have : CompactSpace (A i) := isCompact_iff_compactSpace.mp hK
    refine ⟨range j, isCompact_range (show Continuous j from continuous_sigmaMk), ?_⟩
    ext x
    constructor
    · rintro ⟨_, ⟨y, rfl⟩, rfl⟩
      exact y.property
    · intro hx
      exact ⟨j ⟨x, hx⟩, mem_range_self _, rfl⟩

end TopologyByExample.OpenProblems.Resolved.RationalCompactCover
