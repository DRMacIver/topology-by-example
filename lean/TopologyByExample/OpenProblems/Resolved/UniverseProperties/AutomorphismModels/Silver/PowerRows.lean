/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.TrivialInPowerRows.Ground
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.ThreeIterands

/-!
# Trivial automorphisms with `non(ℳ) = ℵ₁` and `cov(ℳ) = ℵ₂`

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate Silver forcing and Cohen forcing
with countable supports, each at a reaching set of stages. In the last model
`𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `cov(ℳ) = 𝔡 = 𝔠 = ℵ₂ < 2^ℵ₁`, and each automorphism of the subsets of `ω`
modulo finite sets is induced by a relation with finite rows. If the poset destroying Souslin trees
is added at the odd stages, then there are no Souslin trees. Otherwise the Souslin trees of the
ground model remain.

* `exists_noTree_automorphismsInduced`: the model without Souslin trees.
* `exists_tree_automorphismsInduced`: the model with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration ProperPreservation PartitionPromise PartitionForcing.Different
open TrivialGluing Silver RowHitting

variable {M : CTM.{u}}

/-- The invariants of a model with `non(ℳ) = ℵ₁ < cov(ℳ)`. -/
private theorem invariantValues {N : Set ZFSet.{u}} [TransitiveModel N]
    (hn : MeagreUniformityEqAleph1In N) (hc : ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N true false true true false false false :=
  .of_large (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false Bool.false_ne_true
      (not_not_intro (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn)))
    (iff_of_true rfl hc) (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hc)

/-- **Trivial automorphisms without Souslin trees.** A model of `𝔠 = ℵ₂ < 2^ℵ₁` with
`𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = ℵ₂`, without Souslin trees and without uncountable
`Q`-sets, in which each automorphism of the subsets of `ω` modulo finite sets is induced by a
relation with finite rows. -/
theorem exists_noTree_automorphismsInduced : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have := M.model
  have hCH := hM.ch
  let A := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let R := TreePoset.iterSpec M aleph2In_mem isOrdinal_aleph2In
  let D := limitMix (mix A (silverSpec M) hT) A
  have hAr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
  have hRr := supplies_treePoset_rowPreserving (M := M) aleph2In_mem isOrdinal_aleph2In
  have hA := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hD : Supplies D fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix (supplies_mix hT hA supplies_silver_isPicIn) hA
  have hDr : Supplies D fun N Q ↦ RowPreserving N.carrier Q :=
    supplies_limitMix (supplies_mix hT hAr supplies_silver_rowPreserving) hAr
  have hDa : Supplies D AddsReal :=
    supplies_limitMix (supplies_mix hT (supplies_cohen_addsReal M _ _)
      (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal)) (supplies_cohen_addsReal M _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree D) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have := (M.extend _ hG).model
  obtain ⟨hc, hp, hS, hQ⟩ := souslinFree_spec hCH (hM.large rfl) hD hDa hG
  have hn := souslinFree_meagreUniformityEqAleph1In hCH hDr hG
  have hcov := (allPic_souslinFree hD).not_meagreCovering hCH hG
    (supplies_cohen_addsCohen M aleph2In_mem isOrdinal_aleph2In).cofinally_nonlimit
  exact ⟨M.extend _ hG, UniverseProfile.holds_withoutTree
    ((invariantValues hn hcov).cell_withoutTree true hc (iff_of_true rfl hp)) hS hQ, hc,
    automorphismsInducedIn_silverMix (B := A) (C := R) hCH hT h1 h2 hA
      (hAr.mono fun _ _ h ↦ h.keepsEscape) (supplies_cohen_separable M _ _) hA
      (hAr.mono fun _ _ h ↦ h.keepsEscape) (supplies_treePoset_isPicIn _ _)
      (hRr.mono fun _ _ h ↦ h.keepsEscape) hG⟩

/-- **Trivial automorphisms with a Souslin tree.** A model of `𝔠 = ℵ₂ < 2^ℵ₁` with
`𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = ℵ₂`, with a Souslin tree and without uncountable `Q`-sets,
in which each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with
finite rows. -/
theorem exists_tree_automorphismsInduced : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have := M.model
  have hCH := hM.ch
  let A := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let D := limitMix (mix A (silverSpec M) hT) A
  have hAr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
  have hA := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hD : Supplies D fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix (supplies_mix hT hA supplies_silver_isPicIn) hA
  have hDr : Supplies D fun N Q ↦ RowPreserving N.carrier Q :=
    supplies_limitMix (supplies_mix hT hAr supplies_silver_rowPreserving) hAr
  have hAs := supplies_cohen_preservesSouslin M aleph2In_mem isOrdinal_aleph2In
  have hDs : Supplies D PreservesSouslin :=
    supplies_limitMix (supplies_mix hT hAs supplies_silver_preservesSouslin) hAs
  have hAll : AllPic (alternate D A) := allPic_alternate hD hA
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate D A) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have := (M.extend _ hG).model
  have hc := hAll.continuumEqAleph2In hCH hG
    (supplies_cohen_addsReal M aleph2In_mem isOrdinal_aleph2In).cofinally_nonlimit
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦
      alternate_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q) hDr hAr hγ hK)
      (ZFSet.mem_insert _ _) hG
  have hcov := hAll.not_meagreCovering hCH hG
    (supplies_cohen_addsCohen M aleph2In_mem isOrdinal_aleph2In).cofinally_nonlimit
  obtain ⟨W, hWM, hW⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage hDs hAs hγ hK H hH W (subset_genericExtension _ hK.one_mem hWM))
      hWM hW _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_of_power
    ((invariantValues hn hcov).cell_withTree true hc (iff_of_true rfl hp))
    ⟨W, subset_genericExtension _ hG.one_mem hWM, hS⟩, hc,
    automorphismsInducedIn_silverMix (B := A) (C := A) hCH hT h1 h2 hA
      (hAr.mono fun _ _ h ↦ h.keepsEscape) (supplies_cohen_separable M _ _) hA
      (hAr.mono fun _ _ h ↦ h.keepsEscape) hA (hAr.mono fun _ _ h ↦ h.keepsEscape) hG⟩

assert_standard_axioms exists_noTree_automorphismsInduced
assert_standard_axioms exists_tree_automorphismsInduced

end TopologyByExample.Forcing.TrivialInPowerRows
