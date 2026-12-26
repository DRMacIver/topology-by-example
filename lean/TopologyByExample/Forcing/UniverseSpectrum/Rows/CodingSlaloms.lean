/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Coding
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Tagged
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import all TopologyByExample.Forcing.RandomGuess.Final
import TopologyByExample.Forcing.RandomGuess.MergeTests

/-!
# Coding with small slaloms and Miller forcing

With small slaloms at the coding stages we retain both a nonmeagre set and
a splitting family of size `ℵ₁`. Miller stages supply unbounded reals
arbitrarily late, whether or not we include the tree stages.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.RandomGuess.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open RandomGuess RandomGuess.IsGround

/-- The small-uniformity analogue of coding with splitting and Miller forcing. -/
theorem codes_slaloms (sh : Bool) : (splitBD true false false).Codes.{u} sh := by
  rintro M hGCH ⟨W, hW, hWT⟩
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D⟩ := exists_codingGround M hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hf := isFunction_of_isFunc hbf
  let R := millerIterSpec M
  let T := if sh then withTrees hb hk R else R
  have hT : D.Companion T := by
    cases sh
    · exact companion_miller D
    · exact companion_trees D hb hk
  have hAll := hT.allPic D.ground hb
  refine CodeStep.of_small rfl
    (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) fun G hG ↦ ?_
  let A := (codeDescribed D.ground).spec hb
  have hd := hAll.not_dominating hCH hG
    (cofinally_tasks hb hk A sh hf (hbs ∅ small_empty) supplies_miller_addsUnbounded)
  obtain ⟨hQ, hc, hn, hB, hs, -⟩ := CodingGround.last_model hb hT hGCH hbf hbs hG
    (mt chIn_implies_dominatingNumberEqAleph1In hd)
  refine ⟨?_, hQ, fits_splitBD (iff_of_true rfl hs) hB hd
    (iff_of_false Bool.false_ne_true (not_not_intro hc))
    (iff_of_false Bool.false_ne_true (not_not_intro hn))⟩
  cases sh with
  | true =>
    exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf hAll hCH
      (hT.small_conditions D.ground hb hCH) (usesTrees_mix hb hk A R hf) hbf hbs hG)
  | false =>
    have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦ by
      have hcatch := CodingGround.catching hb hT (ZFSet.mem_insert_of_mem _ hγ) hK
      have hp : PreservesSouslin _ ((csIterStageQ M (D.spec hb T) hγ).eval hK) := by
        by_cases ht : γ ∈ tasks M b
        · obtain ⟨hN, Y, hY, he⟩ := mix_of_mem _ (supplies_code D.ground hb) hγ ht hK
          exact (congrArg (PreservesSouslin _) he).mpr
            (preservesSouslin_codePoset D.ground hN hY hcatch)
        · exact (congrArg (PreservesSouslin _) (mix_of_notMem _ supplies_miller hγ ht hK)).mpr
            (CreatureModel.preservesSouslin_miller _)
      exact hp H hH W (subset_genericExtension _ hK.one_mem hW) hTK)
      hW hWT _ (ZFSet.mem_insert _ _) G hG
    exact iff_of_false Bool.false_ne_true
      (not_not_intro ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩)

end TopologyByExample.Forcing.UniverseProfile.Pattern
