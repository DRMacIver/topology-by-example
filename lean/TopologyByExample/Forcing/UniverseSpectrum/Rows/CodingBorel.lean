/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Coding
import TopologyByExample.Forcing.BoundedQSet.NoSouslin
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import all TopologyByExample.Forcing.CreatureTower.Final
import TopologyByExample.Forcing.LaverAlternation.Iteration
import all TopologyByExample.Forcing.MeasuredModel.Final
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep

/-!
# Coding under Borel's conjecture

The tower construction keeps splitting large. Its odd stages allow optional
tree forcing. Alternation with measured creatures gives small splitting and
uses a choice of alternation for the tree entry.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.CreatureTower.Model` and `Forcing.MeasuredModel.Rows`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureTower CreatureQSet

open SplittingAlong in
/-- Borel's conjecture and a large splitting number, coding along a tower. -/
theorem codes_borel_tower (sh : Bool) : (largeB false false true).Codes.{u} sh := by
  rintro M hGCH ⟨W, hW, hWT⟩
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D, ⟨F⟩⟩ := exists_splittingAlong M hGCH
  obtain ⟨b, hb, hbf, hbs, hbe⟩ := exists_oddBook_empty hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hf := isFunction_of_isFunc hbf
  let T := if sh then withTrees hb hk (millerIterSpec M) else millerIterSpec M
  have hT : IsPartner T := by
    cases sh
    · exact isPartner_miller
    · exact isPartner_trees hb hk
  refine CodeStep.of_small rfl
    (csIterPoset M (F.iter hb T) (ZFSet.mem_insert _ _)) fun G hG ↦ ?_
  obtain ⟨hQ, hB, -, -, hb', hs, -⟩ := hT.last_model hb hGCH hbf hbs hG
  refine ⟨?_, hQ, fits_borel (iff_of_false Bool.false_ne_true hs) hb' hB⟩
  cases sh with
  | false =>
    have hS := hT.preserves_souslin hb
      (supplies_miller.mono fun N _ h ↦ h ▸ CreatureModel.preservesSouslin_miller N) hG hW hWT
    exact iff_of_false Bool.false_ne_true
      (not_not_intro ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩)
  | true =>
    refine iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT.allPic hb) hCH
      (hT.small_conditions hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hbf (fun x hx α hα ↦ ?_) hG)
    · have he : β ∉ evens (aleph2In M.carrier) := fun he ↦
        ZFSet.notMem_empty _ (hbe β he c hc ▸ h0)
      have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
      have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
      refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
      · exact (csIterStageQ_QP _ hβ).trans (by
          simp only [SplittingAlong.iter, towerIter, oddSpec, T, ite_true, withTrees, mix,
            ite_eq_right he, ite_eq_right hs, ite_eq_left ht]
          rfl)
      · exact (csIterStageQ_Qle _ hβ).trans (by
          simp only [SplittingAlong.iter, towerIter, oddSpec, T, ite_true, withTrees, mix,
            ite_eq_right he, ite_eq_right hs, ite_eq_left ht]
          rfl)
      · exact (csIterStageQ_Qone _ hβ).trans (by
          simp only [SplittingAlong.iter, towerIter, oddSpec, T, ite_true, withTrees, mix,
            ite_eq_right he, ite_eq_right hs, ite_eq_left ht]
          rfl)
    · obtain ⟨β, hβ, hαβ, -, h⟩ := hbs x hx α hα
      exact ⟨β, hβ, hαβ, h⟩

open LaverAlternation MeasuredModel in
/-- Borel's conjecture with small splitting, using measured creatures. -/
theorem codes_borel_measured (sh : Bool) : (largeB true false true).Codes.{u} sh := by
  rintro M hGCH ⟨W, hW, hWT⟩
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨U, D, F, s, hs, hD, hF⟩ := exists_isMeasured hCH
  obtain ⟨S, hS, hT⟩ : ∃ S, IsAlternation F S ∧ ∀ G
      (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh with
    | false =>
      obtain ⟨S, hS, hT⟩ := exists_alternation_souslin hGCH F
      exact ⟨S, hS, fun G hG ↦ iff_of_false Bool.false_ne_true
        (not_not_intro ⟨W, subset_genericExtension _ hG.one_mem hW, hT W hW hWT G hG⟩)⟩
    | true =>
      obtain ⟨S, hS, hT⟩ := exists_alternation_noSouslin hGCH F
      exact ⟨S, hS, fun G hG ↦ iff_of_true rfl (hT G hG)⟩
  refine CodeStep.of_small rfl (csIterPoset M S (ZFSet.mem_insert _ _)) fun G hG ↦ ?_
  obtain ⟨hs, hB⟩ := splitting_and_borel splittingKeeps hCH hD hF hS hG
  obtain ⟨hQ, -, hb, -⟩ := hS.last G hG
  exact ⟨hT G hG, hQ, fits_borel (iff_of_true rfl hs) hb hB⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
