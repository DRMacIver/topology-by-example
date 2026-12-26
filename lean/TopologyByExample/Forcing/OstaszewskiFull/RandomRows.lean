/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.FiniteSupportAlpha.NullUniformity
public import TopologyByExample.Forcing.MillerModels.RandomModels
import all TopologyByExample.Forcing.MillerModels.RandomModels
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.OstaszewskiFull.RandomDiamond

/-!
# Random models with their full profile and the splitting diamond

The splitting diamond holds after adding `ℵ₂` or more random reals to any model, and a last step
which forces with a Souslin tree or collapses the power set of `ω₁` keeps it. So it holds in the
random models together with the full profile, the size of the continuum, `cov(𝒩) = 𝔠` and the
failure of the Miller principles. After adding `κ` random reals such that `ℵ₂ < κ = 𝔠 < 2^ℵ₁`, both
`cov(𝒩) = 𝔠` and `non(𝒩) = ℵ₁` hold.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SplittingCompacta

namespace UniverseProfile

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree,
`𝔠 = ℵ₂ = cov(𝒩)`, the splitting diamond and without the Miller principles. The
parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_splittingDiamond (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier := by
  obtain ⟨M, G, hG, N, -, hR, hN, h⟩ := exists_random_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum,
    hN.nullCoveringEqContinuumIn_of_random hR.continuum, hN.noMillerPrinciplesIn hR.continuum
      (randomPoset_aleph2_noMillerPrinciplesIn M hG hR.continuum),
    hN.splittingDiamondIn (randomAleph2_splittingDiamondIn M hG)⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree,
`𝔠 = ℵ₂ = cov(𝒩)`, the splitting diamond and without the Miller principles. The
parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_cohen_splittingDiamond (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier := by
  obtain ⟨M, G, hG, H, hH, N, -, -, hR, hN, h⟩ := exists_random_cohen_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum,
    hN.nullCoveringEqContinuumIn_of_random hR.continuum, hN.noMillerPrinciplesIn hR.continuum
      (randomPoset_aleph2_noMillerPrinciplesIn _ hH hR.continuum),
    hN.splittingDiamondIn (randomAleph2_splittingDiamondIn _ hH)⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with a Souslin tree,
`𝔠 = ℵ₂ = cov(𝒩)`, the splitting diamond and without the Miller principles. The
parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_bounding_splittingDiamond (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier := by
  obtain ⟨V, G, hG, N, -, -, -, hR, hN, h⟩ := exists_random_bounding_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum,
    hN.nullCoveringEqContinuumIn_of_random hR.continuum, hN.noMillerPrinciplesIn hR.continuum
      (randomPoset_aleph2_noMillerPrinciplesIn V hG hR.continuum),
    hN.splittingDiamondIn (randomAleph2_splittingDiamondIn V hG)⟩

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree, `2^ℵ₁ = 𝔠`, `𝔠 = ℵ₂ = cov(𝒩)`,
the splitting diamond and without the Miller principles. -/
theorem realised_random_splittingDiamond :
    ∃ N : CTM.{u}, (withTree false true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier :=
  exists_random_splittingDiamond false

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree, `2^ℵ₁ > 𝔠`, `𝔠 = ℵ₂ = cov(𝒩)`,
the splitting diamond and without the Miller principles. -/
theorem realised_random_power_splittingDiamond :
    ∃ N : CTM.{u}, (withTree true true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier :=
  exists_random_splittingDiamond true

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree, `2^ℵ₁ = 𝔠`, `𝔠 = ℵ₂ = cov(𝒩)`,
the splitting diamond and without the Miller principles. -/
theorem realised_random_cohen_splittingDiamond :
    ∃ N : CTM.{u}, (withTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier :=
  exists_random_cohen_splittingDiamond false

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree, `2^ℵ₁ > 𝔠`, `𝔠 = ℵ₂ = cov(𝒩)`,
the splitting diamond and without the Miller principles. -/
theorem realised_random_cohen_power_splittingDiamond :
    ∃ N : CTM.{u}, (withTree true true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier :=
  exists_random_cohen_splittingDiamond true

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with a Souslin tree, `2^ℵ₁ = 𝔠`, `𝔠 = ℵ₂ = cov(𝒩)`,
the splitting diamond and without the Miller principles. -/
theorem realised_random_bounding_splittingDiamond :
    ∃ N : CTM.{u}, (withTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier :=
  exists_random_bounding_splittingDiamond false

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with a Souslin tree, `2^ℵ₁ > 𝔠`, `𝔠 = ℵ₂ = cov(𝒩)`,
the splitting diamond and without the Miller principles. -/
theorem realised_random_bounding_power_splittingDiamond :
    ∃ N : CTM.{u}, (withTree true true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier :=
  exists_random_bounding_splittingDiamond true

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with no Souslin tree, `2^ℵ₁ = 𝔠`, `𝔠 = ℵ₂ = cov(𝒩)`,
the splitting diamond and without the Miller principles. -/
theorem realised_random_martin_splittingDiamond :
    ∃ N : CTM.{u}, (withoutTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier := by
  obtain ⟨V, G, hG, -, -, hc, h⟩ := exists_random_martin.{u}
  exact ⟨_, h, hc, LastStep.refl.nullCoveringEqContinuumIn_of_random hc,
    randomPoset_aleph2_noMillerPrinciplesIn V hG hc, randomAleph2_splittingDiamondIn V hG⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with no Souslin tree, `2^ℵ₁ = 𝔠`, `𝔠 = ℵ₂ = cov(𝒩)`,
the splitting diamond and without the Miller principles. -/
theorem realised_random_keeping_splittingDiamond :
    ∃ N : CTM.{u}, (withoutTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ SplittingDiamondIn N.carrier := by
  obtain ⟨V, G, hG, -, -, -, -, hc, h⟩ := exists_random_keeping.{u}
  exact ⟨_, h, hc, LastStep.refl.nullCoveringEqContinuumIn_of_random hc,
    randomPoset_aleph2_noMillerPrinciplesIn V hG hc, randomAleph2_splittingDiamondIn V hG⟩

/-- Over a model of `2^ℵ₁ ≤ ℵ₂` there is a cardinal `κ > ℵ₂` such that adding `κ` random reals gives
a model of `non(𝒩) = ℵ₁` and `ℵ₂ < cov(𝒩) = 𝔠 < 2^ℵ₁` without Miller
grouping and small hitting. -/
private theorem exists_random_large_nullCovering (V : CTM.{u}) (hp : HasInjectionIn V.carrier
    (powersetIn V.carrier (aleph1In V.carrier)) (aleph2In V.carrier)) :
    ∃ (κ : ZFSet.{u}) (hκ : κ ∈ V.carrier) (hω : ZFSet.omega ⊆ κ),
      IsCardinalIn V.carrier κ ∧ aleph2In V.carrier ∈ κ ∧
      ∀ G (hG : IsGeneric (randomPoset V.carrier κ hκ hω) G),
        ContinuumGtAleph2In (V.extend _ hG).carrier ∧
        NullCoveringEqContinuumIn (V.extend _ hG).carrier ∧
        NullUniformityEqAleph1In (V.extend _ hG).carrier ∧
        ¬ PowerAleph1EqContinuumIn (V.extend _ hG).carrier ∧
        ¬ MillerGroupingIn (V.extend _ hG).carrier ∧ ¬ SmallHittingIn (V.extend _ hG).carrier := by
  obtain ⟨κ, hκ, hω, hcard, h2κ, hF, hc, H⟩ := exists_random_large V hp
  have h1κ : aleph1In V.carrier ∈ κ := hcard.1.isTransitive _ h2κ
    (mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In)
  refine ⟨κ, hκ, hω, hcard, h2κ, fun G hG ↦ ⟨(H G hG).1, ?_, ?_, (H G hG).2⟩⟩
  · exact randomPoset_cardinal_nullCoveringEqContinuumIn V hκ hω hcard
      (hcard.1.isTransitive _ h1κ omega_mem_aleph1In) hF hc hG
  · exact (randomPoset_existsSierpinskiSetIn V hκ hω (hcard.1.isTransitive _ h1κ)
      (hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hω) hG).nullUniformityEqAleph1In

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with no Souslin tree, `non(𝒩) = ℵ₁`,
`ℵ₂ < cov(𝒩) = 𝔠 < 2^ℵ₁` and the splitting diamond. Miller grouping and small hitting fail. -/
theorem realised_random_martin_power_splittingDiamond :
    ∃ N : CTM.{u}, (withoutTree true true true true false true false false).Holds N.carrier ∧
      ContinuumGtAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NullUniformityEqAleph1In N.carrier ∧ ¬ MillerGroupingIn N.carrier ∧
      ¬ SmallHittingIn N.carrier ∧ SplittingDiamondIn N.carrier := by
  obtain ⟨V, -, hc, -, -, -, hp, -, -, -, -, -, -, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{u}
  obtain ⟨κ, hκ, hω, hcard, h2, H⟩ := exists_random_large_nullCovering V (hc.power_iff.mpr hp)
  obtain ⟨G, hG, -⟩ := exists_generic V (randomPoset V.carrier κ hκ hω)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hgt, hNE, hNU, hpG, hMG, hSH⟩ := H G hG
  have h := randomPoset_martinProfile V hκ hcard.1 hω (hcard.1.isTransitive _ h2) hMA hG
  exact ⟨V.extend _ hG, (InvariantValues.of_randomMartin h).holds_withoutTree
    (fun hCH ↦ chIn_implies_not_continuumGtAleph2In hCH hgt) (iff_of_true rfl hpG)
    h.souslin h.qSet, hgt, hNE, hNU, hMG, hSH,
    randomPoset_splittingDiamondIn V hκ hω hcard (hcard.1.isTransitive _ h2
      (mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In)) hG⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with no Souslin tree, `non(𝒩) = ℵ₁`,
`ℵ₂ < cov(𝒩) = 𝔠 < 2^ℵ₁` and the splitting diamond. Miller grouping and small hitting fail. -/
theorem realised_random_keeping_power_splittingDiamond :
    ∃ N : CTM.{u}, (withoutTree true true false true false true false false).Holds N.carrier ∧
      ContinuumGtAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NullUniformityEqAleph1In N.carrier ∧ ¬ MillerGroupingIn N.carrier ∧
      ¬ SmallHittingIn N.carrier ∧ SplittingDiamondIn N.carrier := by
  obtain ⟨V, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, hc, hp⟩ := exists_ctm_keepingMartinAxiom.{u}
  obtain ⟨κ, hκ, hω, hcard, h2, H⟩ := exists_random_large_nullCovering V hp
  obtain ⟨G, hG, -⟩ := exists_generic V (randomPoset V.carrier κ hκ hω)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hgt, hNE, hNU, hpG, hMG, hSH⟩ := H G hG
  have h := randomPoset_keepingProfile V hκ hcard.1 hω (hcard.1.isTransitive _ h2) hB hinc hu hMA
    hb hC hG
  exact ⟨V.extend _ hG, (InvariantValues.of_randomKeeping h).holds_withoutTree
    (fun hCH ↦ chIn_implies_not_continuumGtAleph2In hCH hgt) (iff_of_true rfl hpG)
    h.souslin h.qSet, hgt, hNE, hNU, hMG, hSH,
    randomPoset_splittingDiamondIn V hκ hω hcard (hcard.1.isTransitive _ h2
      (mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In)) hG⟩

assert_standard_axioms randomPoset_splittingDiamondIn
assert_standard_axioms realised_random_splittingDiamond
assert_standard_axioms realised_random_power_splittingDiamond
assert_standard_axioms realised_random_cohen_splittingDiamond
assert_standard_axioms realised_random_cohen_power_splittingDiamond
assert_standard_axioms realised_random_bounding_splittingDiamond
assert_standard_axioms realised_random_bounding_power_splittingDiamond
assert_standard_axioms realised_random_martin_splittingDiamond
assert_standard_axioms realised_random_keeping_splittingDiamond
assert_standard_axioms realised_random_martin_power_splittingDiamond
assert_standard_axioms realised_random_keeping_power_splittingDiamond

end UniverseProfile

end TopologyByExample.Forcing
