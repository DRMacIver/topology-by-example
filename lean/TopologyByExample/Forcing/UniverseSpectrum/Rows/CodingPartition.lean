/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Coding
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.UniverseSpectrum.Rows.Tagged
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Codes
import TopologyByExample.Forcing.PartitionQSet.Partition
import all TopologyByExample.Forcing.PartitionQSet.Realised
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Wide

/-!
# Three independent choices in one coding iteration

We can reserve stages for all the partition and coding tasks, or for the codes
alone. In the latter case start with a partition kept by the iterands. Away from
these stages we choose between wide trees (large uniformity) and a fixed coding
poset (small uniformity). A third choice inserts stages devoted to destroying
Souslin trees. This one construction gives all eight assignments.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.BoundedQSet.Realised`, `Forcing.BoundedQSet.Uniformity`,
`Forcing.BoundedQSet.SouslinFree`, `Forcing.PartitionQSet.Realised` and
`Forcing.PartitionQSet.Uniformity`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel BoundedQSet PartitionTight ProperIteration PartitionQSet
open PartitionForcing hiding stagePoset
open PartitionForcing.Different

/-- With an uncountable Q-set and small domination, choose uniformity, the partition
entry and Souslin's hypothesis independently. -/
theorem codes_smallD (n p sh : Bool) : (smallD n p).Codes.{u} sh := by
  rintro M hGCH ⟨W, hW, hWT⟩
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, _, L⟩ := exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  obtain ⟨b', hb', hb0⟩ := exists_constant M
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := if n then wideSpec M aleph2In_mem isOrdinal_aleph2In else spec M D hb'
  let T := if sh then withTrees hb hk R else R
  let I := if p then codes M b else tasks M b
  have hI : I ∈ M.carrier := by
    cases p
    · exact tasks_mem hb
    · exact codes_mem hb
  have hR : IsBackdrop R := by
    cases n
    · exact isBackdrop_spec D hb'
    · exact isBackdrop_wide M
  have hT : IsBackdrop T := by
    cases sh
    · exact hR
    · exact hR.withTrees hb hk
  let U := mix (spec M D hb) T hI
  have hAll : AllPic U := allPic_mix hI (supplies_task_isPicIn D hb) hT.pic
  have stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies (spec M D hb) Φ) (h' : Supplies T Φ) {γ} (hγ : γ ∈ aleph2In M.carrier)
      {K} (hK : IsGeneric (csIterPoset M U (ZFSet.mem_insert_of_mem _ hγ)) K) :
      Φ (M.extend _ hK) ((csIterStageQ M U hγ).eval hK) := by
    by_cases hs : γ ∈ I
    · exact mix_of_mem hI h hγ hs hK
    · exact mix_of_notMem hI h' hγ hs hK
  refine CodeStep.of_small rfl (csIterPoset M U (ZFSet.mem_insert _ _)) fun G hG ↦ ?_
  have hcell : ExistsQSetIn (M.extend _ hG).carrier ∧
      DominatingNumberEqAleph1In (M.extend _ hG).carrier ∧
      (p ↔ ClosedPartitionIn (M.extend _ hG).carrier) := by
    cases p with
    | false =>
      obtain ⟨hQ, ha, -, -, hd⟩ := hT.last_model D hb L.setting hGCH hbf hbs hG
      exact ⟨hQ, hd, iff_of_false Bool.false_ne_true
        (BoundedQSet.not_closedPartitionIn_of_avoiding ha)⟩
    | true =>
      have hr : Supplies R fun N Q ↦ PreservesLines N.carrier Q C (Index M.carrier) B X := by
        cases n
        · exact supplies_codes_preservesLines D hb' L.params hb0
        · exact supplies_wide_preservesLines M aleph2In_mem isOrdinal_aleph2In hX
      have ht : Supplies T fun N Q ↦ PreservesLines N.carrier Q C (Index M.carrier) B X := by
        cases sh
        · exact hr
        · exact supplies_withTrees hb hk
            (supplies_tree_preservesLines M hk hb C (Index M.carrier) B X) hr
      obtain ⟨hQ, -, -, hd⟩ := withCodes_last_model D hb hT L.setting hGCH hbf hbs hG
      exact ⟨hQ, hd, iff_of_true rfl (L.closedPartitionIn hAll.proper
        (fun _ hγ _ hK ↦ withCodes_preservesLines D hb L.params hf ht hγ hK) hG)⟩
  refine ⟨?_, hcell.1, fits_smallD hcell.2.1 ?_ hcell.2.2⟩
  · cases sh with
    | true =>
      refine iff_of_true rfl ?_
      cases p
      · exact hR.no_souslinTree hb hk D hkf hCH hbf hbs hG
      · exact not_existsBinarySouslinTreeIn_of_trees hb hk hkf hAll hCH
          (small_withCodes D hb hT hCH) (usesTrees_withCodes D hb R hk hf) hbf hbs hG
    | false =>
      have hr : Supplies T PreservesSouslin := by
        cases n
        · exact supplies_task_preservesSouslin D hb'
        · exact supplies_wide_preservesSouslin M _ _
      have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦
        stage (supplies_task_preservesSouslin D hb) hr hγ hK H hH W
          (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG
      exact iff_of_false Bool.false_ne_true
        (not_not_intro ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩)
  · cases n with
    | false =>
      have ht : Supplies T fun N Q ↦ ∀ H (hH : IsGeneric Q H),
          Slalom N.carrier (N.extend Q hH).carrier := by
        cases sh
        · exact supplies_task_slalom D hb'
        · exact supplies_withTrees hb hk (supplies_tree_slalom M hk hb) (supplies_task_slalom D hb')
      have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
        stage (supplies_task_slalom D hb) ht hγ hK H hH) _ (ZFSet.mem_insert _ _) G hG
      exact iff_of_false Bool.false_ne_true (not_not_intro
        (hs.meagreUniformityEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
          (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)))
    | true =>
      refine iff_of_true rfl (hAll.not_meagreUniformity hCH hG ?_)
      refine cofinally_mix hb hk (spec M D hb) sh hf (hbs ∅ small_empty) hI ?_
        (supplies_wide_makesMeagre M _ _)
      intro β hβ hβb
      cases p
      · exact fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
      · exact fun h ↦ ZFSet.notMem_empty _ ((mem_codes hf hβ hβb).mp h).1

end TopologyByExample.Forcing.UniverseProfile.Pattern
