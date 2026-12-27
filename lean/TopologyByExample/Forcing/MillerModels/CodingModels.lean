/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.Miller.PPoint
public import TopologyByExample.Forcing.MillerModels.UltraApproximation
public import TopologyByExample.Forcing.RandomGuess.LastModel
import TopologyByExample.Forcing.MillerModels.CodeUltra
import TopologyByExample.Forcing.MillerModels.MillerUltraPredictor
import TopologyByExample.Forcing.MillerModels.QSetGrouping
import TopologyByExample.Forcing.PartitionQSet.Trees

/-!
# Miller's principles with an uncountable `Q`-set and small nonmeagre sets

We iterate the posets which code the subsets of an uncountable set of reals, Miller forcing and,
optionally, Souslin trees over a model of GCH, with Miller forcing at the limit stages. Each of
these posets preserves P-points and has the Laver property modulo P-points, and Miller forcing adds
a grouping function and a predictor. So Miller reaping, Miller grouping and Miller approximation
hold in the last model, which has an uncountable `Q`-set and `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`.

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

theorem supplies_miller_predictor : Supplies (millerIterSpec M) fun N Q ↦
    AddsGrouping N Q ∧ AddsUltraPredictor N Q :=
  supplies_miller.mono fun N _ h ↦ h ▸ ⟨addsGrouping_miller N, addsUltraPredictor_miller N⟩

theorem supplies_miller_pPoints : Supplies (millerIterSpec M) fun N Q ↦
    PreservesPPoints N Q ∧ HasUltraLaverProperty N Q :=
  supplies_miller.mono fun _ _ h ↦ h ▸ ⟨fun _ hu _ hH ↦ PPointLimit.generates_of_decisions hu
    (fun _ _ h _ ht ↦ MillerPPoint.decisions hu h ht) hH,
    hasLaverProperty_miller.hasUltraLaverProperty⟩

private theorem _root_.TopologyByExample.Forcing.RowHitting.TotallyProper.pPoints {N : CTM.{u}}
    {Q : ForcingPoset N.carrier} (h : RowHitting.TotallyProper N.carrier Q) :
    PreservesPPoints N Q ∧ HasUltraLaverProperty N Q :=
  ⟨h.preservesPPoints, (hasLaverProperty_of_totallyProper h).hasUltraLaverProperty⟩

theorem supplies_tree_pPoints (hk : k ∈ M.carrier) (hb : b ∈ M.carrier) :
    Supplies (treeSpec M hk hb) fun N Q ↦ PreservesPPoints N Q ∧ HasUltraLaverProperty N Q :=
  (treeData M hk).supplies_spec hb fun N hN c g hc hg ↦ by
    refine RowHitting.TotallyProper.pPoints ?_
    change RowHitting.TotallyProper N.carrier
      (treeStage N.carrier (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg)
    by_cases h : IsTask N.carrier (aleph1In M.carrier)
        (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
    · rw [treeStage_tree h]
      exact PartitionQSet.totallyProper_souslinTree _ h.2
    · rw [treeStage_one h]
      exact totallyProper_of_subsingleton fun p hp q hq ↦
        (ZFSet.mem_singleton.mp hp).trans (ZFSet.mem_singleton.mp hq).symm

theorem atStages_coding {D : RandomGuess.CodingGround M} (hb : b ∈ M.carrier)
    {T : CSIterSpec M (aleph2In M.carrier)} (hT : Supplies T fun N Q ↦
      PreservesPPoints N Q ∧ HasUltraLaverProperty N Q) : AtStages (D.spec hb T) fun N Q ↦
        PreservesPPoints N Q ∧ HasUltraLaverProperty N Q := by
  intro γ hγ K hK
  by_cases hs : γ ∈ tasks M b
  · obtain ⟨hN, Y, hY, he⟩ := mix_of_mem _ (RandomGuess.supplies_code D.ground hb) hγ hs hK
    exact (congrArg (fun Q ↦ PreservesPPoints _ Q ∧ HasUltraLaverProperty _ Q) he).mpr
      ⟨RandomGuess.preservesPPoints_codePoset D.ground hN hY,
        RandomGuess.hasUltraLaverProperty_codePoset D.ground hN hY⟩
  · exact mix_of_notMem _ hT hγ hs hK

variable (sh : Bool)

/-- The model of `Forcing.exists_qSet_coding`, with a bookkeeping function which gives Miller
forcing at the limit stages. All iterands preserve P-points and have the Laver property modulo
P-points. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_coding_pPoints :
    ∃ (M : CTM.{u}) (D : RandomGuess.CodingGround M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧
      AtLimits (D.spec hb T) (fun N Q ↦ AddsGrouping N Q ∧ AddsUltraPredictor N Q) ∧
      AtStages (D.spec hb T) (fun N Q ↦ PreservesPPoints N Q ∧ HasUltraLaverProperty N Q) ∧
      D.Companion T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false false false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, hM, hB, hl, hs, hT, h⟩ := exists_qSet_coding_atLimits.{u} sh
  exact ⟨M, D, b, hb, T, G, hG, hM, hB, hl _ supplies_miller_predictor, atStages_coding hb
    (hs _ supplies_miller_pPoints fun _ hk ↦ supplies_tree_pPoints hk hb), hT, h⟩

namespace UniverseProfile

/-- Miller reaping, Miller grouping and Miller approximation with `𝔰, 𝔟, cov(ℳ), non(ℳ) = ℵ₁ < 𝔡`,
`𝔠 = ℵ₂` and an uncountable `Q`-set. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_coding_principles : ∃ N : CTM.{u},
    (withQSet true false true false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, hM, -, hg, hP, hT, hc, h⟩ := exists_qSet_coding_pPoints.{u} sh
  have hAll := hT.allPic D.ground hb
  obtain ⟨U, hu⟩ := exists_pPoint_of_ch hM.ch
  exact ⟨_, h, hc, hu.reaping hM.ch (csIter_isProper _ hAll.proper) hG
      (csIter_generates hAll.proper (fun γ hγ K hK ↦ (hP γ hγ K hK).1) hu _ _ G hG),
    hAll.millerGroupingIn hM.ch (fun β hβ hl K hK ↦ (hg β hβ hl K hK).1) hG,
    hAll.millerApproximationIn_of_pPoints (fun γ hγ K hK ↦ (hP γ hγ K hK).1)
      (fun γ hγ K hK ↦ (hP γ hγ K hK).2) hM.ch (fun β hβ hl K hK ↦ (hg β hβ hl K hK).2) hG⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a Souslin tree,
with all three of Miller's principles. -/
theorem realised_qSet_coding_principles : ∃ N : CTM.{u},
    (withQSet true false true false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := exists_qSet_coding_principles false

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no Souslin tree,
with all three of Miller's principles. -/
theorem realised_qSet_coding_noSouslin_principles : ∃ N : CTM.{u},
    (withQSet true false true false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := exists_qSet_coding_principles true

end UniverseProfile

end TopologyByExample.Forcing
