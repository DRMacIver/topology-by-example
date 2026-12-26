/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
public import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.JointProfiles.QSetLocalization
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.MillerModels.GoodFamilyGrouping
import all TopologyByExample.Forcing.BoundedQSet.NoSouslin
import all TopologyByExample.Forcing.CreatureModel.Final
import all TopologyByExample.Forcing.CreatureModel.Iteration
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.CreatureTower.Final
import all TopologyByExample.Forcing.CreatureTower.Model
import all TopologyByExample.Forcing.FiniteNorm.AlternateModel
import all TopologyByExample.Forcing.FiniteNorm.Instance
import all TopologyByExample.Forcing.FiniteNorm.Iterand
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.LaverAlternation.Iteration
import all TopologyByExample.Forcing.MeasuredModel.Final
import all TopologyByExample.Forcing.MeasuredModel.Rows
import all TopologyByExample.Forcing.RandomGuess.Assembly
import all TopologyByExample.Forcing.RandomGuess.Final
import all TopologyByExample.Forcing.RandomGuess.Model

/-!
# Miller grouping with uncountable `Q`-sets

The iterations which code the subsets of an uncountable set of reals use Miller forcing, Laver
forcing or the forcing with good families at the stages for which the bookkeeping gives the empty
set. We choose a bookkeeping function which gives the empty set at all limit stages. Then these
posets, which are grouping, are used at the limit stages, and Miller grouping holds in the last
model. All values of the profile and localisation below one bound are proved as for any other
bookkeeping function.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b k : ZFSet.{u}}

/-! ### Bookkeeping -/

/-- The bookkeeping function gives the empty set at limit stages. -/
@[expose] def EmptyAtLimits (M : CTM.{u}) (b : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph2In M.carrier, IsLimitOrdinal β → ZFSet.pair β ∅ ∈ b

/-- Over a model of GCH there is a bookkeeping function which gives the empty set at limit
stages. -/
theorem exists_limitBook (hGCH : GCHIn M.carrier) :
    ∃ b ∈ M.carrier, IsBookkeeping M b ∧ EmptyAtLimits M b := by
  obtain ⟨b, hb, hbf, hbs, hbe⟩ := CreatureTower.exists_oddBook_empty hGCH
  refine ⟨b, hb, ⟨hbf, fun x hx α hα ↦ ?_⟩, fun β hβ hl ↦ ?_⟩
  · obtain ⟨β, hβ, hαβ, -, h⟩ := hbs x hx α hα
    exact ⟨β, hβ, hαβ, h⟩
  · obtain ⟨x, hx, -⟩ := hbf.2 β hβ
    exact hbe β (mem_evens_of_isLimitOrdinal hβ hl) x hx ▸ hx

/-- If the iterands of `R` are used at the stages with the empty set as value, then they are used at
the limit stages. -/
theorem UsesAtEmpty.atLimits {S R : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : UsesAtEmpty b S R)
    (hl : EmptyAtLimits M b) (hR : Supplies R Φ) : AtLimits S Φ :=
  fun β hβ hβl _ hK ↦ (h β hβ (hl β hβ hβl)).stage hR hβ hK

private theorem supplies_miller_addsGrouping : Supplies (millerIterSpec M) AddsGrouping :=
  supplies_miller.mono fun N _ h ↦ h ▸ addsGrouping_miller N

private theorem supplies_laver_addsGrouping : Supplies (laverIterSpec M) AddsGrouping :=
  supplies_laver.mono fun N _ h ↦ h ▸ addsGrouping_laver N

variable (sh : Bool)

/-! ### Splitting posets and Miller forcing -/

/-- The model of `Forcing.exists_qSet_splitting`, with a bookkeeping function which gives grouping
posets at the limit stages. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_splitting_atLimits :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧
      AtLimits (F.withSplitting hb T) AddsGrouping ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsPartner T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D⟩ := exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook (hM.gch rfl)
  obtain ⟨T, hT, h, G, hG, hs⟩ := F.exists_filler hb hM hB (fun _ h ↦ h.toIsLocalizing)
    (isPartner_miller F) (fun _ hk ↦ isPartner_trees F hb hk) supplies_miller_preservesSouslin sh
  exact ⟨M, F, b, hb, T, G, hG, hM, hB, h.atLimits hl supplies_miller_addsGrouping, h𝒲, h𝓑, hT,
    hT.holds hb (hM.gch rfl) hB hG (h.cofinally hB supplies_miller_addsUnbounded) hs⟩

/-- Over each countable transitive model there is an iteration of the forcing with good families,
whose iterands add unsplit reals, localize functions and are grouping. -/
private theorem exists_unsplitIteration_addsGrouping (M : CTM.{u}) :
    ∃ U : FiniteNorm.UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier),
      Supplies U.T AddsGrouping := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  refine ⟨.ofDescribed (FiniteNorm.fkDescribed M.carrier) (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small) ht)
    (hasInjectionIn_trans (finSeqs_mem_of_mem hω) hω aleph1In_mem isCountableIn_finSeqs_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    fun N hN _ _ _ _ ↦ ⟨FiniteNorm.fkPoset_isPicIn, FiniteNorm.fkPoset_almostBounding,
      FiniteNorm.fkPoset_souslin N, FiniteNorm.fkPoset_localizes hN,
      FiniteNorm.fkPoset_addsUnsplit N⟩, ?_⟩
  exact (FiniteNorm.fkDescribed M.carrier).supplies_spec (empty_mem M.carrier)
    fun N _ _ _ _ _ ↦ addsGrouping_fkPoset N

/-- The model of `Forcing.exists_qSet_unsplit`, with a bookkeeping function which gives grouping
posets at the limit stages. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_unsplit_atLimits :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧
      AtLimits (F.withSplitting hb T) AddsGrouping ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsLocalizing T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet false false true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D⟩ := exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨U, hUg⟩ : ∃ U : FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑, Supplies U.T AddsGrouping :=
    h𝒲 ▸ h𝓑 ▸ exists_unsplitIteration_addsGrouping M
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook (hM.gch rfl)
  obtain ⟨T, hT, h, G, hG, hs⟩ := F.exists_filler hb hM hB (fun _ h ↦ h.toIsLocalizing)
    (FiniteNorm.isCompanion_unsplit U) (fun _ hk ↦ FiniteNorm.isCompanion_trees U hb hk)
    (U.supplies.mono fun _ _ h ↦ h.souslin) sh
  exact ⟨M, F, b, hb, T, G, hG, hM, hB, h.atLimits hl hUg, h𝒲, h𝓑, hT.toIsLocalizing,
    hT.holds hb (hM.gch rfl) hB hG (h.cofinally hB (U.supplies.mono fun _ _ h ↦ h.unsplit)) hs⟩

/-- The model of `Forcing.exists_qSet_coding`, with a bookkeeping function which gives Miller
forcing at the limit stages. The coding posets are used at the stages with a task, and each property
shared by Miller forcing and the decoded trees holds for the iterands at the other stages. The
argument says whether there are no Souslin trees. -/
theorem exists_qSet_coding_atLimits :
    ∃ (M : CTM.{u}) (D : RandomGuess.CodingGround M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧
      (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies (millerIterSpec M) Φ →
        AtLimits (D.spec hb T) Φ) ∧
      (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies (millerIterSpec M) Φ →
        (∀ k (hk : k ∈ M.carrier), Supplies (treeSpec M hk hb) Φ) → Supplies T Φ) ∧
      D.Companion T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false false false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D⟩ := UniverseProfile.exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook (hM.gch rfl)
  obtain ⟨T, hT, h, hs, G, hG, hsh⟩ := D.exists_filler hb hM hB (RandomGuess.companion_miller D)
    supplies_miller_preservesSouslin sh
  exact ⟨M, D, b, hb, T, G, hG, hM, hB, fun _ ↦ h.atLimits hl, hs, hT,
    RandomGuess.CodingGround.holds hb hT (hM.gch rfl) hB hG
      (h.cofinally hB supplies_miller_addsUnbounded) hsh⟩

/-- The model of `Forcing.exists_qSet_measured`, with a bookkeeping function which gives grouping
posets at the limit stages. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_measured_atLimits :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (S : CSIterSpec M (aleph2In M.carrier))
      (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ LaverAlternation.IsAlternation F S ∧
      AtLimits S AddsGrouping ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true true true false true true false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨U, D, F, s, hs, hD, hF⟩ := MeasuredModel.exists_isMeasured hM.ch
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook (hM.gch rfl)
  obtain ⟨T, -, hS, h, hT⟩ := F.exists_alternation sh hM hb hB
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M _ (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  exact ⟨M, F, _, G, hG, hM, hS, h.atLimits hl supplies_laver_addsGrouping,
    hS.holds hM.ch hD hF hG (hT G hG)⟩

/-! ### The profiles with Miller grouping -/

namespace UniverseProfile

/-- Miller grouping with `𝔰, 𝔟, cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, an uncountable `Q`-set and
localisation below one bound. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_splitting_grouping : ∃ N : CTM.{u},
    (withQSet true false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, hM, -, hg, h𝒲, h𝓑, hT, hc, h⟩ :=
    exists_qSet_splitting_atLimits.{u} sh
  exact ⟨_, h, hc, hT.toIsLocalizing.oneBoundLocalizationIn h𝒲 h𝓑 hM.ch hb hG,
    (hT.allPic hb).millerGroupingIn hM.ch hg hG⟩

/-- Miller grouping with `𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁`, an uncountable `Q`-set and
localisation below one bound. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_unsplit_grouping : ∃ N : CTM.{u},
    (withQSet false false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, hM, -, hg, h𝒲, h𝓑, hT, hc, h⟩ :=
    exists_qSet_unsplit_atLimits.{u} sh
  exact ⟨_, h, hc, hT.oneBoundLocalizationIn h𝒲 h𝓑 hM.ch hb hG,
    (hT.allPic hb).millerGroupingIn hM.ch hg hG⟩

/-- Miller grouping with `𝔰, 𝔟, cov(ℳ), non(ℳ) = ℵ₁ < 𝔡` and an uncountable `Q`-set. The argument
says whether there are no Souslin trees. -/
theorem exists_qSet_coding_grouping : ∃ N : CTM.{u},
    (withQSet true false true false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, hM, -, hg, -, hT, hc, h⟩ := exists_qSet_coding_atLimits.{u} sh
  exact ⟨_, h, hc, (hT.allPic D.ground hb).millerGroupingIn hM.ch
    (hg _ supplies_miller_addsGrouping) hG⟩

/-- Miller grouping with `𝔰, cov(ℳ) = ℵ₁` and `𝔟, 𝔡, non(ℳ) > ℵ₁`, Borel's conjecture and an
uncountable `Q`-set. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_measured_grouping : ∃ N : CTM.{u},
    (withQSet true true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, F, S, G, hG, hM, hS, hg, hc, h⟩ := exists_qSet_measured_atLimits.{u} sh
  exact ⟨_, h, hc, hS.allPic.millerGroupingIn hM.ch hg hG⟩

end UniverseProfile

end TopologyByExample.Forcing
