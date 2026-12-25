/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Alternating
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.ProperModels.HechlerPoset
import TopologyByExample.Forcing.ProperModels.NarrowPoset
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Five iterands alternating with the tree poset

Use Mathias and Laver to vary splitting under Borel's conjecture. With small splitting
we can replace Laver by Hechler, narrow-set or Miller forcing to vary the other bounds.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.ProperModels.LaverPropertyModels` and `Forcing.ProperModels.SplittingModels`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel ProperIteration ProperPreservation

/-- Mathias gives Borel's conjecture and a large splitting number. -/
theorem alternating_mathias : (largeB false false true).Alternating.{u} := by
  intro M hCH
  have hA : Supplies (mathiasIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias
  refine ⟨mathiasIterSpec M, hA, supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _,
    fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  exact fits_borel
    (iff_of_false Bool.false_ne_true
      (hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_left))
    (hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_left)
    (borelIn_alternate_treePoset _ _ hCH hA supplies_mathias_hasLaverProperty
      supplies_mathias_addsAvoiding hG)

/-- Laver gives Borel's conjecture and a small splitting number. -/
theorem alternating_laver : (largeB true false true).Alternating.{u} := by
  intro M hCH
  have hA : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  refine ⟨laverIterSpec M, hA, supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _,
    fun G hG ↦ ?_⟩
  exact fits_borel (iff_of_true rfl (laver_treePoset_splittingNumberEqAleph1In _ _ hCH hG))
    ((allPic_souslinFree hA).not_bounding hCH hG supplies_laver_addsDominating.cofinally_left)
    (borelIn_alternate_treePoset _ _ hCH hA supplies_laver_hasLaverProperty
      supplies_laver_addsAvoiding hG)

/-- Hechler gives large bounding and covering numbers. -/
theorem alternating_hechler : (largeB true true false).Alternating.{u} := by
  intro M hCH
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_hechler_isPicIn M hκ ho
  refine ⟨hechlerSpec M hκ ho, hA, supplies_hechler_addsReal M hκ ho, fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  exact fits_largeBC (iff_of_true rfl (hechler_treePoset_splittingNumberEqAleph1In hκ ho hCH hG))
    (hAll.not_bounding hCH hG (supplies_hechler_addsDominating M hκ ho).cofinally_left)
    (hAll.not_meagreCovering hCH hG (supplies_hechler_addsCohen M hκ ho).cofinally_left)

/-- The narrow sets give small bounding but large covering. -/
theorem alternating_narrow : (splitBD true true true).Alternating.{u} := by
  intro M hCH
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_narrow_isPicIn M hκ ho
  refine ⟨narrowSpec M hκ ho, hA, supplies_narrow_addsReal M hκ ho, fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  obtain ⟨hb, hs⟩ := narrow_treePoset_bounding_splitting M hκ ho hCH hG
  exact fits_smallB_largeC (iff_of_true rfl hs) hb
    (hAll.not_meagreCovering hCH hG (supplies_narrow_addsCohen M hκ ho).cofinally_left)
    (iff_of_true rfl
      (hAll.not_meagreUniformity hCH hG (supplies_narrow_makesMeagre M hκ ho).cofinally_left))

/-- Miller raises only the dominating number. -/
theorem alternating_miller : (splitBD true false false).Alternating.{u} := by
  intro M hCH
  have hA : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  refine ⟨millerIterSpec M, hA, supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _,
    fun G hG ↦ ?_⟩
  have hn := souslinFree_meagreUniformityEqAleph1In hCH
    (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller) hG
  have hcov := meagreCoveringEqAleph1In_alternate_treePoset _ _ hCH hA
    supplies_miller_hasLaverProperty hG
  exact fits_splitBD (iff_of_true rfl
      (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn)
    ((allPic_souslinFree hA).not_dominating hCH hG supplies_miller_addsUnbounded.cofinally_left)
    (iff_of_false Bool.false_ne_true (not_not_intro hcov))
    (iff_of_false Bool.false_ne_true (not_not_intro hn))

end TopologyByExample.Forcing.UniverseProfile.Pattern
