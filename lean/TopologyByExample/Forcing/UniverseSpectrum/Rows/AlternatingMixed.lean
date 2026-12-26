/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Alternating
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.Mathias.Real
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.Category
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Alternating iterations with Cohen stages or unsplit sets

Vary the splitting and bounding numbers using Mathias forcing or the forcing with big
families. Cofinally many Cohen stages raise the covering number.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.ProperModels` (Cohen, Mathias and big families) and `FilterMiller.SouslinFree`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel ProperIteration ProperPreservation PartitionForcing FilterMiller

/-- Cohen reals keep the uniformity small and raise the covering number. -/
theorem alternating_cohen : (splitBD true true false).Alternating.{u} := by
  intro M hCH
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  have hA := supplies_cohen_isPicIn M aleph2In_mem ho
  refine ⟨cohenSpec M aleph2In_mem ho, hA, supplies_cohen_addsReal M _ ho, fun G hG ↦ ?_⟩
  have hn := souslinFree_meagreUniformityEqAleph1In hCH
    (supplies_cohen_rowPreserving M aleph2In_mem ho) hG
  have hc := (allPic_souslinFree hA).not_meagreCovering hCH hG
    (supplies_cohen_addsCohen M aleph2In_mem ho).cofinally_left
  exact fits_smallB_largeC
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn) hc
    (iff_of_false Bool.false_ne_true (not_not_intro hn))

/-- Mathias and Cohen reals give large splitting, bounding and covering numbers. -/
theorem alternating_mathias_cohen : (largeB false true false).Alternating.{u} := by
  intro M hCH
  let C := cohenSpec M (mathiasIterSpec M).κ_mem (mathiasIterSpec M).κ_ord
  have hA : Supplies (limitMix (mathiasIterSpec M) C) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
      (supplies_cohen_isPicIn M _ _)
  refine ⟨limitMix (mathiasIterSpec M) C, hA,
    supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
      (supplies_cohen_addsReal M _ _), fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  exact fits_largeBC (iff_of_false Bool.false_ne_true
      (hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_limit))
    (hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_limit)
    (hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_nonlimit)

/-- The iterands with big families preserve small bounding and small covering. -/
theorem alternating_filterMiller : (splitBD false false true).Alternating.{u} := by
  intro M hCH
  refine ⟨FilterMiller.iterSpec M, supplies_isPicIn,
    supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal, fun G hG ↦ ?_⟩
  have hs := (allPic_souslinFree supplies_isPicIn).not_splitting hCH hG
    supplies_addsUnsplit.cofinally_left
  have hr := souslinFree_reaping hCH supplies_isPicIn supplies_preservesPPoints hG
  exact fits_splitBD (iff_of_false Bool.false_ne_true hs) hr.boundingNumberEqAleph1In
    (mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs)
    (iff_of_false Bool.false_ne_true (not_not_intro hr.meagreCoveringEqAleph1In))
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))

/-- Adding Cohen stages to the iterands with big families raises covering and keeps
bounding small. -/
theorem alternating_filterMiller_cohen : (splitBD false true true).Alternating.{u} := by
  intro M hCH
  have hκ := (FilterMiller.iterSpec M).κ_mem
  let C := cohenSpec M hκ (FilterMiller.iterSpec M).κ_ord
  have hA : Supplies (limitMix (FilterMiller.iterSpec M) C) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix supplies_isPicIn (supplies_cohen_isPicIn M _ _)
  have hAr : Supplies (limitMix (FilterMiller.iterSpec M) C) fun N Q ↦
      RowPreservingOn N.carrier Q columnRows lowerRight :=
    supplies_limitMix (supplies_fmPoset.mono fun _ _ h ↦ h ▸
        fmPoset_rowPreservingOn directedRows lowerRight_mem)
      ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _))
  refine ⟨limitMix (FilterMiller.iterSpec M) C, hA,
    supplies_limitMix (supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
      (supplies_cohen_addsReal M _ _), fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hs := hAll.not_splitting hCH hG supplies_addsUnsplit.cofinally_limit
  have hc := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_nonlimit
  have hb : BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
    refine csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ ?_)
      (ZFSet.mem_insert _ _) hG
    by_cases he : γ ∈ evens (aleph2In M.carrier)
    · exact mix_of_mem (evens_mem hκ) hAr hγ he hK
    · exact mix_of_notMem (evens_mem hκ) ((supplies_treePoset_rowPreserving _ _).mono
        fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _)) hγ he hK
  exact fits_smallB_largeC (iff_of_false Bool.false_ne_true hs) hb hc
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))

end TopologyByExample.Forcing.UniverseProfile.Pattern
