/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.SmallHitting
public import TopologyByExample.Forcing.MillerModels.CollapseModels
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.JointProfiles.RandomCohen
import TopologyByExample.Forcing.MillerModels.SplittingGrouping
import TopologyByExample.Forcing.SplittingCompacta.Iteration
import TopologyByExample.Forcing.SplittingCompacta.RandomOver
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.RandomSouslin.StrongLimit
import TopologyByExample.Forcing.SplittingCompacta.Random
import TopologyByExample.Forcing.MillerModels.DifferentApproximation
import TopologyByExample.Forcing.MillerModels.RandomDifferent
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.RandomSouslin.Models

/-!
# Universe profiles of random models without the principles of Miller and Laver type

Miller grouping, Miller approximation and the small hitting principle fail in the models obtained
by adding `ℵ₂` random reals, or random reals with finite supports, together with the full profile
and `𝔠 = ℵ₂`. A last step which forces with a Souslin tree or collapses the power set of `ω₁` does
not change this. After adding `κ > ℵ₂` random reals Miller grouping and small hitting fail.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Forcing.SplittingCompacta

/-- Miller grouping, Miller approximation and the small hitting principle fail in the model. -/
structure NoMillerPrinciplesIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop where
  /-- Miller grouping fails. -/
  grouping : ¬ MillerGroupingIn M
  /-- Miller approximation fails. -/
  approximation : ¬ MillerApproximationIn M
  /-- The small hitting principle fails. -/
  hitting : ¬ SmallHittingIn M

private theorem noMillerPrinciplesIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (hc : ContinuumEqAleph2In M) (hs : SupportedSplittingIn M) (h : EventuallyDifferentIn M) :
    NoMillerPrinciplesIn M :=
  ⟨hs.not_millerGroupingIn, h.not_millerApproximationIn hc, h.not_smallHittingIn⟩

/-- The failure of the principles is kept by the last step. -/
theorem LastStep.noMillerPrinciplesIn {W N : CTM.{u}} (h : LastStep W N)
    (hc : ContinuumEqAleph2In W.carrier) (hW : NoMillerPrinciplesIn W.carrier) :
    NoMillerPrinciplesIn N.carrier :=
  ⟨mt (h.millerGroupingIn_iff hc).mp hW.grouping,
    mt (h.millerApproximationIn_iff hc).mp hW.approximation,
    mt (h.smallHittingIn_iff hc).mp hW.hitting⟩

/-- The principles fail after adding `ℵ₂` random reals, if `𝔠 = ℵ₂` in the extension. -/
theorem randomPoset_aleph2_noMillerPrinciplesIn (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier (aleph2In M.carrier) aleph2In_mem
      (omega_subset_alephNatIn 2)) G) (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    NoMillerPrinciplesIn (M.extend _ hG).carrier :=
  Forcing.noMillerPrinciplesIn hc (randomPoset_aleph2_supportedSplittingIn M hG hc)
    (randomPoset_aleph2_eventuallyDifferentIn M hG)

namespace UniverseProfile

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree and `𝔠 = ℵ₂`, without the principles. The parameter says
whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_not_principles (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier := by
  obtain ⟨M, G, hG, N, -, hR, hN, h⟩ := exists_random_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum, hN.noMillerPrinciplesIn hR.continuum
    (randomPoset_aleph2_noMillerPrinciplesIn M hG hR.continuum)⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree and `𝔠 = ℵ₂`, without the
principles. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_cohen_not_principles (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier := by
  obtain ⟨M, G, hG, H, hH, N, -, -, hR, hN, h⟩ := exists_random_cohen_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum, hN.noMillerPrinciplesIn hR.continuum
    (randomPoset_aleph2_noMillerPrinciplesIn _ hH hR.continuum)⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, without Borel's conjecture, with a Souslin tree and `𝔠 = ℵ₂`, without
the principles. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_bounding_not_principles (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier := by
  obtain ⟨V, G, hG, N, -, -, -, hR, hN, h⟩ := exists_random_bounding_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum, hN.noMillerPrinciplesIn hR.continuum
    (randomPoset_aleph2_noMillerPrinciplesIn V hG hR.continuum)⟩

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with a Souslin tree and `𝔠 = ℵ₂`, without the
principles. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_fsRandom_not_principles (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier := by
  obtain ⟨M, b, i, hb, G, hG, N, -, hc, hN, h⟩ := exists_fsRandom_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.noMillerPrinciplesIn hc
    (Forcing.noMillerPrinciplesIn hc (RandomEscape.fsRandom_supportedSplittingIn hb hG hc)
      (fsRandom_eventuallyDifferentIn hb hG))⟩

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`, without the principles. -/
theorem realised_random_not_principles :
    ∃ N : CTM.{u}, (withTree false true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier :=
  exists_random_not_principles false

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`, without the principles. -/
theorem realised_random_power_not_principles :
    ∃ N : CTM.{u}, (withTree true true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier :=
  exists_random_not_principles true

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`, without
the principles. -/
theorem realised_random_cohen_not_principles :
    ∃ N : CTM.{u}, (withTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier :=
  exists_random_cohen_not_principles false

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`, without
the principles. -/
theorem realised_random_cohen_power_not_principles :
    ∃ N : CTM.{u}, (withTree true true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier :=
  exists_random_cohen_not_principles true

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, without Borel's conjecture, with a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`,
without the principles. -/
theorem realised_random_bounding_not_principles :
    ∃ N : CTM.{u}, (withTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier :=
  exists_random_bounding_not_principles false

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, without Borel's conjecture, with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`,
without the principles. -/
theorem realised_random_bounding_power_not_principles :
    ∃ N : CTM.{u}, (withTree true true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier :=
  exists_random_bounding_not_principles true

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`, without the
principles. -/
theorem realised_fsRandom_not_principles :
    ∃ N : CTM.{u}, (withTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier :=
  exists_fsRandom_not_principles false

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`, without the
principles. -/
theorem realised_fsRandom_power_not_principles :
    ∃ N : CTM.{u}, (withTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier :=
  exists_fsRandom_not_principles true

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with no Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`, without the principles. -/
theorem realised_random_martin_not_principles :
    ∃ N : CTM.{u}, (withoutTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier := by
  obtain ⟨V, G, hG, -, -, hc, h⟩ := exists_random_martin.{u}
  exact ⟨_, h, hc, randomPoset_aleph2_noMillerPrinciplesIn V hG hc⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with no Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`, without
the principles. -/
theorem realised_random_keeping_not_principles :
    ∃ N : CTM.{u}, (withoutTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoMillerPrinciplesIn N.carrier := by
  obtain ⟨V, G, hG, -, -, -, -, hc, h⟩ := exists_random_keeping.{u}
  exact ⟨_, h, hc, randomPoset_aleph2_noMillerPrinciplesIn V hG hc⟩

/-- Over a model of `2^ℵ₁ ≤ ℵ₂` there is a cardinal `κ > ℵ₂` with `κ ^ ω = κ` and `𝔠 ≤ κ` such that
adding `κ` random reals gives a model of `ℵ₂ < 𝔠 < 2^ℵ₁` without Miller grouping and small
hitting. -/
theorem exists_random_large (V : CTM.{u}) (hp : HasInjectionIn V.carrier
    (powersetIn V.carrier (aleph1In V.carrier)) (aleph2In V.carrier)) :
    ∃ (κ : ZFSet.{u}) (hκ : κ ∈ V.carrier) (hω : ZFSet.omega ⊆ κ),
      IsCardinalIn V.carrier κ ∧ aleph2In V.carrier ∈ κ ∧
      HasInjectionIn V.carrier (funsIn V.carrier ZFSet.omega κ) κ ∧
      HasInjectionIn V.carrier (powersetIn V.carrier ZFSet.omega) κ ∧
      ∀ G (hG : IsGeneric (randomPoset V.carrier κ hκ hω) G),
        ContinuumGtAleph2In (V.extend _ hG).carrier ∧
        ¬ PowerAleph1EqContinuumIn (V.extend _ hG).carrier ∧
        ¬ MillerGroupingIn (V.extend _ hG).carrier ∧ ¬ SmallHittingIn (V.extend _ hG).carrier := by
  obtain ⟨κ, hκ, hcard, h2, hF, hc, t, ht, htf, htd, htc, hts⟩ := exists_strong_limit V.carrier
  have hω : ZFSet.omega ⊆ κ := fun _ h ↦ h2 (omega_subset_alephNatIn 2 h)
  have hκω := hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hω
  have h2κ : aleph2In V.carrier ∈ κ := by
    refine (ZFSet.IsOrdinal.subset_iff_eq_or_mem isOrdinal_aleph2In hcard.1).mp h2 |>.resolve_left
      fun h ↦ ?_
    have hshort : IsShortUnionIn V.carrier (aleph1In V.carrier) κ t := by
      refine ⟨htf, htd, htc, fun ξ θ h ↦ ?_⟩
      obtain ⟨θ', hθ', hcθ, hθθ, hsub⟩ := hts ξ θ h
      exact ⟨fun x hx ↦ hsub (hcθ.1.isTransitive _ hθθ hx), fun hi ↦ hcθ.2 θ hθθ
        (hasInjectionIn_trans hθ' hκ (trans hθ' hθθ) (hasInjectionIn_of_subset hθ' hsub) hi)⟩
    subst h
    exact hshort.not_hasInjectionIn_funsIn aleph1In_mem hκ ht
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp)
  refine ⟨κ, hκ, hω, hcard, h2κ, hF, hc, fun G hG ↦
    ⟨fun h ↦ ?_, not_power_of_short_union V hκ hcard hω hF hc ht htf htd htc hts hG,
      (randomPoset_cardinal_supportedSplittingIn V hκ hcard h2 hω hF hc hG).not_millerGroupingIn,
      (randomPoset_eventuallyDifferentIn V hκ hω h2 hκω hG).not_smallHittingIn⟩⟩
  have hccc : HasCCC V.carrier (randomPoset V.carrier κ hκ hω) := randomPoset_hasCCC hκ hω
  refine (ccc_preserves_cardinals V _ hccc hG hκ hcard).2 _ h2κ ?_
  rw [← ccc_aleph2In_eq V _ hccc hG]
  exact hasInjectionIn_trans (subset_genericExtension _ hG.one_mem hκ) (powersetIn_mem omega_mem)
    aleph2In_mem (randomPoset_adds_kappa_reals V hκ hω hκω hG) h

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with no Souslin tree and `ℵ₂ < 𝔠 < 2^ℵ₁`. Miller grouping and small
hitting fail. -/
theorem realised_random_martin_power_not_principles :
    ∃ N : CTM.{u}, (withoutTree true true true true false true false false).Holds N.carrier ∧
      ContinuumGtAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier ∧
      ¬ SmallHittingIn N.carrier := by
  obtain ⟨V, -, hc, -, -, -, hp, -, -, -, -, -, -, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{u}
  obtain ⟨κ, hκ, hω, hcard, h2, -, -, H⟩ := exists_random_large V (hc.power_iff.mpr hp)
  obtain ⟨G, hG, -⟩ := exists_generic V (randomPoset V.carrier κ hκ hω)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hgt, hpG, hMG, hSH⟩ := H G hG
  have h := randomPoset_martinProfile V hκ hcard.1 hω (hcard.1.isTransitive _ h2) hMA hG
  exact ⟨V.extend _ hG, (InvariantValues.of_randomMartin h).holds_withoutTree
    (fun hCH ↦ chIn_implies_not_continuumGtAleph2In hCH hgt) (iff_of_true rfl hpG)
    h.souslin h.qSet, hgt, hMG, hSH⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with no Souslin tree and `ℵ₂ < 𝔠 < 2^ℵ₁`. Miller
grouping and small hitting fail. -/
theorem realised_random_keeping_power_not_principles :
    ∃ N : CTM.{u}, (withoutTree true true false true false true false false).Holds N.carrier ∧
      ContinuumGtAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier ∧
      ¬ SmallHittingIn N.carrier := by
  obtain ⟨V, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, hc, hp⟩ := exists_ctm_keepingMartinAxiom.{u}
  obtain ⟨κ, hκ, hω, hcard, h2, -, -, H⟩ := exists_random_large V hp
  obtain ⟨G, hG, -⟩ := exists_generic V (randomPoset V.carrier κ hκ hω)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hgt, hpG, hMG, hSH⟩ := H G hG
  have h := randomPoset_keepingProfile V hκ hcard.1 hω (hcard.1.isTransitive _ h2) hB hinc hu hMA
    hb hC hG
  exact ⟨V.extend _ hG, (InvariantValues.of_randomKeeping h).holds_withoutTree
    (fun hCH ↦ chIn_implies_not_continuumGtAleph2In hCH hgt) (iff_of_true rfl hpG)
    h.souslin h.qSet, hgt, hMG, hSH⟩

end UniverseProfile

end TopologyByExample.Forcing
