/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Alternating
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Universe.Partition

/-!
# Independent partition and uniformity choices when the dominating number is small

In the presence of Souslin's hypothesis, force closed partitions using ground lines, or
prevent them using promise stages. Independently choose the uniformity of the meagre
ideal by inserting wide trees.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.PartitionPromise` and `Forcing.PartitionTight`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration PartitionPromise
open PartitionTight

/-- Promise stages preclude partitions and preserve a small nonmeagre set. -/
theorem alternating_promises : (smallD false false).Alternating.{u} := by
  intro M hCH
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_promise_isPicIn M hκ ho
  refine ⟨promiseSpec M hκ ho, hA, supplies_promise_addsReal M hκ ho, fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hd := alternate_dominatingNumberEqAleph1In hCH hAll (supplies_promise_givesBounding M hκ ho)
    (supplies_treePoset_givesBounding _ _) hG
  have hn := souslinFree_meagreUniformityEqAleph1In hCH (supplies_promise_rowPreserving M hκ ho) hG
  have hP := not_closedPartitionIn_of_avoiding
    ((promiseStages_alternate hκ ho _).avoiding hCH hAll hG)
  exact fits_smallD hd (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (iff_of_false Bool.false_ne_true hP)

/-- Promise stages with wide trees preclude partitions while raising uniformity. -/
theorem alternating_promises_wide : (smallD true false).Alternating.{u} := by
  intro M hCH
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_limitMix (supplies_promise_isPicIn M hκ ho) (supplies_wide_isPicIn M hκ ho)
  have hw := supplies_wide_makesMeagre M hκ ho
  refine ⟨limitMix (promiseSpec M hκ ho) (wideSpec M hκ ho), hA,
    supplies_limitMix (supplies_promise_addsReal M hκ ho)
      (hw.mono fun _ _ ↦ addsReal_of_makesMeagre), fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hd := alternate_dominatingNumberEqAleph1In hCH hAll
    (supplies_limitMix (supplies_promise_givesBounding M hκ ho)
      (supplies_wide_givesBounding M hκ ho)) (supplies_treePoset_givesBounding _ _) hG
  have hn := hAll.not_meagreUniformity hCH hG hw.cofinally_nonlimit
  have hP := not_closedPartitionIn_of_avoiding
    ((promiseStages_limitMix hκ ho _ _).avoiding hCH hAll hG)
  exact fits_smallD hd (iff_of_true rfl hn) (iff_of_false Bool.false_ne_true hP)

/-- Sacks stages preserve a partition and a small nonmeagre set. -/
theorem alternating_sacks : (smallD false true).Alternating.{u} := by
  intro M hCH
  have hA : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  refine ⟨sacksIterSpec M, hA, supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _,
    fun G hG ↦ ?_⟩
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  have hP := souslinFree_closedPartitionIn hA h (supplies_sacks.mono fun N _ hQ ↦
    hQ ▸ preservesLines_sacksPoset fun θ N' hN hX ↦ (h.params N.carrier θ N' hN hX).2.2) hG
  have hn := souslinFree_meagreUniformityEqAleph1In hCH
    (supplies_sacks.mono fun _ _ h ↦ h ▸ rowPreserving_sacks) hG
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP
  exact fits_smallD hd (iff_of_false Bool.false_ne_true (not_not_intro hn)) (iff_of_true rfl hP)

/-- Wide trees preserve a partition and raise uniformity. -/
theorem alternating_wide : (smallD true true).Alternating.{u} := by
  intro M hCH
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_wide_isPicIn M hκ ho
  have hw := supplies_wide_makesMeagre M hκ ho
  refine ⟨wideSpec M hκ ho, hA, hw.mono fun _ _ ↦ addsReal_of_makesMeagre,
    fun G hG ↦ ?_⟩
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨Y, hY, hYJ⟩ := h.withParam (nodeCode_mem M)
  have hP := souslinFree_closedPartitionIn hA hY (supplies_wide_preservesLines M hκ ho hYJ) hG
  have hn := (allPic_souslinFree hA).not_meagreUniformity hCH hG hw.cofinally_left
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP
  exact fits_smallD hd (iff_of_true rfl hn) (iff_of_true rfl hP)

end TopologyByExample.Forcing.UniverseProfile.Pattern
