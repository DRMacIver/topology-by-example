/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactTraces
public import TopologyByExample.Theorems.CompactTestsR1
public import TopologyByExample.Theorems.CompactlyGeneratedLocallyCompactProduct

/-!
# Compact generation from compact coherence in a product

It is enough that one projection of each compact test lie in a
closed compact regular subspace, and that the other factor be
compactly generated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compact coherence of the product and compact generation of the second
factor suffice when the first is preregular or has Hausdorff compacta. -/
theorem generated_of_coherent [CompactlyCoherentSpace (X × Y)] [CompactlyGeneratedSpace Y]
    (hx : R1Space X ∨ CompactTests.KOneHausdorff X) :
    CompactlyGeneratedSpace (X × Y) := by
  refine compactlyGeneratedSpace_of_isClosed fun A ha ↦
    (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_
  have := isCompact_iff_compactSpace.mp hk
  let p : K → X := fun k ↦ k.val.1
  have hp : Continuous p := continuous_fst.comp continuous_subtypeVal
  let S := closure (range p)
  have : CompactSpace S := (range_compact hx hp).1
  have : RegularSpace S := (range_compact hx hp).2
  have : CompactlyGeneratedSpace S := CompactTests.two_of_coherent_r1
  have : CompactlyGeneratedSpace (S × Y) := compactlyGenerated_prod_locallyCompact_left
  let g : S × Y → X × Y := fun z ↦ (z.1.val, z.2)
  have hg : Continuous g := (continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd
  have hc : IsClosed (g ⁻¹' A) := CompactlyGeneratedSpace.isClosed' fun L _ _ _ f hf ↦
    ha L _ (hg.comp hf)
  exact hc.preimage ((hp.codRestrict (fun k ↦ subset_closure (mem_range_self k))).prodMk
    (continuous_snd.comp continuous_subtypeVal))

end TopologyByExample.Alpha.CompactProducts
