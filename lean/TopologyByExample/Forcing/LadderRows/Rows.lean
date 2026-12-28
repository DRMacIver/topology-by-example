/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.LadderRows.General
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.BoundedQSet.Iterate
import TopologyByExample.Forcing.FilterMiller.Souslin
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.HitSystems.BigRows
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Localize
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.OstaszewskiFull.MoreRows
import TopologyByExample.Forcing.OstaszewskiFull.TreeRows
import TopologyByExample.Forcing.OstaszewskiFull.WideRows
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionTight.Sacks
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.Sacks.Souslin
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Ladder uniformisation and partitions of Cantor space

Each construction gives models of `𝔠 = ℵ₂` with ladder uniformisation and a countably
compact dense system for both values of Souslin's hypothesis and both values of `2^ℵ₁ > 𝔠`.

* Sacks forcing gives `𝔡 = non(ℳ) = ℵ₁`, a partition of Cantor space into `ℵ₁` nonempty
  closed sets and the slalom property.
* Forcing with promises gives `𝔡 = non(ℳ) = ℵ₁` and the slalom property without such partitions.
* Wide trees give `𝔡 = ℵ₁ < non(ℳ)` with such a partition.
* Cohen forcing gives `non(ℳ) = ℵ₁ < cov(ℳ)`.
* Filter Miller forcing gives `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing RowHitting UniverseProfile
  PartitionPromise PartitionForcing.Different LadderPoset SubOstaszewski

/-- **Sacks forcing with ladder uniformisation**, with the slalom
property. -/
theorem exists_sacks_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ SlalomPropertyIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, hCH, hAll, hN, h, hc, hU, hD⟩ := LadderPoset.exists_ladder.{u} tree
    sacksIterSpec (fun M ↦ supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks)
    (fun M ↦ supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _)
    (fun _ ↦ supplies_sacks.mono fun N _ h ↦ h ▸ preservesSouslin_sacks N)
    le_top (fun _ ↦ supplies_sacks_keepsFull.mono fun _ _ ↦ keepsHit_top.mpr)
    (fun M E L S hCH hAll G hG ↦ by
      obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
      refine .of_sacks ?_ (h.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦ S.mixed_stage
        (Φ := fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C
          (PartitionTight.Index M.carrier) B X)
        (supplies_sacks.mono fun N _ hQ ↦ hQ ▸ PartitionTight.preservesLines_sacksPoset
          fun θ N' hN hX ↦ (h.params N.carrier θ N' hN hX).2.2)
        (fun _ _ h ↦ PartitionTight.preservesLines_of_totallyProper h) hγ hK) hG)
      exact csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ S.mixed_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          (supplies_sacks.mono fun _ _ h ↦ h ▸ PartitionTight.rowPreserving_sacks)
          (fun _ _ h ↦ h.rowPreserving) hγ hK) (ZFSet.mem_insert _ _) hG) power
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    hN.dominatingNumberEqAleph1In_iff.mp
      (not_not.mp fun hd ↦ Bool.false_ne_true (h.largeDominating.mpr hd))
  refine ⟨N, h, hc, hU, hD, hN.slalomPropertyIn (AllLaver.slalomPropertyIn_of_chStages
    (fun γ hγ K hK ↦
    S.mixed_stage (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_sacks_hasLaverProperty
      (fun _ _ h ↦ hasLaverProperty_of_totallyProper h) hγ hK) hAll hG hd)⟩

/-- **Forcing with promises and ladder uniformisation**, with the slalom
property. -/
theorem exists_promise_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ SlalomPropertyIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, hCH, hAll, hN, h, hc, hU, hD⟩ := LadderPoset.exists_ladder.{u} tree
    (fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_promise_isPicIn M _ _) (fun M ↦ supplies_promise_addsReal M _ _)
    (fun M ↦ (supplies_promise_finitelyDecisive M _ _).mono fun _ _ ↦
      preservesSouslin_of_finitelyDecisive)
    le_top (fun _ ↦ (supplies_promise_keepsFull _ _).mono fun _ _ ↦ keepsHit_top.mpr)
    (fun M E L S hCH hAll G hG ↦ .of_dominating
      ((bounding_iteration hAll.proper (fun _ hγ _ hK _ hH ↦ S.mixed_stage (Φ := GivesBounding)
        (supplies_promise_givesBounding M _ _) (fun _ _ h ↦ givesBounding_of_totallyProper h)
          hγ hK _ hH) _ (ZFSet.mem_insert _ _) G hG).dominatingNumberEqAleph1In
        (subset_genericExtension _ hG.one_mem) hCH
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG))
      (iff_of_false Bool.false_ne_true (not_not_intro (csIter_meagreUniformityEqAleph1In hCH
        isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ S.mixed_stage
          (Φ := fun N Q ↦ RowPreserving N.carrier Q) (supplies_promise_rowPreserving M _ _)
          (fun _ _ h ↦ h.rowPreserving) hγ hK) (ZFSet.mem_insert _ _) hG)))
      (iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding
        ((promiseStages_limitMix _ _ _ _).avoiding_of_chStages hAll hG)))) power
  have := (M.extend _ hG).model
  refine ⟨N, h, hc, hU, hD, hN.slalomPropertyIn (Slalom.slalomPropertyIn
    (subset_genericExtension _ hG.one_mem) hCH
    (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG) ?_)⟩
  exact BoundedQSet.slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦ S.mixed_stage
    (Φ := fun N Q ↦ ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier)
    ((supplies_promise_finitelyDecisive M _ _).mono fun _ _ h _ hH ↦ h.slalom hH)
    (fun _ _ h _ hH ↦ slalom_of_totallyProper h hH) hγ hK H hH) _ (ZFSet.mem_insert _ _) G hG

/-- **Wide trees with ladder uniformisation**. -/
theorem exists_wide_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_ladder.{u} tree
    (fun M ↦ wideSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_wide_isPicIn M _ _)
    (fun M ↦ (supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre)
    (fun M ↦ supplies_wide_preservesSouslin M _ _)
    le_top (fun _ ↦ (supplies_wide_keepsFull _ _).mono fun _ _ ↦ keepsHit_top.mpr)
    (fun M E L S hCH hAll G hG ↦ by
      obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
      obtain ⟨Y, hY, hYJ⟩ := h.withParam (nodeCode_mem M)
      have hP := hY.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦ S.mixed_stage
        (Φ := fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C
          (PartitionTight.Index M.carrier) B Y)
        (PartitionTight.supplies_wide_preservesLines M _ _ hYJ)
        (fun _ _ h ↦ PartitionTight.preservesLines_of_totallyProper h) hγ hK) hG
      exact .of_dominating
        (not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP)
        (iff_of_true rfl (hAll.not_meagreUniformity hG
          (supplies_wide_makesMeagre M _ _).cofinally_limit)) (iff_of_true rfl hP)) power
  exact ⟨N, h⟩

/-- **Cohen forcing with ladder uniformisation**. -/
theorem exists_cohen_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_ladder.{u} tree
    (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_cohen_isPicIn M _ _) (fun M ↦ supplies_cohen_addsReal M _ _)
    (fun M ↦ supplies_cohen_preservesSouslin M _ _)
    le_top (fun _ ↦ supplies_cohen_keepsHit _ _)
    (fun M E L S hCH hAll G hG ↦ by
      have hn := csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
        (fun γ hγ K hK ↦ S.mixed_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q)
          (supplies_cohen_rowPreserving M _ _) (fun _ _ h ↦ h.rowPreserving) hγ hK)
        (ZFSet.mem_insert _ _) hG
      have hcov := hAll.not_meagreCovering hG (supplies_cohen_addsCohen M _ _).cofinally_limit
      have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
      exact .of_large
        (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
        (iff_of_false Bool.false_ne_true (not_not_intro hb))
        (iff_of_true rfl hcov) (iff_of_false Bool.false_ne_true (not_not_intro hn))
        (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
        (not_borelIn_of_boundingNumberEqAleph1In hb)) power
  exact ⟨N, h⟩

/-- **Filter Miller forcing with ladder uniformisation**. -/
theorem exists_bigFamilies_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, E, L, S, G, hG, N, -, -, -, h⟩ := LadderPoset.exists_ladder.{u} tree
    FilterMiller.iterSpec (fun _ ↦ FilterMiller.supplies_isPicIn)
    (fun _ ↦ FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
    (fun _ ↦ FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ fun _ hH _ hT hTS ↦
      FilterMiller.fmPoset_souslin N hT hTS hH)
    le_top (fun _ ↦ supplies_fmPoset_keepsHit)
    (fun M E L S hCH hAll G hG ↦ by
      have hs := hAll.not_splitting hG FilterMiller.supplies_addsUnsplit.cofinally_limit
      obtain ⟨U, hu⟩ := exists_pPoint_of_ch hCH
      have hr := hu.reaping hCH (csIter_isProper _ hAll.proper) hG
        (csIter_generates hAll.proper (fun γ hγ K hK ↦ S.mixed_stage (Φ := PreservesPPoints)
          FilterMiller.supplies_preservesPPoints (fun _ _ h ↦ h.preservesPPoints) hγ hK)
          hu _ _ G hG)
      have hb := hr.boundingNumberEqAleph1In
      have hf := Bool.false_ne_true
      exact .of_large (iff_of_false hf hs) (iff_of_false hf (not_not_intro hb))
        (iff_of_false hf (not_not_intro hr.meagreCoveringEqAleph1In))
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
        (mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs)
        (not_borelIn_of_boundingNumberEqAleph1In hb)) power
  exact ⟨N, h⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_sacks_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_promise_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_wide_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_cohen_ladder
assert_standard_axioms TopologyByExample.Forcing.exists_bigFamilies_ladder
