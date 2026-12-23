/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.InternalForms.Splitting
public import TopologyByExample.Forcing.LargeMASplitting.Splitting
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.LargeMASplitting.Model
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Precaliber.MartinAxiom
import TopologyByExample.Forcing.SmallSplitting.CohenSplitting
import TopologyByExample.Forcing.SmallSplitting.DiagonalConsequences
import TopologyByExample.Forcing.SmallSplitting.Model
import TopologyByExample.Forcing.Universe.AllLargePower
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.RestrictedMartin.CoverValues
import TopologyByExample.Forcing.RestrictedMartin.PowerExtension
import all TopologyByExample.Forcing.Examples.LargeMAModel

/-!
# Large characteristics, `2^ℵ₁ > 𝔠`, a Souslin tree and a small splitting number

Take the ccc iteration over the constructible model which gives Martin's axiom at `ℵ₁`, `𝔰 = ℵ₂` and
`ℵ_ω ≤ 𝔠`. Before the iteration add many subsets of `ω₁` with countable conditions, and after it add
one Cohen real. The reals are those of the model without the additional subsets of `ω₁`, and
families of `ℵ₁` reals are covered by such families of that model. So `𝔰, 𝔟, cov(ℳ) > ℵ₁`,
`𝔰 ≤ ℵ₂` and `ℵ_ω ≤ 𝔠 < 2^ℵ₁`, and there is a Souslin tree.

* `exists_ctm_all_large_power_splitting`: the model.
* `exists_holds_all_large_power_splittingNumberSmall`: the profile of the model, with a splitting
  number smaller than the continuum and than `ℵ_ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CohenReal CccPrecaliber

/-- Some countable transitive model of ZFC with a Souslin tree satisfies `𝔰, 𝔟, cov(ℳ) > ℵ₁`,
`𝔰 ≤ ℵ₂` and `ℵ_ω ≤ 𝔠 < 2^ℵ₁`. -/
theorem exists_ctm_all_large_power_splitting : ∃ N : CTM.{u},
    ExistsBinarySouslinTreeIn N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
      ContinuumGeAlephOmegaIn N.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hB, hF, hH⟩ := lma_exists_bookkeeping_of_gch (M := M₀.carrier) hGCH
  let P := lmaIterPoset M₀.carrier book hB hF (lmaLambda M₀.carrier) (ZFSet.mem_insert _ _)
  have hP : HasCCC M₀.carrier P := lmaIter_hasCCC M₀ hB hF _ _
  obtain ⟨G, hG, r, hr, N, hN, hNω, hNp, hNT⟩ :=
    exists_powerExtension_souslinTree M₀ (gchIn_implies_chIn hGCH) P hP
  have hMA : MartinAxiomAleph1In (M₀.extend P hG).carrier :=
    lmaIter_satisfies_MA_aleph1 M₀ hB hF hH hG
  have hω : alephOmegaIn (M₀.extend P hG).carrier = alephOmegaIn M₀.carrier :=
    ccc_alephOmegaIn_eq M₀ P hP hG
  have hc : ContinuumGeAlephOmegaIn (M₀.extend P hG).carrier :=
    hasInjectionIn_trans alephOmegaIn_mem (subset_genericExtension P hG.one_mem lmaLambda_mem)
      (powersetIn_mem omega_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem fun x hx ↦
        isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda (hω ▸ hx))
      (lmaIter_adds_lambda_reals M₀ hB hF hH hG)
  have hS : ManySplitIn (M₀.extend P hG).carrier :=
    LargeMASplitting.manySplitIn M₀ hB hF hH hG
  have hD := (diagonalIn_of_not_existsCccComplexIn
    (martinAxiomAleph1In_iff_not_existsCccComplexIn.mp hMA)).extend _ hr
  have ht := hD.not_towerNumberEqAleph1In
  have hS' := (hS.extend _ hr).splittingNumberLeAleph2In
  have hsub : (M₀.extend P hG).carrier ⊆ ((M₀.extend P hG).extend _ hr).carrier :=
    subset_genericExtension _ hr.one_mem
  refine ⟨N, hNT, hNp, fun h ↦ ht ?_, fun h ↦ ht ?_,
    fun h ↦ hD.not_meagreCoveringEqAleph1In (hN.meagreCoveringEqAleph1In_iff.mp h),
    hN.splittingNumberLeAleph2In hS', ?_⟩
  · exact splittingNumberEqAleph1In_implies_towerNumberEqAleph1In
      (hN.splittingNumberEqAleph1In_iff.mp h)
  · exact boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
      (hN.boundingNumberEqAleph1In_iff.mp h)
  · obtain ⟨f, hf, hfi⟩ := hc
    have hp := powersetIn_mem (M := (M₀.extend P hG).carrier) omega_mem
    have hω' := alephOmegaIn_mem (M := (M₀.extend P hG).carrier)
    change HasInjectionIn _ (alephOmegaIn _) _
    rw [hNω, ccc_alephOmegaIn_eq _ _ realPoset_hasCCC hr]
    refine hasInjectionIn_trans (hN.subset (hsub hω')) (hN.subset (hsub hp))
      (powersetIn_mem omega_mem) ⟨f, hN.subset (hsub hf), hfi⟩
      (hasInjectionIn_of_subset (hN.subset (hsub hp)) fun x hx ↦ ?_)
    obtain ⟨h1, h2⟩ := (mem_powersetIn omega_mem).mp hx
    exact (mem_powersetIn omega_mem).mpr ⟨hN.subset (hsub h1), h2⟩

/-- **The profile in which `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁` and `2^ℵ₁ > 𝔠`, with a Souslin tree, is
consistent with a small splitting number.** -/
theorem exists_holds_all_large_power_splittingNumberSmall : ∃ N : CTM.{u},
    (UniverseProfile.withTree true false true true true true false false).Holds N.carrier ∧
      SplittingNumberSmallIn N.carrier := by
  obtain ⟨N, hT, hp, hs, hb, hcov, h2, hω⟩ := exists_ctm_all_large_power_splitting.{u}
  have hc := continuumGeAlephOmegaIn_implies_continuumGtAleph2In hω
  refine ⟨N, ?_, h2.splittingNumberSmallIn hc⟩
  have h0 : ¬ CHIn N.carrier := fun h ↦ hc (hasInjectionIn_trans (powersetIn_mem omega_mem)
    aleph1In_mem aleph2In_mem h (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)))
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hQ : ¬ ExistsQSetIn N.carrier := fun h ↦ hp h.powerAleph1EqContinuumIn
  have ht : TowerNumberEqAleph1In N.carrier := by
    by_contra ht
    exact hQ (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  have hcell : (UniverseProfile.withTree true false true true true true false false).Cell
      N.carrier := by
    constructor <;> simp [UniverseProfile.withTree, *]
  exact hcell.holds hT hQ ht rfl rfl rfl rfl

end TopologyByExample.Forcing
