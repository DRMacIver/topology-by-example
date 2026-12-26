/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
public import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.JointProfiles.QSetLocalization
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.CreatureModel.Final
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureQSet.Params
import TopologyByExample.Forcing.CreatureModel.MillerSouslin

/-!
# Localisation below one bound with a Souslin tree and `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`

The iteration of splitting posets and Miller forcing preserves Souslin trees. If a Souslin tree of
the ground model codes two Souslin trees with ccc product, then both remain Souslin trees in the
last model. We force with one of them. This adds no reals, removes the uncountable `Q`-sets, and
leaves the other tree. So localisation below one bound remains true, and in the extension there is
an autohomeomorphism of `βℕ \ ℕ` which is not induced by a self-map of `ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation
open PartitionForcing hiding stagePoset

/-- Iterands which preserve Souslin trees leave a pair of Souslin trees with ccc product. -/
theorem souslinPairIn_of_stages {M : CTM.{u}} (hM : IsGround M.carrier false)
    {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (h : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      PreservesSouslin (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SouslinPairIn (M.extend _ hG).carrier := by
  obtain ⟨W, hW, hWT, hN⟩ := hM.treeBase.codes rfl
  exact hN _ (subset_genericExtension _ hG.one_mem)
    (PartitionForcing.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG)
    (souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦
      h γ hγ K hK H hH W (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _
        (ZFSet.mem_insert _ _) G hG)

/-- **Localisation below one bound with a Souslin tree and `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`,
with the profile.** The model `N` is obtained by a last step from the
extension of `M` by an iteration of splitting posets and Miller forcing. -/
theorem exists_splitting_tree :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (G : Set ZFSet.{u}) (hG : IsGeneric
        (csIterPoset M (F.withSplitting hb (millerIterSpec M)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}), IsGround M.carrier false ∧ IsBookkeeping M b ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ LastStep (M.extend _ hG) N ∧
      (withTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D⟩ := CreatureQSet.exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book (hM.gch rfl)
  have hT := isPartner_miller F
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb (millerIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have hpair := souslinPairIn_of_stages hM hAll (fun _ hγ _ hK ↦ F.withSplitting_stage hb
    (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg)
      (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N) hγ hK) hG
  have hd : ¬DominatingNumberEqAleph1In (M.extend _ hG).carrier := by
    refine hAll.not_dominating hM.ch hG fun α hα ↦ ?_
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ supplies_miller_addsUnbounded hβ
      (fun hs ↦ ((mem_tasks (isFunction_of_isFunc hbf) hβ hβb).mp hs).1 rfl) hK⟩
  obtain ⟨-, hcov, hn, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hbf hbs hG
  have htrees : HasTrees (M.extend _ hG).carrier false :=
    ⟨iff_of_false Bool.false_ne_true (not_not_intro hp), fun _ ↦ hpair, by simp⟩
  obtain ⟨N, hN, h⟩ := htrees.exists_withTree hc (.of_large (s := true) (b := false) (c := false)
    (n := true) (by simp [hs]) (by simp [hbd]) (by simp [hcov]) (by simp [hn]) hd
    (not_borelIn_of_boundingNumberEqAleph1In hbd)) (by simp) (by simp)
  exact ⟨M, F, b, hb, G, hG, N, hM, ⟨hbf, hbs⟩, hc, hN, h, hN.continuumEqAleph2In hc,
    hN.sameReals.oneBoundLocalizationIn
      (hT.toIsLocalizing.oneBoundLocalizationIn h𝒲 h𝓑 hM.ch hb hG)⟩

namespace UniverseProfile

/-- It is consistent that `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`, that there is a
Souslin tree and no uncountable `Q`-set, and that localisation below one bound holds. -/
theorem exists_splitting_tree_localization : ∃ N : CTM.{u},
    (withTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, b, hb, G, hG, N, -, -, -, -, h⟩ := exists_splitting_tree.{u}
  exact ⟨N, h⟩

assert_standard_axioms exists_splitting_tree_localization

end UniverseProfile

end TopologyByExample.Forcing
