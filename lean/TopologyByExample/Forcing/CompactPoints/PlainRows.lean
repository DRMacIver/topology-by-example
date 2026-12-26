/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
public import TopologyByExample.Forcing.CompactPoints.Internal
public import TopologyByExample.Forcing.CompactPoints.Stages
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.PartitionTight.Sacks
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.Forcing.CompactPoints.ModelPoints
import TopologyByExample.Forcing.FarRelationRows.TreeRows
import TopologyByExample.Forcing.FarRelationRows.TreePosets

/-!
# Sequentially compact families without `Q`-sets

There are models without Souslin trees and uncountable `Q`-sets, with `𝔠 = 2^ℵ₁ = ℵ₂` and
`𝔰 = 𝔟 = non(ℳ) = ℵ₁`, in which every splitting relation of being far has a free sequence of length
`ω₁`, a sequentially compact family of points contains the points of all ultrafilters unless the
relation of being far has a free sequence of length `ω₁`, and every increasing `ω₁`-tower has two
classes of steps which no set separates.

* `points_profile`: a general theorem for row preserving iterands.
* `exists_cohen_points`: with Cohen forcing we get `cov(ℳ) > ℵ₁`.
* `exists_miller_points`: with Miller forcing we get `cov(ℳ) = ℵ₁ < 𝔡`.
* `exists_sacks_points`: with Sacks forcing we get `𝔡 = ℵ₁` and a partition of Cantor space into
  `ℵ₁` closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect NamedOrder ProperPreservation FarRelationRows
open RowHitting (TotallyProper)

variable {M : CTM.{u}}

/-- **Models for row preserving iterands.** Let `A` be an iterand over a model of GCH with a book.
Suppose that it adds reals, satisfies the isomorphism condition and has small conditions, and that
all its copies are row preserving. Suppose that `non(ℳ) = ℵ₁` implies in the last model the values
`d`, `c` and `P` for `𝔡 > ℵ₁`, `cov(ℳ) > ℵ₁` and for the existence of a partition of Cantor space
into `ℵ₁` closed sets. Then the last model has the corresponding profile without Souslin trees and
`Q`-sets, `2^ℵ₁ = 𝔠 = ℵ₂`, all splitting relations of being far have free sequences of length `ω₁`,
the principle on sequentially compact families holds, and all increasing `ω₁`-towers have two
classes of steps which no set separates. -/
theorem points_profile (B : FarRelationRows.Book M) {A : CSIterSpec M (aleph2In M.carrier)}
    (hGCH : GCHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier) (hr : Supplies A AddsReal)
    (hrow : Supplies A (CopiesHave fun N Q ↦ IndexedRows.RowPreserving N.carrier Q))
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (points B A)) G) {d c P : Bool}
    (hv : MeagreUniformityEqAleph1In (finalModel hG).carrier →
      InvariantValues (finalModel hG).carrier true false d c false false P) :
    (UniverseProfile.withoutTree false true false d c false false P).Holds
        (finalModel hG).carrier ∧
      ContinuumEqAleph2In (finalModel hG).carrier ∧
        SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
          SeqCompactPointsFullIn (finalModel hG).carrier ∧
            UnseparatedStepsIn (finalModel hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hA' := supplies_withPoints_isPicIn (B := B) hA
  have hA'' := supplies_withTree_isPicIn (B := B) hA'
  have hAll := allPic_points (B := B) hA
  have htp (N : CTM.{u}) (Q : ForcingPoset N.carrier) (h : TotallyProper N.carrier Q) :
      IndexedRows.RowPreserving N.carrier Q := IndexedRows.rowPreserving_of_totallyProper h
  have hrows := atStages_points B (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) htp hrow
  have hc := hAll.continuumEqAleph2In hCH hG
    (cofinally_points hA hGCH hs hr passesToCopies_addsReal)
  have hn : MeagreUniformityEqAleph1In (finalModel hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
      (fun γ hγ K hK ↦ rowPreserving_of_indexed (hrows γ hγ K hK)) (ZFSet.mem_insert _ _) hG
  have hQ : ¬ ExistsQSetIn (finalModel hG).carrier :=
    not_existsQSetIn_of_rowPreserving hAll hCH hrows hG
  have hp : PowerAleph1EqContinuumIn (finalModel hG).carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (powersetIn_aleph1_le_of_size M _ hGCH (hAll.isProper_stage (ZFSet.mem_insert _ _))
        (hAll.aleph2CC hCH) (hasInjectionIn_trans (ForcingPoset.P_mem _)
          PartitionForcing.small_mem aleph2In_mem (hasInjectionIn_of_subset
            (ForcingPoset.P_mem _) (small_points hA hGCH)) (PartitionForcing.small_card hGCH))
        hG) hc.1
  obtain ⟨p, hpM, hp'⟩ := FarQSetRows.exists_isCoding M.carrier
  exact ⟨UniverseProfile.holds_withoutTree ((hv hn).cell_withoutTree false hc
      (iff_of_false Bool.false_ne_true (not_not_intro hp))) (noSouslinTree_withTree hA' hGCH hG) hQ,
    hc, splittingFarHasFreeSequenceIn_withFree B hA'' hGCH hG,
    seqCompactPointsFullIn_points hA hGCH hG,
    FarQSetRows.unseparatedStepsIn_finalModel hAll hCH hpM hp' (fun γ hγ K hK ↦
      rowPreserving_of_indexed (hrows γ hγ K hK) _) hG⟩

private theorem exists_ground (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier)) :
    ∃ (M : CTM.{u}) (B : FarRelationRows.Book M) (G : Set ZFSet.{u}),
      GCHIn M.carrier ∧ IsGeneric (full (points B (A M))) G := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  obtain ⟨B⟩ := exists_book M hD
  obtain ⟨G, hG, -⟩ := exists_generic M (full (points B (A M))) (ForcingPoset.one_mem_P _)
  exact ⟨M, B, G, gchIn_of_satisfies_axL hL, hG⟩

/-! ### Cohen reals -/

/-- All copies of a countable poset are row preserving. -/
theorem copiesHave_of_countable {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : IsCountableIn N.carrier Q.P) :
    CopiesHave (fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) N Q := fun _ _ C ↦
  rowPreserving_of_hasReductions (FarRelationRows.IsCopy.hasReductions_of_countable C h)

/-- **Cohen reals.** There is a model without Souslin trees and uncountable `Q`-sets in which
`𝔰 = 𝔟 = non(ℳ) = ℵ₁`, `cov(ℳ) > ℵ₁`, `𝔠 = 2^ℵ₁ = ℵ₂`, every splitting relation of being far has a
free sequence of length `ω₁`, and the principle on sequentially compact families holds. -/
theorem exists_cohen_points : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier ∧ UnseparatedStepsIn N.carrier := by
  obtain ⟨M, B, G, hGCH, hG⟩ :=
    exists_ground fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In
  have hCH := gchIn_implies_chIn hGCH
  have hA := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hcov := (allPic_points (B := B) hA).not_meagreCovering hCH hG (cofinally_points hA hGCH
    supplies_cohen_small (supplies_cohen_addsCohen M _ _) passesToCopies_addsCohen)
  exact ⟨_, points_profile B hGCH hA supplies_cohen_small (supplies_cohen_addsReal M _ _)
    (supplies_cohen_countable.mono fun _ _ ↦ copiesHave_of_countable) hG fun hn ↦
      .of_large (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
        (iff_of_false Bool.false_ne_true (not_not_intro
          (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn)))
        (iff_of_true rfl hcov) (iff_of_false Bool.false_ne_true (not_not_intro hn))
        (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
        (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)⟩

/-! ### Miller and Sacks reals -/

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

/-- **Miller reals.** There is a model without Souslin trees and uncountable `Q`-sets in which
`𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, `𝔠 = 2^ℵ₁ = ℵ₂`, every splitting relation of being far has a
free sequence of length `ω₁`, and the principle on sequentially compact families holds. -/
theorem exists_miller_points : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier ∧ UnseparatedStepsIn N.carrier := by
  obtain ⟨M, B, G, hGCH, hG⟩ := exists_ground millerIterSpec
  have hCH := gchIn_implies_chIn hGCH
  have hA : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  have hs : Supplies (millerIterSpec M) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
    supplies_miller.mono fun _ _ h ↦ h ▸ miller_small
  have hAll := allPic_points (B := B) hA
  have hL : AllLaver (points B (millerIterSpec M)) :=
    atStages_points B (Φ := fun _ Q ↦ HasLaverProperty Q)
      (fun _ _ ↦ hasLaverProperty_of_totallyProper)
      (supplies_miller_hasLaverProperty.mono fun _ _ ↦ copiesHave_laver)
  exact ⟨_, points_profile B hGCH hA hs (supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)
    (supplies_miller.mono fun _ _ h ↦ h ▸ copiesHave_miller) hG fun hn ↦
      .of_miller hn (hL.meagreCoveringEqAleph1In hAll.proper hCH hG)
        (hAll.not_dominating hCH hG (cofinally_points hA hGCH hs supplies_miller_addsUnbounded
          passesToCopies_addsUnbounded))⟩

/-- **Sacks reals.** There is a model without Souslin trees and uncountable `Q`-sets in which
`𝔡 = non(ℳ) = ℵ₁`, `𝔠 = 2^ℵ₁ = ℵ₂`, Cantor space has a partition into `ℵ₁` closed sets, every
splitting relation of being far has a free sequence of length `ω₁`, and the principle on
sequentially compact families holds. -/
theorem exists_sacks_points : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier ∧ UnseparatedStepsIn N.carrier := by
  obtain ⟨M, B, G, hGCH, hG⟩ := exists_ground sacksIterSpec
  have hCH := gchIn_implies_chIn hGCH
  have hA : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  obtain ⟨C, D, A, e, X, hL⟩ := PartitionQSet.exists_lines hCH
  have hlines := atStages_points B (Φ := fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C (PartitionTight.Index M.carrier) D X)
    (fun _ _ ↦ PartitionTight.preservesLines_of_totallyProper) (A := sacksIterSpec M)
    (supplies_sacks.mono fun N _ hQ ↦ hQ ▸ fun _ _ E ↦
      E.preservesLines (inSubmodels_sacks E) sacksPoset_isProper
        (PartitionTight.preservesLines_sacksPoset fun θ N' hN hX ↦
          (hL.params N.carrier θ N' hN hX).2.2))
  exact ⟨_, points_profile B hGCH hA (supplies_sacks.mono fun _ _ h ↦ h ▸ sacks_small)
    (supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _)
    (supplies_sacks.mono fun _ _ h ↦ h ▸ copiesHave_sacks) hG fun hn ↦
      .of_sacks hn (hL.closedPartitionIn (allPic_points (B := B) hA).proper hlines hG)⟩

end TopologyByExample.Forcing.CompactPoints
