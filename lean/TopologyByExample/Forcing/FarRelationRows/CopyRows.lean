/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.TreeIterand
public import TopologyByExample.Forcing.FarRelationRows.Uniformity
public import TopologyByExample.Forcing.FarRelationRows.NoQSet
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Row preserving copies, and iterations with free sequences and without `Q`-sets

* A poset with reductions to countable elementary submodels is row preserving, for rows indexed by
  any set.
* If the copies of the iterands of `A` are row preserving, then so are all iterands of
  `withFree B A` (`rowPreserving_withFree`), and there is no uncountable `Q`-set in the last model
  (`not_existsQSetIn_withFree`).
* This applies to `withTree B A` if all iterands of `A` are totally proper or countable
  (`not_existsQSetIn_withTree`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect NamedOrder SymmetricSystems
open RowHitting (TotallyProper HasReductions)
open IndexedRows (rowPreserving_of_hasReductions)

variable {M : CTM.{u}}

/-- **Small copies are row preserving** if the posets are totally proper or countable. -/
theorem supplies_copy_indexedRowPreserving {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ IsCountableIn N.carrier Q.P) :
    Supplies (copyChoice A).orders.spec fun N Q ↦ IndexedRows.RowPreserving N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · obtain ⟨Q, -, h₁, h₂, h₃⟩ := A.stage_forced β hβ P ho
    rw [copy_form_iff hβ P ho hG Q h₁ h₂] at h
    obtain ⟨⟨π, C⟩, -, ht⟩ := (copyF_iff hX hr hor _).mp h
    rcases hA β hβ P ho Q h₁ h₂ h₃ G hG with hQ | hQ
    · exact IndexedRows.rowPreserving_of_totallyProper (ht hQ)
    · exact rowPreserving_of_hasReductions (IsCopy.hasReductions_of_countable C hQ)
  · exact IndexedRows.rowPreserving_of_totallyProper (totallyProper_trivial h)

variable (B : Book M) {A : CSIterSpec M (aleph2In M.carrier)}

/-- **All iterands are row preserving** if the copies of the iterands of `A` are. -/
theorem rowPreserving_withFree
    (hA : Supplies (copyChoice A).orders.spec fun N Q ↦ IndexedRows.RowPreserving N.carrier Q)
    (γ : ZFSet.{u}) (hγ : γ ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M (withFree B A) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    IndexedRows.RowPreserving (M.extend _ hK).carrier
      ((csIterStageQ M (withFree B A) hγ).eval hK) := by
  by_cases h : γ ∈ limits M
  · exact stage_limit (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) hγ hK
      (supplies_inf_totallyProper.mono fun _ _ h ↦ IndexedRows.rowPreserving_of_totallyProper h) h
  by_cases h' : γ ∈ nexts M
  · exact IndexedRows.rowPreserving_of_totallyProper (withFree_totallyProper hγ hK h h')
  · exact stage_rest (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) hγ hK hA h h'

/-- **No uncountable `Q`-sets with free sequences.** If the iterands of `A` satisfy the isomorphism
condition and their copies are row preserving, then there is no uncountable `Q`-set in the last
model of `withFree B A`. -/
theorem not_existsQSetIn_withFree (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hA' : Supplies (copyChoice A).orders.spec fun N Q ↦ IndexedRows.RowPreserving N.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (withFree B A)) G) :
    ¬ ExistsQSetIn (finalModel hG).carrier :=
  not_existsQSetIn_of_rowPreserving (allPic_withFree B hA) hCH (rowPreserving_withFree B hA') hG

/-- **No uncountable `Q`-sets with free sequences and without Souslin trees**, if every iterand of
`A` is totally proper or countable. -/
theorem not_existsQSetIn_withTree (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hA' : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ IsCountableIn N.carrier Q.P)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (withFree B (withTree B A))) G) :
    ¬ ExistsQSetIn (finalModel hG).carrier :=
  not_existsQSetIn_withFree B hCH (supplies_withTree_isPicIn (B := B) hA)
    (supplies_copy_indexedRowPreserving (supplies_mix _
      ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ .inl h.2) hA')) hG

end TopologyByExample.Forcing.FarRelationRows
