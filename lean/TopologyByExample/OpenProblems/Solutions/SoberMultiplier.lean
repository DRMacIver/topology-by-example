/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Scott
import TopologyByExample.Theorems.ManyChainsSoberMultiplier

/-!
# A sober product multiplier which is not core-compact

The construction and proofs live in `TopologyByExample.ManyChainsSoberMultiplier`; this file
applies them to the catalogue statement `ZhaoSoberProductMultiplierImpliesCoreCompactScott`.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SoberMultiplier

open QagtPartQ3 TbeOp0221 TbeOp5131 ManyChainsTop

attribute [local instance] ManyChainsSoberMultiplier.partialOrder

private theorem chains_not_core :
    ¬ @IsCoreCompactSpace ManyChainsTop (scottTop ManyChainsTop) := by
  rw [scottTop_eq]
  intro h
  apply ManyChainsSoberMultiplier.not_coreCompactSpace_scott
  let : TopologicalSpace ManyChainsTop := Topology.scott ManyChainsTop univ
  constructor
  intro U hu x hx
  obtain ⟨V, hv, hxv, hsub, hcov⟩ := h x U hu hx
  refine ⟨V, hv, hxv, hsub, fun C ho hc ↦ ?_⟩
  obtain ⟨F, hf, hF⟩ := hcov C ho hc
  refine ⟨↑F, fun W hw ↦ hf W hw, F.finite_toSet, fun z hz ↦ ?_⟩
  obtain ⟨W, hw, hzw⟩ := mem_iUnion₂.mp (hF hz)
  exact mem_sUnion.mpr ⟨W, hw, hzw⟩

/-- TBE-OP-0811. The many-chains dcpo preserves sobriety in every Scott product
with a sober dcpo, but fails core-compactness. -/
public theorem op0811 : ¬ ZhaoSoberProductMultiplierImpliesCoreCompactScott :=
  fun h ↦ chains_not_core
    (h ManyChainsTop ManyChainsSoberMultiplier.isDcpo
      (by rw [scottTop_eq]; exact ManyChainsSoberMultiplier.isSoberSpace_scott)
      (fun Q _ _ hs ↦ by
        rw [scottTop_eq] at hs ⊢
        exact ManyChainsSoberMultiplier.isSoberSpace_scott_prod hs))

end TopologyByExample.OpenProblems.Solutions.SoberMultiplier
