/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MillerBiconnectedSet
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Lipham-space profile facts for Miller's biconnected set

Under the continuum hypothesis, the fixed countable dense seed of Miller's
planar biconnected set is a countable dispersion set: any nondegenerate
connected subset is dense by wide connectedness, hence meets the trace of any
stage separating curve, and every point of Miller's set on that curve lies in
the countable seed.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.MillerBiconnectedSet

open MillerPlane MillerCH

/-- Under CH, the fixed countable seed of Miller's construction is a countable dispersion set
of `MillerBiconnectedSet`. -/
theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet MillerBiconnectedSet := by
  change HasCountableDispersionSet millerBiconnectedSet
  rw [millerBiconnectedSet_eq hCH]
  let enumSep := (exists_separator_enumeration hCH).choose
  let enumTrace := (exists_trace_enumeration hCH).choose
  let M : Set carrier := millerSetOf enumSep enumTrace
  change HasCountableDispersionSet M
  let D : Set M := (Subtype.val : M → carrier) ⁻¹' seed
  have hD_cnt : D.Countable := seed_countable.preimage Subtype.val_injective
  refine ⟨D, hD_cnt, ?_⟩
  intro C hCsub hCconn
  by_contra hnot
  have hwide : WidelyConnectedSpace M :=
    widelyConnectedSpace_constructedSet hCH
  have hCdense : Dense C := hwide.dense_of_preconnected C hCconn hnot
  let a : OmegaOne := ⊥
  let S : Set M := (Subtype.val : M → carrier) ⁻¹'
    ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stages enumSep enumTrace a).curve.curve)
  have hS_sep : MillerTheory.SeparatingSet S :=
    (stages enumSep enumTrace a).curve.separating_carrier.preimage_subtype
      (dense_millerSetOf enumSep enumTrace)
  obtain ⟨z, hzS, hzC⟩ := hS_sep.inter_nonempty hCconn hCdense
  have hz_trace : z.val ∈ (enumTrace a).val :=
    mem_trace_of_mem_curve enumSep enumTrace a z.property hzS
  have hz_seed : z ∈ D := (enumTrace a).property.1 hz_trace
  exact hCsub hzC hz_seed

end TopologyByExample.MillerBiconnectedSet
