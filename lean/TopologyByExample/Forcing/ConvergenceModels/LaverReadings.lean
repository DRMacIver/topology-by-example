/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.ColumnModels.RandomContinuumRows
import all TopologyByExample.Forcing.ColumnModels.RandomContinuumRows
import all TopologyByExample.Forcing.JointProfiles.RandomCohen
import all TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.SouslinExtension.Models
import all TopologyByExample.Forcing.RandomExtension.Model
import all TopologyByExample.Forcing.RandomSouslin.Models
import all TopologyByExample.Forcing.RandomSouslin.Bounding.Models
public import TopologyByExample.Forcing.LaverHitting.Model
public import TopologyByExample.Forcing.RandomSouslin.Random
public import TopologyByExample.Forcing.RandomBorel.HitIteration
import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.RandomBorel.RandomBorel

/-!
# Random readings with Borel's conjecture

Add `ℵ₃` random reals to the Laver model over a model of the generalised continuum hypothesis with a
Souslin tree. In the Laver model `𝔠 = ℵ₂`, `2 ^ ℵ₂ = ℵ₃` and `𝔟 > ℵ₁`, and sparse hit relations are
avoided. So in the extension there are random readings below the continuum `𝔠 = ℵ₃`, Borel's
conjecture holds and `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`. There is a Souslin tree and no uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The Laver model over a model of the generalised continuum hypothesis with a Souslin tree:
`𝔠 = ℵ₂`, `2 ^ ℵ₂ = ℵ₃`, `𝔟 > ℵ₁`, sparse hit relations are avoided and there is a Souslin tree. -/
theorem exists_successorBase_laver : ∃ V : CTM.{u}, SuccessorBase V.carrier ∧
    ExistsBinarySouslinTreeIn V.carrier ∧ LaverHits.HitAvoidanceIn V.carrier ∧
    ¬ BoundingNumberEqAleph1In V.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  obtain ⟨-, h0, h2⟩ := laverIter_cardinal_upper_bounds M hGCH hG
  exact ⟨M.extend _ hG, ⟨⟨laverIter_aleph2_injects_powerset_omega M hCH hG, h0⟩, h2⟩,
    ⟨W, subset_genericExtension _ hG.one_mem hW,
      laverIter_preserves_binarySouslinTree M hW hWT hG⟩,
    LaverHits.hitAvoidanceIn_laver hCH hG, not_boundingNumberEqAleph1In_laver M hCH hG⟩

namespace UniverseProfile

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with a Souslin tree, `cov(𝒩) = 𝔠 = ℵ₃ = 2^ℵ₂`
and random readings below the continuum. -/
theorem realised_random_laver_readings :
    ∃ N : CTM.{u}, (withTree false true true true false true true false).Holds N.carrier ∧
      SuccessorProfile N.carrier := by
  obtain ⟨V, h, ⟨T, hTV, hTS⟩, hA, hb⟩ := exists_successorBase_laver.{u}
  obtain ⟨G, hG, hN⟩ := h.exists_generic
  have h3 := aleph3In_mem (M := V.carrier)
  have hs3 := aleph2In_subset_aleph3In V.carrier
  have h13 := (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In).trans hs3
  have hω : ZFSet.omega ⊆ aleph3In V.carrier := omega_subset_alephNatIn 3
  have hprod := hasInjectionIn_infinite_ord_prod_omega h3 (isCardinalIn_alephNatIn 3).1 hω
  have hS := randomPoset_existsSierpinskiSetIn V h3 hω h13 hprod hG
  have hQ := randomPoset_not_existsQSetIn V h3 hω h13 hG
  have hcell : (withTree false true true true false true true false).Cell
      (V.extend _ hG).carrier := by
    have h0N := hN.not_chIn
    have hpN := hN.powerAleph1
    have hsN := existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hS
    have hbN := mt (randomPoset_boundingNumberEqAleph1In_iff V _ _ hG).mp hb
    have hdN := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbN
    have hcN := existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hS
    have hnN := randomPoset_not_meagreUniformityEqAleph1In V h3 hω hs3 hprod hG
    have hBN := RandomTable.borelIn_randomPoset hA hb hG
    have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdN
    constructor <;> simp [withTree, *]
  exact ⟨_, hcell.holds ⟨T, subset_genericExtension _ hG.one_mem hTV,
    randomPoset_preserves_binarySouslinTree V h3 hω hG hTV hTS⟩ hQ (tower hQ) rfl rfl rfl rfl, hN⟩

end UniverseProfile

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.UniverseProfile.realised_random_laver_readings
