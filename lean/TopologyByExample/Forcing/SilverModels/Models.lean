/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.Miller.Spec
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.ProperModels.Assembly
public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.ProperPreservation.Iterate
public import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
public import TopologyByExample.Forcing.SilverModels.SplittingReal
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model

/-!
# Iterations of Miller forcing and Silver forcing

Silver forcing is finitely decisive. Hence it gives bounding extensions with the slalom property and
the Laver property, it preserves Souslin trees, and it keeps the reals of the ground model
nonmeagre. We alternate it with Miller forcing in countable support iterations of length `ω₂`. In
the last models `cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = ℵ₂` as in the Miller model, but every family of
`ℵ₁` infinite sets of natural numbers is split by one set. So `𝔯 = 𝔡 = 𝔠 = ℵ₂`.

A Souslin tree remains, or we add iterands which destroy all Souslin trees. In that case Silver
forcing is used at limit stages, Miller forcing at the other even stages, and the poset destroying
Souslin trees at the odd stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile
open PartitionForcing hiding stagePoset
open PartitionForcing.Different PartitionPromise RowHitting

namespace Silver

/-- Finitely decisive posets have the Laver property. -/
theorem hasLaverProperty_of_finitelyDecisive {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} (h : FinitelyDecisive V Q) : HasLaverProperty Q :=
  fun _ hH c γ hc hg h1 X hX _ _ _ _ f hf hff _ ↦ h.slalom hH c γ hc hg h1 X hX f hf hff

/-- A poset which adds a set splitting the infinite sets of the model adds a real. -/
theorem AddsSplitting.addsReal {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : AddsSplitting N Q) : AddsReal N Q := fun H hH ↦ by
  obtain ⟨c, hc, hcω, hs⟩ := h H hH
  refine ⟨c, hc, hcω, fun hcN ↦ ?_⟩
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  by_cases hi : IsInfiniteSubOmega c
  · obtain ⟨-, n, hn, hnc⟩ := hs c hcN hi
    exact hnc hn
  · -- The complement of `c` is infinite, and it is not met by `c`.
    let d := ZFSet.sep (fun n ↦ n ∉ c) ZFSet.omega
    have hd : d ∈ N.carrier := sep_mem_of_definable
      ((PureDelta0.mem 0 1).not.toDefinable1 [c] (by simpa using hcN)) hω
    have hb : ∃ k ∈ ZFSet.omega, ∀ n ∈ c, k ∉ n := by
      by_contra hb
      push Not at hb
      exact hi ⟨hcω, hb⟩
    obtain ⟨k, hk, hkc⟩ := hb
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨⟨n, hn, hnc⟩, -⟩ := hs d hd ⟨ZFSet.sep_subset, fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨zfNat (max m k + 1), ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _,
        fun h ↦ hkc _ h (zfNat_mem_iff.mpr (by omega))⟩, zfNat_mem_iff.mpr (by omega)⟩⟩
    exact (ZFSet.mem_sep.mp hn).2 hnc

variable (M : CTM.{u})

/-- The iteration of Silver forcing. -/
@[expose] noncomputable def silverSpec : CSIterSpec M (aleph2In M.carrier) :=
  (silverBounded M).spec aleph2In_mem isOrdinal_aleph2In

variable {M}

/-- The iterand is Silver forcing. -/
theorem supplies_silver : Supplies (silverSpec M) fun N Q ↦
    ∃ h : M.carrier ⊆ N.carrier, Q = silver h :=
  (silverBounded M).supplies_spec _ _

/-- The iterand is finitely decisive. -/
theorem supplies_silver_finitelyDecisive :
    Supplies (silverSpec M) fun N Q ↦ FinitelyDecisive N.carrier Q :=
  supplies_silver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ silver_finitelyDecisive h

/-- The iterand satisfies the isomorphism condition. -/
theorem supplies_silver_isPicIn : Supplies (silverSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_silver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h

/-- The iterand gives bounding extensions. -/
theorem supplies_silver_givesBounding : Supplies (silverSpec M) GivesBounding :=
  supplies_silver_finitelyDecisive.mono fun _ _ ↦ givesBounding_of_finitelyDecisive

/-- The iterand preserves Souslin trees. -/
theorem supplies_silver_preservesSouslin : Supplies (silverSpec M) PreservesSouslin :=
  supplies_silver_finitelyDecisive.mono fun _ _ ↦ preservesSouslin_of_finitelyDecisive

/-- The iterand is row preserving. -/
theorem supplies_silver_rowPreserving :
    Supplies (silverSpec M) fun N Q ↦ RowPreserving N.carrier Q :=
  supplies_silver_finitelyDecisive.mono fun _ _ ↦ rowPreserving_of_finitelyDecisive

/-- The iterand has the Laver property. -/
theorem supplies_silver_hasLaverProperty :
    Supplies (silverSpec M) fun _ Q ↦ HasLaverProperty Q :=
  supplies_silver_finitelyDecisive.mono fun _ _ ↦ hasLaverProperty_of_finitelyDecisive

/-- The iterand splits the infinite sets of the previous model. -/
theorem supplies_silver_addsSplitting : Supplies (silverSpec M) AddsSplitting :=
  supplies_silver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ addsSplitting_silver h

end Silver

open Silver

/-- **The model of Miller and Silver forcing with a Souslin tree, with its profile.** The model `N`
is obtained by a last step from the extension of `M` by the iteration which alternates Miller
forcing with Silver forcing. No family of `ℵ₁` infinite sets of natural numbers is unsplit. -/
theorem exists_miller_silver_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (alternate (millerIterSpec M) (silverSpec M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hAll : AllPic (alternate (millerIterSpec M) (silverSpec M)) :=
    allPic_alternate (supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller) supplies_silver_isPicIn
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate (millerIterSpec M)
    (silverSpec M)) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG
    (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal).cofinally_right
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦
      alternate_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q)
        (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller)
        supplies_silver_rowPreserving hγ hK) (ZFSet.mem_insert _ _) hG
  have hv := InvariantValues.of_miller hn
    ((allLaver_alternate supplies_miller_hasLaverProperty
      supplies_silver_hasLaverProperty).meagreCoveringEqAleph1In hAll.proper hCH hG)
    (hAll.not_dominating hCH hG supplies_miller_addsUnbounded.cofinally_left)
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hT := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage (supplies_miller.mono fun N _ h ↦ h ▸ CreatureModel.preservesSouslin_miller N)
      supplies_silver_preservesSouslin hγ hK H hH T
      (subset_genericExtension _ hK.one_mem hTM)) hTM hTS _ (ZFSet.mem_insert _ _) G hG
  obtain ⟨N, hN, h⟩ := exists_withTree_of_power power _ (hv.cell_withTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT⟩ hc
  exact ⟨M, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc, hN.millerReapingIn_iff.not.mpr
    (hAll.not_millerReaping hCH hG supplies_silver_addsSplitting.cofinally_right)⟩

/-- **The model of Miller and Silver forcing without Souslin trees, with its profile.** The model
`N` is obtained by a last step from the extension of `M` by the iteration which uses Silver forcing
at limit stages, Miller forcing at the other even stages, and the poset destroying Souslin trees at
the odd stages. No family of `ℵ₁` infinite sets of natural numbers is unsplit. -/
theorem exists_miller_silver_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (limitMix (silverSpec M) (millerIterSpec M))) (ZFSet.mem_insert _ _)) G)
        (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hA : Supplies (limitMix (silverSpec M) (millerIterSpec M))
      fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix supplies_silver_isPicIn (supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
  have hAll := allPic_souslinFree hA
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree
    (limitMix (silverSpec M) (millerIterSpec M))) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hc, N, hN, h⟩ := exists_withoutTree_of_iteration power hM hA
    (supplies_limitMix (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal)
      (supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)) hG
    (.of_miller (souslinFree_meagreUniformityEqAleph1In hCH
        (supplies_limitMix (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          supplies_silver_rowPreserving
          (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller)) hG)
      (meagreCoveringEqAleph1In_alternate_treePoset _ _ hCH hA
        (supplies_limitMix (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_silver_hasLaverProperty
          supplies_miller_hasLaverProperty) hG)
      (hAll.not_dominating hCH hG supplies_miller_addsUnbounded.cofinally_nonlimit))
  exact ⟨M, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc, hN.millerReapingIn_iff.not.mpr
    (hAll.not_millerReaping hCH hG supplies_silver_addsSplitting.cofinally_limit)⟩

namespace UniverseProfile

/-- The profile of the Miller model with a Souslin tree, with `𝔯 = 𝔡 = 𝔠 = ℵ₂`. -/
theorem exists_miller_tree_not_millerReaping (power : Bool) : ∃ N : CTM.{u},
    (withTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier := by
  obtain ⟨M, G, hG, N, -, -, -, h⟩ := exists_miller_silver_tree.{u} power
  exact ⟨N, h⟩

/-- The profile of the Miller model without Souslin trees, with `𝔯 = 𝔡 = 𝔠 = ℵ₂`. -/
theorem exists_miller_noTree_not_millerReaping (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier := by
  obtain ⟨M, G, hG, N, -, -, -, h⟩ := exists_miller_silver_noTree.{u} power
  exact ⟨N, h⟩

assert_standard_axioms exists_miller_tree_not_millerReaping
assert_standard_axioms exists_miller_noTree_not_millerReaping

end UniverseProfile

end TopologyByExample.Forcing
