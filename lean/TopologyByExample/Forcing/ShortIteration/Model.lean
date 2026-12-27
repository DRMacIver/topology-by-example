/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargePower.Models
public import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Examples.SigmaCentredPart1
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionTight.Sacks
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# A partition of Cantor space into `ℵ₁` closed sets

Over a ground model of Jensen's diamond principle, the iteration of Sacks forcing of
length `ω₂` gives a model with `𝔠 = ℵ₂` in which Cantor space is a disjoint union of `ℵ₁` nonempty
closed sets. The dominating number and the uniformity of the meagre ideal are `ℵ₁` there, and
Souslin trees from the ground model survive. Depending on the ground model, `2^ℵ₁` is equal to `𝔠`
or larger.

The closed sets are constructed in the ground model from the continuum hypothesis, in such a way
that Sacks forcing and its countable support iterations add no point outside them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionTight

/-- Over a model of the diamond principle, iterated Sacks forcing gives a partition of Cantor space
into `ℵ₁` closed sets. -/
theorem sacksIter_closedPartitionIn (M : CTM.{u}) (hD : DiamondIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) :
    ClosedPartitionIn (M.extend (sacksIterPoset M) hG).carrier := by
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines (diamondIn_implies_chIn hD)
  exact h.closedPartitionIn (S := sacksIterSpec M) (sacksIterSpec_allProper M) (supplies_sacks.mono
    fun N _ hQ ↦ hQ ▸ preservesLines_sacksPoset
      fun θ N' hN hX ↦ (h.params N.carrier θ N' hN hX).2.2).stage hG

/-- The values of cardinal invariants after iterating Sacks forcing over a model of the
diamond principle, with the partition into closed sets and the preservation of Souslin trees. -/
theorem sacksIter_closedPartition_profile (M : CTM.{u}) (hD : DiamondIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    M.carrier ⊆ (M.extend (sacksIterPoset M) hG).carrier ∧
      aleph1In (M.extend (sacksIterPoset M) hG).carrier = aleph1In M.carrier ∧
      ContinuumEqAleph2In (M.extend (sacksIterPoset M) hG).carrier ∧
      DominatingNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier ∧
      MeagreUniformityEqAleph1In (M.extend (sacksIterPoset M) hG).carrier ∧
      ClosedPartitionIn (M.extend (sacksIterPoset M) hG).carrier ∧
      ∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W →
        IsBinarySouslinTreeIn (M.extend (sacksIterPoset M) hG).carrier W := by
  have hCH := diamondIn_implies_chIn hD
  exact ⟨subset_genericExtension _ hG.one_mem,
    csIter_alephNatIn_eq _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG 1,
    ⟨sacksIter_aleph2_injects_powerset_omega M hCH hG,
      csIter_continuum_le _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG⟩,
    sacksIter_dominatingNumberEqAleph1In M hCH hG, sacksIter_meagreUniformityEqAleph1In M hCH hG,
    sacksIter_closedPartitionIn M hD hG,
    fun _ hW hWT ↦ sacksIter_preserves_binarySouslinTree M hW hWT hG⟩

/-- A model with a partition of Cantor space into `ℵ₁` closed sets, a pair of Souslin trees with ccc
product, and `𝔡 = non(ℳ) = ℵ₁ < 𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_closedPartition_souslinPair :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ ClosedPartitionIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨W, hW, hWT, hN⟩ := diamondIn_exists_souslinPair_code hD
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  obtain ⟨hs, h1, hc, hd, hu, hp, ht⟩ := sacksIter_closedPartition_profile M hD hG
  exact ⟨M.extend _ hG, hN _ hs h1 (ht W hW hWT), hc,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (sacksIter_cardinal_upper_bounds M hGCH hG).1 hc.1, hd, hu, hp⟩

/-- A model with a partition of Cantor space into `ℵ₁` closed sets, a pair of Souslin trees with ccc
product, and `𝔡 = non(ℳ) = ℵ₁ < 𝔠 = ℵ₂ < 2^ℵ₁`. -/
theorem exists_ctm_closedPartition_large_power :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier ∧
      ClosedPartitionIn N.carrier := by
  obtain ⟨M, hCH, -, -, -, hge, -, -, -, -, hD, -⟩ := exists_ctm_model5a_full.{u}
  obtain ⟨W, hW, hWT, hN⟩ := diamondIn_exists_souslinPair_code hD
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  obtain ⟨hs, h1, hc, hd, hu, hp, ht⟩ := sacksIter_closedPartition_profile M hD hG
  have hP := powersetIn_mem (M := M.carrier) omega_mem
  have hκ := aleph1In_mem (M := M.carrier)
  have hno : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier) := fun h ↦ by
    refine not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := M.carrier)) ?_
    exact hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem aleph2In_mem
      (hasInjectionIn_of_subset aleph3In_mem (alephNatIn_subset_alephOmegaIn 3))
      (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem hP) aleph2In_mem hge
        (hasInjectionIn_trans (powersetIn_mem hP) (powersetIn_mem hκ) aleph2In_mem
          (hasInjectionIn_powersetIn_of_hasInjectionIn hP hκ hCH) h))
  have hWN := ht W hW hWT
  exact ⟨M.extend _ hG, hN _ hs h1 hWN, ⟨W, hs hW, hWN⟩, hc,
    not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG) hc.2 hno, hd, hu, hp⟩

end TopologyByExample.Forcing
