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
public import TopologyByExample.Forcing.PartitionForcing.Different.Model
import all TopologyByExample.Forcing.PartitionForcing.Different.Model
public import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ConvergenceRows.PartitionCoding

/-!
# Random readings without a partition into `ℵ₁` closed sets

Iterate over a model of the generalised continuum hypothesis with countable support the forcings
which add points outside given families of closed sets, and the forcing with wide trees. In
the last model point-countable families of closed sets omit points, `𝔡 = ℵ₁`, `𝔠 = ℵ₂` and
`2 ^ ℵ₂ = ℵ₃`. After adding `ℵ₃` random reals there are random readings below the continuum
`𝔠 = ℵ₃`. The extension has no uncountable `Q`-set and no partition of Cantor space into `ℵ₁`
closed sets, it keeps `𝔡 = ℵ₁`, and the Souslin trees of the first model remain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing ProperIteration

/-- After a proper iteration of length `ω₂` with the `ℵ₂` chain condition and small conditions over
a model of the generalised continuum hypothesis, `2 ^ ℵ₂ = ℵ₃`. -/
theorem powerset_aleph2_le_of_small {M : CTM.{u}} (hGCH : GCHIn M.carrier)
    (P : ForcingPoset M.carrier) (hprop : IsProperIn M.carrier P) (hcc : HasAleph2CC M.carrier P)
    (hP : P.P ⊆ Small M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    HasInjectionIn (M.extend P hG).carrier
      (powersetIn (M.extend P hG).carrier (aleph2In (M.extend P hG).carrier))
      (aleph3In (M.extend P hG).carrier) := by
  have e2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P hprop hcc hG 2
  have e3 : aleph3In (M.extend P hG).carrier = aleph3In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P hprop hcc hG 3
  have hs := subset_genericExtension P hG.one_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have hA := antichainsIn_mem P
  have hcard : HasInjectionIn M.carrier P.P (aleph2In M.carrier) :=
    hasInjectionIn_trans P.P_mem small_mem h2 (hasInjectionIn_of_subset P.P_mem hP)
      (small_card hGCH)
  have hAnt : HasInjectionIn M.carrier (antichainsIn M.carrier P) (aleph2In M.carrier) :=
    hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH hA P.P_mem hcard
      (fun A hA ↦ let ⟨hAM, hAA⟩ := (mem_antichainsIn P).mp hA
        (mem_powersetIn P.P_mem).mpr ⟨hAM, hAA.1⟩)
      fun A hA ↦ let ⟨hAM, hAA⟩ := (mem_antichainsIn P).mp hA; hcc A hAM hAA
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans (funsIn_mem h2 hA) (funsIn_mem h2 h2) aleph3In_mem
    (hasInjectionIn_funsIn_of_codomain h2 hA h2 hAnt)
    (hasInjectionIn_funsIn_aleph2_aleph2_of_gch hGCH)
  rw [e2, e3]
  exact hasInjectionIn_trans (powersetIn_mem (hs h2)) (hs (funsIn_mem h2 hA)) (hs aleph3In_mem)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h2) ⟨f, hs hf, hfi⟩

/-- A model with a Souslin tree in which point-countable families of closed sets omit points, with
`𝔡 = ℵ₁ < non(ℳ)`, `𝔠 = ℵ₂` and `2 ^ ℵ₂ = ℵ₃`. -/
theorem exists_successorBase_avoiding : ∃ V : CTM.{u}, SuccessorBase V.carrier ∧
    ExistsBinarySouslinTreeIn V.carrier ∧ Avoiding V.carrier ∧
      DominatingNumberEqAleph1In V.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (Different.mixed hb) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨-, hs, ha, hc, -, hd, -⟩ := Different.mixed_spec hb hGCH hbf hbs hG
  have hCH := gchIn_implies_chIn hGCH
  have hAll := Different.allPic_mixed hb
  exact ⟨M.extend _ hG, ⟨hc, powerset_aleph2_le_of_small hGCH _
    (hAll.isProper_stage (ZFSet.mem_insert _ _)) (hAll.aleph2CC hCH)
      (Different.small_mixed hb hCH) hG⟩,
    ⟨W, subset_genericExtension _ hG.one_mem hW, hs W hW hWT⟩, ha, hd⟩

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)`, with a Souslin tree and without a partition of Cantor space
into `ℵ₁` closed sets, `cov(𝒩) = 𝔠 = ℵ₃ = 2^ℵ₂` and random readings below the continuum. -/
theorem realised_random_avoiding_readings :
    ∃ N : CTM.{u}, (withTree false true false false false true false false).Holds N.carrier ∧
      SuccessorProfile N.carrier := by
  obtain ⟨V, h, ⟨T, hTV, hTS⟩, ha, hd⟩ := exists_successorBase_avoiding.{u}
  obtain ⟨G, hG, hN⟩ := h.exists_generic
  have h3 := aleph3In_mem (M := V.carrier)
  have hs3 := aleph2In_subset_aleph3In V.carrier
  have h13 := (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In).trans hs3
  have hω : ZFSet.omega ⊆ aleph3In V.carrier := omega_subset_alephNatIn 3
  have hprod := hasInjectionIn_infinite_ord_prod_omega h3 (isCardinalIn_alephNatIn 3).1 hω
  have hS := randomPoset_existsSierpinskiSetIn V h3 hω h13 hprod hG
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hQ := randomPoset_not_existsQSetIn V h3 hω h13 hG
  have hcell : (withTree false true false false false true false false).Cell
      (V.extend _ hG).carrier := by
    have h0N := hN.not_chIn
    have hpN := hN.powerAleph1
    have hsN := existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hS
    have hbN := (randomPoset_boundingNumberEqAleph1In_iff V _ _ hG).mpr hb
    have hdN := (randomPoset_dominatingNumberEqAleph1In_iff V _ _ hG).mpr hd
    have hcN := existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hS
    have hnN := randomPoset_not_meagreUniformityEqAleph1In V h3 hω hs3 hprod hG
    have hBN := randomPoset_not_borelIn V _ _ hG (not_borelIn_of_boundingNumberEqAleph1In hb)
    have hP := ha.not_closedPartitionIn_of_measureRep (randomMeasureRep h3 hω) hG
      (ccc_aleph1In_eq V _ (randomPoset_hasCCC _ _) hG)
    constructor <;> simp [withTree, *]
  exact ⟨_, hcell.holds ⟨T, subset_genericExtension _ hG.one_mem hTV,
    randomPoset_preserves_binarySouslinTree V h3 hω hG hTV hTS⟩ hQ (tower hQ) rfl rfl rfl rfl, hN⟩

end UniverseProfile

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.UniverseProfile.realised_random_avoiding_readings
