/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.ProperModels.HechlerPoset
public import TopologyByExample.Forcing.HittingRows.AvoidIteration
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.HittingRows.Models

/-!
# Uncountable `Q`-sets and small `ω`-hitting subfamilies with full profiles

Over a model of GCH we mix, with countable supports, Hechler forcing with the avoiding posets which
code the subsets of a set of `ℵ₁` reals. In the last model there is an uncountable `Q`-set, `𝔰` is
`ℵ₁`, the numbers `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, `𝔠 = 2^ℵ₁ = ℵ₂`, and every `ω`-hitting
family of infinite subsets of `ω` has an `ω`-hitting subfamily of size at most `ℵ₁`. All these
posets are `σ`-centred, so the Souslin trees of the ground model are kept. If we also use the
Souslin trees given by the bookkeeping, then there are no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace AvoidCoding

open TransitiveModel ProperIteration ProperPreservation BoundedQSet UniverseProfile
open PartitionForcing hiding stagePoset
open PartitionForcing.Different
open Avoid (Codes)

/-- The iteration of Hechler forcing with nice names for the conditions. -/
@[expose] noncomputable def niceHechler (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier) :=
  niceSpec (hechlerBounded M (pairCode_mem M) (isInjection_pairCode M)) aleph2In_mem
    isOrdinal_aleph2In

/-- The iteration of Hechler forcing is tame. -/
theorem isTame_hechler (M : CTM.{u}) : IsTame (niceHechler M) where
  pic := supplies_niceSpec _ _ _ fun _ hN ↦ isPicIn_hechler _ _ hN
  rows := supplies_niceSpec _ _ _ fun _ hN ↦ by
    obtain ⟨e, he, hc⟩ := exists_isCopy_hechler _ _ hN
    exact ((hasTests_hechler he hc).rowPreservingOn (hasCCC_hechler _ _ hN)).rowPreservingFor
  small := fun _ _ hcc hs ↦ niceN_small hcc hs (TreePoset.checkN_mem base_mem)
    checkN_base_small.1 checkN_base_small.2

/-- **An uncountable `Q`-set and small `ω`-hitting subfamilies, with the profile.** The model is a
countable support iteration of Hechler forcing, of avoiding posets and of Souslin trees over a
model `M` of GCH. The argument says whether there are no Souslin trees. -/
theorem exists_hechler_qSet (sh : Bool) :
    ∃ (M : CTM.{u}) (x i B : ZFSet.{u}) (_ : Codes M.carrier x i B) (hB : B ∈ M.carrier)
      (b : ZFSet.{u}) (hb : b ∈ M.carrier) (T : CSIterSpec M (aleph2In M.carrier))
      (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ IsTame T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ SmallHittingIn (M.extend _ hG).carrier ∧
      (withQSet true true true true true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book (hM.gch rfl)
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  have hB := hx.B_mem
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hH := isTame_hechler M
  have hdom : Supplies (niceHechler M) AddsDominating :=
    supplies_niceSpec _ _ _ fun _ hN ↦ addsDominating_hechler _ _ hN
  have hcoh : Supplies (niceHechler M) AddsCohen :=
    supplies_niceSpec _ _ _ fun _ hN ↦ addsCohen_hechler _ _ hN
  obtain ⟨hd, hd'⟩ := cofinally_withAvoid hB hb hk hdom hbf hbs
  obtain ⟨hc, hc'⟩ := cofinally_withAvoid hB hb hk hcoh hbf hbs
  obtain ⟨T, hT, hd, hc, htree⟩ : ∃ T, IsTame T ∧ Cofinally (withAvoid hB hb T) AddsDominating ∧
      Cofinally (withAvoid hB hb T) AddsCohen ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · refine ⟨_, hH, hd, hc, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM (hH.allPic hB hb) (fun γ hγ K hK ↦ withAvoid_stage hB hb
          (supplies_avoid_preservesSouslin hB hb) ?_ hγ hK) hG))⟩
      refine supplies_niceSpec _ _ _ fun _ hN ↦ ?_
      obtain ⟨e, he, hc⟩ := exists_isCopy_hechler _ _ hN
      exact preservesSouslin_of_isSigmaCentredIn (hc.isSigmaCentredIn rfl rfl he)
    · exact ⟨_, hH.withTrees hb hk, hd', hc', fun G hG ↦
        iff_of_true rfl (hH.no_souslinTree hB hb hk hkf hCH hbf hbs hG)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hB hb
  obtain ⟨hQ, hc2, hs, hsm⟩ := hT.last_model hB hb hx hCH hbf hbs hG
  have hbd := hAll.not_bounding hCH hG hd
  have hcov := hAll.not_meagreCovering hCH hG hc
  have hv : InvariantValues (M.extend _ hG).carrier true true true true true false false :=
    .of_large (iff_of_true rfl hs) (iff_of_true rfl hbd) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  exact ⟨M, x, i, B, hx, hB, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hT, hc2, hsm, hv.holds_withQSet hc2 hQ
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) (htree G hG)⟩

end AvoidCoding

namespace UniverseProfile

open TransitiveModel

/-- `𝔰 = ℵ₁` and `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, with an uncountable `Q`-set, a Souslin
tree, `𝔠 = 2^ℵ₁ = ℵ₂` and small `ω`-hitting subfamilies. -/
theorem exists_hechler_qSet_tree_smallHitting :
    ∃ N : CTM.{u}, (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SmallHittingIn N.carrier := by
  obtain ⟨M, _, _, _, _, _, _, _, _, G, hG, -, -, -, hc, hs, h⟩ :=
    AvoidCoding.exists_hechler_qSet.{u} false
  exact ⟨_, h, hc, hs⟩

/-- `𝔰 = ℵ₁` and `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, with an uncountable `Q`-set, no Souslin
tree, `𝔠 = 2^ℵ₁ = ℵ₂` and small `ω`-hitting subfamilies. -/
theorem exists_hechler_qSet_noTree_smallHitting :
    ∃ N : CTM.{u}, (withQSet true true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SmallHittingIn N.carrier := by
  obtain ⟨M, _, _, _, _, _, _, _, _, G, hG, -, -, -, hc, hs, h⟩ :=
    AvoidCoding.exists_hechler_qSet.{u} true
  exact ⟨_, h, hc, hs⟩

end UniverseProfile

end TopologyByExample.Forcing
