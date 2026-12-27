/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Density
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Brechner's density problem for the pseudo-arc

TBE-OP-4044 asks for density using inverse pairs of continuous maps.
The fibre interpolation theorem gives simultaneous approximation of both maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open PearlTopologyProceedings2 PseudoArcConstruction PseudoArcExtension

/-- Homeomorphisms preserving all composants are dense in the two-sided
compact-open topology on the homeomorphism group of the pseudo-arc. -/
theorem lewis71PseudoArcComposantPreservingSubgroupDense :
    Lewis71PseudoArcComposantPreservingSubgroupDense := by
  unfold Lewis71PseudoArcComposantPreservingSubgroupDense
  refine Metric.dense_iff.mpr fun h ε hε ↦ ?_
  let u : Space ≃ₜ Space :=
    { toFun := h.val.1
      invFun := h.val.2
      left_inv := h.property.2
      right_inv := h.property.1
      continuous_toFun := h.val.1.continuous
      continuous_invFun := h.val.2.continuous }
  obtain ⟨v, hv, hp⟩ := FibreInterpolation.approximate hasNestedSubcontinua
    fineChains_pseudoArc u hε
  refine ⟨⟨Unknot.directions v, v.apply_symm_apply, v.symm_apply_apply⟩, hv, fun x ↦ ?_⟩
  obtain ⟨K, hc, ht, hk, hx, hx'⟩ := hp x
  exact ⟨K, hc, ⟨⟨x, hx⟩, ht⟩, hk, hx, hx'⟩

end TopologyByExample.OpenProblems.Solutions
