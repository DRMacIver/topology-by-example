/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Theorems.CompletelyNormalTightness
public import TopologyByExample.Theorems.UniverseProperties.SigmaCentredAxiom
import TopologyByExample.Theorems.TowerPerfectlyNormal
import TopologyByExample.Theorems.UniverseProperties.MartinTowerNormal

/-!
# The σ-centred tower and small `𝔱`

If `𝔱 > ℵ₁` and there is an increasing `ω₁`-tower whose club posets are `σ`-centred, then the
space `γ(A)` of the tower is completely normal, so some separable completely normal compact
Hausdorff space is not countably tight.

The first theorem follows from `completelyNormalSpace_gammaN_of_martinForRestrictedNSV`, because
the restrictions of a `σ`-centred club poset are `σ`-centred. The older theorem
`completelyNormalSpace_gammaN_of_maSigmaCentred`, whose proof was written by Gemini (Google's AI
model), is a special case of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.GammaNSpace

open OrdinalCombinatorics

variable {A : OmegaOne → Set ℕ}

/-- If Martin's axiom for `σ`-centred posets holds at `ℵ₁`, then `γ(A)` is completely normal for
each increasing `ω₁`-tower `A` whose club posets are `σ`-centred. -/
theorem completelyNormalSpace_gammaN_of_maSigmaCentred_alephOne
    (hMA1 : SetTheory.MartinsAxiomSigmaCentred (aleph 1))
    (hA : IsIncreasingOmega1Tower A)
    (hSC : ∀ C : Set OmegaOne, IsClub C → SetTheory.IsSigmaCentred (nsvPoset A C)) :
    CompletelyNormalSpace (GammaN A) := by
  refine completelyNormalSpace_gammaN_of_martinForRestrictedNSV hA fun C hC S₀ S₁ D hD hc ↦ ?_
  have : Nonempty (nsvRestricted A C S₀ S₁) :=
    ⟨⟨⟨(∅, ∅), fun _ ht ↦ by simp at ht⟩, fun _ ht ↦ by simp at ht, fun _ ht ↦ by simp at ht⟩⟩
  exact (SetTheory.martinsAxiomSigmaCentred_iff_cofinal (aleph 1)).1 hMA1 _
    (isSigmaCentred_nsvRestricted (hSC C hC) S₀ S₁) D hD hc

/-- If `𝔱 > ℵ₁` and there is a tower whose club posets are `σ`-centred, then some separable
completely normal compact Hausdorff space is not countably tight. -/
theorem not_separableCompletelyNormalTightness_of_lt_towerNumber
    (ht : ℵ₁ < towerNumber) (h : ExistsSigmaCentredNSVTower) :
    ¬SeparableCompletelyNormalTightness := by
  obtain ⟨A, hA, hC⟩ := h
  exact not_separableCompletelyNormalTightness_iff.mpr ⟨A, hA,
    completelyNormalSpace_gammaN_of_maSigmaCentred_alephOne
      (SetTheory.martinsAxiomSigmaCentred_of_lt_pseudoIntersectionNumber (aleph0_le_aleph 1)
        (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber ht))
      hA hC⟩

end TopologyByExample.GammaNSpace
