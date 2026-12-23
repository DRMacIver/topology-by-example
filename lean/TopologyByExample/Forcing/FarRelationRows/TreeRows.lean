/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.AtStages
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.PartitionTight.Sacks
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.FarRelationRows.TreePosets

/-!
# Free sequences with Miller reals and with Sacks reals

* `exists_miller_freeSequences`: with Miller forcing we get `𝔡 > ℵ₁` and `cov(ℳ) = ℵ₁`.
* `exists_sacks_freeSequences`: with Sacks forcing we get a partition of Cantor space into `ℵ₁`
  closed sets, and so `𝔡 = ℵ₁`.

In both models every splitting relation of being far has a free sequence of length `ω₁`, every
increasing `ω₁`-tower has two classes of steps which no set separates, there are no Souslin trees
and no uncountable `Q`-sets, `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔰 = 𝔟 = non(ℳ) = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect NamedOrder ProperPreservation

/-! ### Copies -/

/-- All copies of Miller forcing are row preserving. -/
theorem copiesHave_miller {N : CTM.{u}} : CopiesHave
    (fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) N (millerPoset N.carrier) := fun _ _ C ↦
  C.indexedRowPreserving (inSubmodels_miller C)
    (IndexedRows.rowPreserving_of_meetsTraces RowHitting.meetsTraces_miller)

/-- All copies of Sacks forcing are row preserving. -/
theorem copiesHave_sacks {N : CTM.{u}} : CopiesHave
    (fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) N (sacksPoset N.carrier) := fun _ _ C ↦
  C.indexedRowPreserving (inSubmodels_sacks C)
    (IndexedRows.rowPreserving_of_meetsTraces PartitionTight.meetsTraces_sacks)

private theorem passesToCopies_addsUnbounded : PassesToCopies.{u} AddsUnbounded := by
  intro N R Q π C h H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  obtain ⟨f, hf, h⟩ := h H' hH'
  obtain ⟨h1, h2⟩ := mem_omegaFunsIn.mp hf
  exact ⟨f, mem_omegaFunsIn.mpr ⟨he ▸ h1, h2⟩, h⟩

private theorem finSeqs_small {V : Set ZFSet.{u}} [TransitiveModel V] :
    finSeqs ZFSet.omega ∈ PartitionForcing.Small V :=
  finSeqs_mem_heredCardLtIn aleph2In_mem PartitionForcing.aleph2_regular
    PartitionForcing.omega_mem_aleph2 PartitionForcing.omega_small

private theorem miller_small {V : Set ZFSet.{u}} [TransitiveModel V] :
    (millerPoset V).P ⊆ PartitionForcing.Small V := fun _ hT ↦
  subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In (mem_millerP.mp hT).1
    finSeqs_small (mem_millerP.mp hT).2.1

private theorem sacks_small {V : Set ZFSet.{u}} [TransitiveModel V] :
    (sacksPoset V).P ⊆ PartitionForcing.Small V := fun _ hT ↦
  subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In (mem_sacksP.mp hT).1
    finSeqs_small fun _ h ↦ rndBinSeqs_subset_finSeqs ((mem_sacksP.mp hT).2.1 h)

private theorem exists_ground (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier)) :
    ∃ (M : CTM.{u}) (B : Book M) (G : Set ZFSet.{u}),
      GCHIn M.carrier ∧ IsGeneric (full (withFree B (withTree B (A M)))) G := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  obtain ⟨B⟩ := exists_book M hD
  obtain ⟨G, hG, -⟩ := exists_generic M (full (withFree B (withTree B (A M))))
    (ForcingPoset.one_mem_P _)
  exact ⟨M, B, G, gchIn_of_satisfies_axL hL, hG⟩

/-! ### The two models -/

/-- **Free sequences, Miller reals, no Souslin trees and no `Q`-sets.** There is a model with the
profile of the Miller model without Souslin trees, in which `2^ℵ₁ = 𝔠 = ℵ₂`, every splitting
relation of being far has a free sequence of length `ω₁`, and every increasing `ω₁`-tower has two
classes of steps which no set separates. -/
theorem exists_miller_freeSequences : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        UnseparatedStepsIn N.carrier := by
  obtain ⟨M, B, G, hGCH, hG⟩ := exists_ground millerIterSpec
  have hCH := gchIn_implies_chIn hGCH
  have hA : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  have hs : Supplies (millerIterSpec M) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
    supplies_miller.mono fun _ _ h ↦ h ▸ miller_small
  exact ⟨_, freeSequences_profile B hGCH hA hs (supplies_miller.mono fun _ _ h ↦
    h ▸ addsReal_miller _) (supplies_miller.mono fun _ _ h ↦ h ▸ copiesHave_miller) hG fun hn ↦
      .of_miller hn (meagreCoveringEqAleph1In_withTree B hCH hA supplies_miller_hasLaverProperty hG)
        ((allPic_withFree B (supplies_withTree_isPicIn (B := B) hA)).not_dominating hCH hG
          (cofinally_withTree hA hGCH hs supplies_miller_addsUnbounded
            passesToCopies_addsUnbounded))⟩

/-- **Free sequences, Sacks reals, no Souslin trees and no `Q`-sets.** There is a model with the
profile of the Sacks model without Souslin trees, in which `2^ℵ₁ = 𝔠 = ℵ₂`, Cantor space has a
partition into `ℵ₁` closed sets, every splitting relation of being far has a free sequence of length
`ω₁`, and every increasing `ω₁`-tower has two classes of steps which no set separates. -/
theorem exists_sacks_freeSequences : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        UnseparatedStepsIn N.carrier := by
  obtain ⟨M, B, G, hGCH, hG⟩ := exists_ground sacksIterSpec
  have hCH := gchIn_implies_chIn hGCH
  have hA : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  obtain ⟨C, D, A, e, X, hL⟩ := PartitionQSet.exists_lines hCH
  exact ⟨_, freeSequences_profile B hGCH hA (supplies_sacks.mono fun _ _ h ↦ h ▸ sacks_small)
    (supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _)
    (supplies_sacks.mono fun _ _ h ↦ h ▸ copiesHave_sacks) hG fun hn ↦
      .of_sacks hn (closedPartitionIn_withTree B hA hL (supplies_sacks.mono fun N _ hQ ↦
        hQ ▸ fun _ _ E ↦ E.preservesLines (inSubmodels_sacks E) sacksPoset_isProper
          (PartitionTight.preservesLines_sacksPoset fun θ N' hN hX ↦
            (hL.params N.carrier θ N' hN hX).2.2)) hG)⟩

end TopologyByExample.Forcing.FarRelationRows
