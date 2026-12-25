/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Coding
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Tagged
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.FiniteNorm.Alternate
import all TopologyByExample.Forcing.FiniteNorm.AlternateModel
import all TopologyByExample.Forcing.FiniteNorm.AlternateTrees
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Coding with small bounding and large uniformity

A splitting poset is used at the coding stages. On the other stages Miller
forcing leaves a small splitting family and finite-norm forcing adds unsplit
reals. A separate choice determines whether to include the tree stages.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.CreatureModel.Model`, `Forcing.FiniteNorm.AlternateModel` and
`Forcing.FiniteNorm.Instance`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureModel FiniteNorm

/-- The two combinations of splitting with both choices of Souslin's hypothesis. -/
theorem codes_splitting (s sh : Bool) : (splitBD s false true).Codes.{u} sh := by
  rintro M hGCH ⟨W, hW, hWT⟩
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨F, ⟨U⟩⟩ := FiniteNorm.exists_pair (fun M _ ↦ nonempty_unsplitIteration M) M hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hf := isFunction_of_isFunc hbf
  let R := if s then millerIterSpec M else U.T
  let T := if sh then withTrees hb hk R else R
  have hpart : s = true → F.IsPartner T := by
    rintro rfl
    cases sh
    · exact isPartner_miller F
    · exact isPartner_trees F hb hk
  have hcomp : s = false → IsCompanion F T := by
    rintro rfl
    cases sh
    · exact isCompanion_unsplit U
    · exact isCompanion_trees U hb hk
  have hT : F.IsLocalizing T := by
    cases s
    · exact (hcomp rfl).toIsLocalizing
    · exact (hpart rfl).toIsLocalizing
  have hAll := hT.allPic hb
  refine CodeStep.of_small (by cases s <;> rfl)
    (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) fun G hG ↦ ?_
  have htree : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
    cases sh with
    | true =>
      exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf hAll hCH
        (hT.small_conditions hb hCH) (usesTrees_mix hb hk (F.E.spec hb) R hf) hbf hbs hG)
    | false =>
      have hr : Supplies R PreservesSouslin := by
        cases s
        · exact U.supplies.mono fun _ _ h ↦ h.souslin
        · exact supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N
      have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦
        F.withSplitting_stage hb (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg)
          hr hγ hK H hH W (subset_genericExtension _ hK.one_mem hW) hTK)
        hW hWT _ (ZFSet.mem_insert _ _) G hG
      exact iff_of_false Bool.false_ne_true
        (not_not_intro ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩)
  cases s with
  | true =>
    have hd := hAll.not_dominating hCH hG (cofinally_tasks hb hk (F.E.spec hb) sh hf
      (hbs ∅ small_empty) supplies_miller_addsUnbounded)
    obtain ⟨hQ, hc, hn, hB, hs, -⟩ := (hpart rfl).last_model hb hGCH hbf hbs hG
    exact ⟨htree, hQ, fits_splitBD (iff_of_true rfl hs) hB hd
      (iff_of_false Bool.false_ne_true (not_not_intro hc)) (iff_of_true rfl hn)⟩
  | false =>
    have hcof := cofinally_tasks hb hk (F.E.spec hb) sh hf (hbs ∅ small_empty)
      (U.supplies.mono fun _ _ h ↦ h.unsplit)
    obtain ⟨hQ, hc, hB, hs, -⟩ := (hcomp rfl).last_model hb hGCH hbf hbs hcof hG
    have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
    have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
    exact ⟨htree, hQ, fits_splitBD (iff_of_false Bool.false_ne_true hs) hB hd
      (iff_of_false Bool.false_ne_true (not_not_intro hc)) (iff_of_true rfl hn)⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
