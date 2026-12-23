/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UnseparatedSteps.HechlerSteps
public import TopologyByExample.Forcing.FarRelationRows.Uniformity
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Constructible.DiamondStat

/-!
# Free sequences and steps of towers in one model

Consider the countable support iteration which adds free sequences for guessed relations and
destroys guessed Souslin trees, and which uses the iterands of `A` at the other stages. If every
iterand of `A` is totally proper or has a colouring by natural numbers in which conditions of the
same colour are compatible, then in the last model every increasing `ω₁`-tower has two classes of
steps with disjoint intervals which no set separates. With Hechler forcing as `A` we obtain a model
which also has large bounding and covering numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration StageReflect NamedOrder RowHitting SymmetricSystems
open FarRelationRows

variable {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)}

/-- Small copies of the iterands of `A` are totally proper or have a colouring, if the iterands of
`A` are. -/
theorem supplies_copy_linked
    (hA : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ HasLinkedColouring N.carrier Q) :
    Supplies (copyChoice A).orders.spec fun N Q ↦
      TotallyProper N.carrier Q ∨ HasLinkedColouring N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · obtain ⟨Q, -, h₁, h₂, h₃⟩ := A.stage_forced β hβ P ho
    rw [copy_form_iff hβ P ho hG Q h₁ h₂] at h
    obtain ⟨⟨π, C⟩, -, ht⟩ := (copyF_iff hX hr hor _).mp h
    exact (hA β hβ P ho Q h₁ h₂ h₃ G hG).imp ht fun hQ ↦ hQ.of_isCopy C
  · exact .inl (totallyProper_trivial h)

/-- **Steps of towers in the iteration with free sequences.** -/
theorem unseparatedStepsIn_withTree (B : FarRelationRows.Book M) (hCH : CHIn M.carrier)
    (hp : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hA : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ HasLinkedColouring N.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (withFree B (withTree B A))) G) :
    UnseparatedStepsIn (finalModel hG).carrier := by
  have hT : Supplies (withTree B A) fun N Q ↦
      TotallyProper N.carrier Q ∨ HasLinkedColouring N.carrier Q :=
    supplies_mix _ ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ .inl h.2) hA
  refine unseparatedStepsIn_of_supplies (allPic_withFree B (supplies_withTree_isPicIn hp)) hCH
    (fun γ hγ K hK ↦ ?_) hG
  by_cases h : γ ∈ limits M
  · exact .inl (stage_limit (Φ := fun N Q ↦ TotallyProper N.carrier Q) hγ hK
      supplies_inf_totallyProper h)
  by_cases h' : γ ∈ nexts M
  · exact .inl (withFree_totallyProper hγ hK h h')
  · exact stage_rest (Φ := fun N Q ↦ TotallyProper N.carrier Q ∨ HasLinkedColouring N.carrier Q)
      hγ hK (supplies_copy_linked hT) h h'

/-- **Free sequences and steps of towers with Hechler reals.** There is a model in which every
splitting relation of being far has a free sequence of length `ω₁`, every increasing `ω₁`-tower has
two classes of steps with disjoint intervals which no set separates, and there are no Souslin
trees. It is obtained from a model of GCH by a countable support iteration which uses Hechler
forcing. -/
theorem exists_hechler_freeSequences_steps :
    ∃ (M : CTM.{u}) (B : FarRelationRows.Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (full
        (withFree B (withTree B (hechlerSpec M aleph2In_mem isOrdinal_aleph2In)))) G),
      GCHIn M.carrier ∧ SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
        UnseparatedStepsIn (finalModel hG).carrier ∧
          ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  obtain ⟨B⟩ := exists_book M hD
  have hA := supplies_hechler_isPicIn M aleph2In_mem isOrdinal_aleph2In
  obtain ⟨G, hG, -⟩ := exists_generic M (full (withFree B (withTree B
    (hechlerSpec M aleph2In_mem isOrdinal_aleph2In)))) (ForcingPoset.one_mem_P _)
  exact ⟨M, B, G, hG, hGCH,
    splittingFarHasFreeSequenceIn_withFree B (supplies_withTree_isPicIn (B := B) hA) hGCH hG,
    unseparatedStepsIn_withTree B (gchIn_implies_chIn hGCH) hA
      ((supplies_hechler_hasLinkedColouring _ _).mono fun _ _ h ↦ .inr h) hG,
    noSouslinTree_withTree hA hGCH hG⟩

end TopologyByExample.Forcing.FarQSetRows
