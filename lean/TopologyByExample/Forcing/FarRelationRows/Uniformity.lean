/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.NoTree
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.SouslinFree.Countable.Meagre
import TopologyByExample.Forcing.Universe.Splitting

/-!
# A nonmeagre set of size `ℵ₁` in the last model

If every iterand of `A` is totally proper or countable, then all iterands of the iteration
`withFree B (withTree B A)` are row preserving. So there is a nonmeagre set of size `ℵ₁` in the last
model. With Cohen forcing for `A` we get a model in which every splitting relation of being far has
a free sequence of length `ω₁`, there are no Souslin trees, `𝔠 = ℵ₂`, `non(ℳ) = ℵ₁` and
`cov(ℳ) > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect NamedOrder RowHitting SymmetricSystems

variable {M : CTM.{u}}

/-- The iterand which adds a generic filter for the infinite sets is totally proper. -/
theorem supplies_inf_totallyProper :
    Supplies (infChoice M).orders.spec fun N Q ↦ TotallyProper N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · exact ((copyF_iff hX hr hor (infPoset _)).mp (inf_form_iff.mp h)).2.2
      (totallyProper_of_isCountablyClosedIn infPoset_isCountablyClosed)
  · exact totallyProper_trivial h

/-- **Small copies are row preserving** if the posets are totally proper or countable. -/
theorem supplies_copy_rowPreserving {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ IsCountableIn N.carrier Q.P) :
    Supplies (copyChoice A).orders.spec fun N Q ↦ RowPreserving N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · obtain ⟨Q, -, h₁, h₂, h₃⟩ := A.stage_forced β hβ P ho
    rw [copy_form_iff hβ P ho hG Q h₁ h₂] at h
    obtain ⟨⟨π, C⟩, -, ht⟩ := (copyF_iff hX hr hor _).mp h
    rcases hA β hβ P ho Q h₁ h₂ h₃ G hG with hQ | hQ
    · exact (ht hQ).rowPreserving
    · exact IsCopy.rowPreserving_of_countable C hQ
  · exact (totallyProper_trivial h).rowPreserving

variable (B : Book M) {A : CSIterSpec M (aleph2In M.carrier)}

/-- **There is a nonmeagre set of size `ℵ₁` in the last model.** -/
theorem meagreUniformityEqAleph1In_withTree (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ IsCountableIn N.carrier Q.P)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (withFree B (withTree B A))) G) :
    MeagreUniformityEqAleph1In (finalModel hG).carrier := by
  have hT : Supplies (withTree B A) fun N Q ↦
      TotallyProper N.carrier Q ∨ IsCountableIn N.carrier Q.P :=
    supplies_mix _ ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ .inl h.2) hA
  refine csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ ?_)
    (ZFSet.mem_insert _ _) hG
  by_cases h : γ ∈ limits M
  · exact stage_limit (Φ := fun N Q ↦ RowPreserving N.carrier Q) hγ hK
      (supplies_inf_totallyProper.mono fun _ _ h ↦ h.rowPreserving) h
  by_cases h' : γ ∈ nexts M
  · exact (withFree_totallyProper hγ hK h h').rowPreserving
  · exact stage_rest (Φ := fun N Q ↦ RowPreserving N.carrier Q) hγ hK
      (supplies_copy_rowPreserving hT) h h'

/-! ### Cohen forcing -/

/-- The Cohen iterands are countable. -/
theorem supplies_cohen_countable : Supplies (cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    fun N Q ↦ IsCountableIn N.carrier Q.P :=
  (cohenBounded M).supplies _ _ fun N hN ↦ by
    rw [cohenBounded_P hN]
    exact isCountableIn_rndBinSeqs

/-- **Free sequences without Souslin trees, with Cohen reals.** There are a model `M` of GCH and an
iteration with Cohen forcing, such that in the last model every splitting relation of being far has
a free sequence of length `ω₁`, there are no Souslin trees, `𝔠 = ℵ₂`, `non(ℳ) = 𝔰 = 𝔟 = ℵ₁`,
`cov(ℳ) > ℵ₁` and `𝔡 > ℵ₁`. -/
theorem exists_cohen_freeSequences_noTree :
    ∃ (M : CTM.{u}) (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (full
        (withFree B (withTree B (cohenSpec M aleph2In_mem isOrdinal_aleph2In)))) G),
      GCHIn M.carrier ∧ SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
        ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier ∧
          ContinuumEqAleph2In (finalModel hG).carrier ∧
            MeagreUniformityEqAleph1In (finalModel hG).carrier ∧
              SplittingNumberEqAleph1In (finalModel hG).carrier ∧
                BoundingNumberEqAleph1In (finalModel hG).carrier ∧
                  ¬ MeagreCoveringEqAleph1In (finalModel hG).carrier ∧
                    ¬ DominatingNumberEqAleph1In (finalModel hG).carrier := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨B⟩ := exists_book M hD
  have hA := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hA' := supplies_withTree_isPicIn (B := B) hA
  obtain ⟨G, hG, -⟩ := exists_generic M (full (withFree B (withTree B
    (cohenSpec M aleph2In_mem isOrdinal_aleph2In)))) (ForcingPoset.one_mem_P _)
  have hAll := allPic_withFree B hA'
  have hn := meagreUniformityEqAleph1In_withTree B hCH
    (supplies_cohen_countable.mono fun _ _ h ↦ .inr h) hG
  have hcov := hAll.not_meagreCovering hCH hG (cofinally_withTree hA hGCH supplies_cohen_small
    (supplies_cohen_addsCohen M _ _) passesToCopies_addsCohen)
  exact ⟨M, B, G, hG, hGCH, splittingFarHasFreeSequenceIn_withFree B hA' hGCH hG,
    noSouslinTree_withTree hA hGCH hG, hAll.continuumEqAleph2In hCH hG
      (cofinally_withTree hA hGCH supplies_cohen_small (supplies_cohen_addsReal M _ _)
        passesToCopies_addsReal), hn,
    meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn,
    meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn, hcov,
    mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov⟩

end TopologyByExample.Forcing.FarRelationRows
