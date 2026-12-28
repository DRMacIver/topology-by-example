/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.CreatureBranch
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Borel's conjecture with an uncountable `Q`-set and without small hitting subfamilies

In the iterations of Laver forcing and splitting posets with measured creatures, the branches of
the trees of creatures avoid the thin sets of the earlier models. So in the last model some
`ω`-hitting family has no hitting subfamily of size `ℵ₁`. This holds together with the full
profile and `𝔠 = ℵ₂`, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation LaverAlternation
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b : ZFSet.{u}} {F : SplittingPoset M} {D : Params M.carrier}
  {T : CSIterSpec M (aleph2In M.carrier)}

/-- The family of functions avoids small slaloms at all stages of the mixed iteration. -/
theorem CreatureModel.SplittingPoset.IsLocalizing.valid (hT : F.IsLocalizing T)
    (hb : b ∈ M.carrier) (h𝒲 : F.𝒲 = widths M.carrier) (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier)
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) hβ) G) :
    D.Valid (M.extend _ hG).carrier := by
  have hprop := (hT.allPic hb).proper
  have h1 := ProperIteration.iter_aleph1 hprop hβ hG
  have hL := localizesIn_iteration F.bound_width F.bound_pow ⟨_, F.bound_P⟩ hprop
    (fun γ hγ K hK H hH ↦ F.withSplitting_stage hb
      (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.localizes N hN hd hg) hT.localizes hγ hK H hH)
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) hβ hG
  rw [h𝒲, h𝓑] at hL
  have hMV : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  exact (D.valid_of_localizes hMV h1 hL).for_trees

/-- Validity at the task stages suffices for arbitrarily late avoidance of thin sets. -/
theorem CreatureModel.SplittingPoset.cofinally_avoidsThin_of_valid (hb : b ∈ M.carrier)
    (hB : IsBookkeeping M b) (hF : F.E = fullDescribed D)
    (hv : ∀ β (hβ : β ∈ aleph2In M.carrier) K (hK : IsGeneric
      (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert_of_mem _ hβ)) K),
      D.Valid (M.extend _ hK).carrier) : Cofinally (F.withSplitting hb T) (AvoidsThin D.N) := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hβb⟩ := hB.2 {∅} (singleton_mem_heredCardLtIn aleph2In_mem
    PartitionForcing.aleph2_regular PartitionForcing.omega_mem_aleph2
    PartitionForcing.small_empty) α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  rw [F.eval_task hb (isFunction_of_isFunc hB.1) hβ hβb tag_ne_empty
    (fun h ↦ tag_ne_empty (ZFSet.mem_singleton.mp h)) hK]
  have step {N : CTM.{u}} (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}}
      (hd : d ∈ N.carrier) (hg : g ∈ N.carrier) (h : D.Valid N.carrier) :
      AvoidsThin D.N N (F.E.poset N.carrier hN hd hg) := by
    rw [MeasuredModel.poset_eq hF hN hd hg]
    exact fullPoset_avoidsThin D N hN hd hg h
  exact step _ _ _ (hv β hβ K hK)

/-- Posets avoiding thin sets are used arbitrarily late in the localizing iteration. -/
theorem CreatureModel.SplittingPoset.IsLocalizing.cofinally_avoidsThin (hT : F.IsLocalizing T)
    (hb : b ∈ M.carrier) (hB : IsBookkeeping M b) (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier)
    (hF : F.E = fullDescribed D) : Cofinally (F.withSplitting hb T) (AvoidsThin D.N) :=
  F.cofinally_avoidsThin_of_valid hb hB hF fun _ _ _ hK ↦ hT.valid hb h𝒲 h𝓑 _ hK

namespace UniverseProfile

/-- An uncountable `Q`-set, Borel's conjecture, `𝔰, cov(ℳ) = ℵ₁`, `𝔟, 𝔡, non(ℳ) > ℵ₁` and
`𝔠 = 2^ℵ₁ = ℵ₂`, and some `ω`-hitting family without a hitting subfamily of size `ℵ₁`. The argument
says whether there are no Souslin trees. -/
theorem exists_qSet_measured_not_hitting (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨U, D, F, hD, hF, h𝒲, h𝓑⟩ := MeasuredModel.exists_measured_with_bounds hM.ch
  obtain ⟨b, hb, hB⟩ := PartitionForcing.exists_book (hM.gch rfl)
  obtain ⟨T, hTL, hS, -, hT⟩ := F.exists_alternation sh hM hb hB
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M _ (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hc, h⟩ := hS.holds hM.ch hD hF hG (hT G hG)
  exact ⟨_, h, hc, hS.allPic.not_smallHittingSubfamiliesIn hM.ch hG (ar_labels D)
    (hTL.cofinally_avoidsThin hb hB h𝒲 h𝓑 hF)⟩

/-- The profile `realised_qSet_measured`, with a Souslin tree, without small hitting
subfamilies. -/
theorem realised_qSet_measured_not_hitting : ∃ N : CTM.{u},
    (withQSet true true true false true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier :=
  exists_qSet_measured_not_hitting false

/-- The profile `realised_qSet_measured_noSouslin`, without Souslin trees, without small hitting
subfamilies. -/
theorem realised_qSet_measured_noSouslin_not_hitting : ∃ N : CTM.{u},
    (withQSet true true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier :=
  exists_qSet_measured_not_hitting true

assert_standard_axioms realised_qSet_measured_not_hitting
assert_standard_axioms realised_qSet_measured_noSouslin_not_hitting

end UniverseProfile

end TopologyByExample.Forcing
