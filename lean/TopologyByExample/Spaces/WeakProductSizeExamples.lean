/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductMetric
public import TopologyByExample.Theorems.WeakProductCardinal
public import TopologyByExample.Theorems.SparseTwin022

/-!
# Cardinality comparisons for mixed weak powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open Cardinal

variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G] [MetrizableSpace G]

theorem continuum [Infinite I] [SeparableSpace G] (h : #I = 𝔠) :
    #(Mixed G L) = 𝔠 := by
  have := factor_metrizable (G := G)
  have := factor_separable (G := G)
  let := pseudoMetrizableSpaceUniformity (Factor G)
  have := pseudoMetrizableSpaceUniformity_countably_generated (Factor G)
  have := UniformSpace.secondCountable_of_separable (Factor G)
  refine (cardinality (b := base G L)).trans ?_
  rw [h]
  exact max_eq_left (ciSup_le' fun _ ↦ cardinal_mk_le_continuum_of_secondCountable_t0)

omit [One G] in
theorem separable_of_sigmaCompact [SigmaCompactSpace G] : SeparableSpace G := by
  let := metrizableSpaceMetric G
  infer_instance

theorem uncountable_of_continuum (h : #I = 𝔠) : Uncountable I :=
  aleph0_lt_mk_iff.mp (h.symm ▸ aleph0_lt_continuum)

theorem finite_small [Infinite I] (h : L.Finite) : #L < #I :=
  h.lt_aleph0.trans_le (aleph0_le_mk I)

theorem full_infinite [Infinite I] (h : #L = #I) : L.Infinite := fun hf ↦
  (finite_small hf).ne h

end Switch

end TopologyByExample.WeakProduct
