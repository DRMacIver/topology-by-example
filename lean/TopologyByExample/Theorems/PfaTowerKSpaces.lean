/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactTestsR1
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import Mathlib.Tactic.TypeStar

/-!
# Sequentiality in $k_3$-spaces and compactly generated $R_1$ spaces under PFA

Under the Proper Forcing Axiom and $\mathfrak t = \mathfrak c$, every countably tight
compact Hausdorff space is sequential (Balogh's theorem). Because closedness in a
$k_3$-space is tested directly by its compact Hausdorff subspaces, every countably tight
$k_3$-space is sequential with no separation assumption. Passing to the Kolmogorov
quotient extends the result to all countably tight compactly generated $R_1$ spaces.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.CompactHausdorff

variable {X : Type*} [TopologicalSpace X]

/-- Under PFA and `𝔱 = 𝔠`, every countably tight `k₃`-space is sequential. -/
theorem sequential_of_pfa_tower_kThree [h : CompactTests.KThree X] [CountablyTightSpace X]
    (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) : SequentialSpace X := by
  refine ⟨fun A hA ↦ h.out A fun K hK hT2 ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : CountablyTightSpace K := CountablyTightSpace.subtype K
  have : SequentialSpace K := sequential_of_pfa_tower (X := K) hp ht
  exact (hA.preimage continuous_subtypeVal.seqContinuous).isClosed

/-- Compact generation descends to the Kolmogorov quotient. -/
private theorem compactlyGenerated_separationQuotient [CompactlyGeneratedSpace X] :
    CompactlyGeneratedSpace (SeparationQuotient X) := by
  refine compactlyGeneratedSpace_of_isClosed fun A hA ↦ ?_
  rw [← SeparationQuotient.isQuotientMap_mk.isClosed_preimage]
  exact CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
    hA K (SeparationQuotient.mk ∘ f) (SeparationQuotient.continuous_mk.comp hf)

/-- Under PFA and `𝔱 = 𝔠`, every countably tight compactly generated `R₁` space is
sequential. -/
theorem sequential_of_pfa_tower_r1_compactlyGenerated [R1Space X] [CompactlyGeneratedSpace X]
    [CountablyTightSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    SequentialSpace X := by
  have : T2Space (SeparationQuotient X) := SeparationQuotient.t2Space_iff.mpr inferInstance
  have : KCSquare (SeparationQuotient X) := kcSquare_of_t2Space
  have : CompactlyGeneratedSpace (SeparationQuotient X) := compactlyGenerated_separationQuotient
  have : CountablyTightSpace (SeparationQuotient X) :=
    KolmogorovQuotient.countablyTightSpace_iff.mpr inferInstance
  exact KolmogorovQuotient.sequentialSpace_iff.mp (sequential_of_pfa_tower_kcSquare hp ht)

/-- Under PFA and `𝔱 = 𝔠`, every countably tight compactly coherent `R₁` space is
sequential. -/
theorem sequential_of_pfa_tower_r1_compactlyCoherent [R1Space X] [CompactlyCoherentSpace X]
    [CountablyTightSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    SequentialSpace X :=
  have : CompactlyGeneratedSpace X := CompactTests.two_of_coherent_r1
  sequential_of_pfa_tower_r1_compactlyGenerated hp ht

end TopologyByExample.CompactHausdorff
