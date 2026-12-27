/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Balogh
public import TopologyByExample.Theorems.PfaTowerKSpaces
public import TopologyByExample.Theorems.PfaCompactness.Main
import TopologyByExample.Theorems.CompletelyNormalSequentialCompactness

/-!
# Sequentiality under PFA for spaces tested by compacta

Balogh's theorem applies on every compact Hausdorff test space that is embedded in
the ambient space. For an R₁ space one can first take the Kolmogorov quotient.
In the completely normal case it suffices to use the closed points of this quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- Under PFA every countably tight k₃-space is sequential. -/
theorem sequential_of_pfa_kThree [h : KThree X] [CountablyTightSpace X]
    (hp : SetTheory.PFA) : SequentialSpace X := by
  refine ⟨fun A ha ↦ h.out A fun K hk ht ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CountablyTightSpace K := CountablyTightSpace.subtype K
  have : SequentialSpace K := sequential_of_pfa hp
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

/-- Under PFA every compactly coherent countably tight R₁ space is sequential. -/
theorem sequential_of_pfa_r1_coherent [R1Space X] [CompactlyCoherentSpace X]
    [CountablyTightSpace X] (hp : SetTheory.PFA) : SequentialSpace X := by
  have : CompactlyGeneratedSpace X := two_of_coherent_r1
  let Y := SeparationQuotient X
  have : T2Space Y := SeparationQuotient.t2Space_iff.mpr inferInstance
  have : KOneHausdorff Y := t2_k1h
  have : CompactlyGeneratedSpace Y := compactlyGenerated_separationQuotient
  have : KThree Y := one_three
  have : CountablyTightSpace Y := KolmogorovQuotient.countablyTightSpace_iff.mpr inferInstance
  exact KolmogorovQuotient.sequentialSpace_iff.mp (sequential_of_pfa_kThree hp)

/-- Under PFA a countably tight, sequentially discrete space whose compact subspaces
are Hausdorff is anticompact. -/
theorem anticompact_of_pfa_kOneHausdorff [ht : KOneHausdorff X] [CountablyTightSpace X]
    [SequentiallyDiscreteSpace X] (hp : SetTheory.PFA) : AnticompactSpace X := by
  refine ⟨fun K hk ↦ ?_⟩
  have := ht.out K hk
  have := isCompact_iff_compactSpace.mp hk
  have := CountablyTightSpace.subtype K
  have := SequentiallyDiscreteSpace.subtype K
  have := seqCompact_of_pfa (X := K) hp
  exact finite_coe_iff.mp SequentiallyDiscreteSpace.finite

/-- Under PFA every compact completely normal space is sequentially compact. -/
theorem seqCompact_of_pfa_completelyNormal [CompletelyNormalSpace X] [CompactSpace X]
    (hp : SetTheory.PFA) : SeqCompactSpace X :=
  seqCompactSpace_of_completelyNormal_t2 fun _ _ _ _ _ ↦ seqCompact_of_pfa_countablyCompact_t5 hp

/-- Under PFA every completely normal sequentially discrete space is anticompact. -/
theorem anticompact_of_pfa_completelyNormal [CompletelyNormalSpace X] [SequentiallyDiscreteSpace X]
    (hp : SetTheory.PFA) : AnticompactSpace X := by
  refine ⟨fun K hk ↦ ?_⟩
  have := isCompact_iff_compactSpace.mp hk
  have := SequentiallyDiscreteSpace.subtype K
  have : CompletelyNormalSpace K := IsInducing.subtypeVal.completelyNormalSpace
  have := seqCompact_of_pfa_completelyNormal (X := K) hp
  exact finite_coe_iff.mp SequentiallyDiscreteSpace.finite

end TopologyByExample.CompactHausdorff
