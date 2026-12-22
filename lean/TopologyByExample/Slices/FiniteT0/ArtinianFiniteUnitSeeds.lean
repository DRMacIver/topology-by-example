/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPointed
import TopologyByExample.Spaces.SingleBeat
import Mathlib.Tactic.FinCases

/-!
# Four finite contractible orders

The order with one beat point and its dual do not admit contractions
at every basepoint. A fence and a fence with a third lower neighbour
at one maximum do. In either pair one order has dimension at most one
and the other has dimension greater than one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

/-- A contractible finite order of the specified dimension and pointed signs
with neither normality nor extremal disconnectedness. -/
def Seed (d p : Bool) : Prop :=
  ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X) (_ : Topology.IsUpperSet X)
    (_ : Finite X) (_ : ContractibleSpace X), ¬ NormalSpace X ∧ ¬ ExtremallyDisconnected X ∧
    (DimAtMostOneSpace X ↔ d = true) ∧ (Contracts X ↔ p = true)

namespace Seed

/-- Decide strict comparison using the order encoded by the finite table. -/
local instance {c : Code} : DecidableLT c.Space := fun x y ↦
  decidable_of_iff (x ≤ y ∧ ¬ y ≤ x) lt_iff_le_not_ge.symm

private def dual : Code := ⟨[1, 2, 7, 9, 19, 47, 95, 155], by decide +kernel⟩
private def fence : Code := ⟨[1, 2, 7, 10], by decide +kernel⟩
private def fork : Code := ⟨[1, 2, 4, 15, 18], by decide +kernel⟩

private theorem dual_contractible : ContractibleSpace dual.Space := by
  let p : dual.Space := ⟨5, by decide⟩
  apply contractibleSpace_of_dismantles (e := p)
  exact DismantlesAlong.dismantles
    (l := ([3, 7, 4, 1, 0, 6, 2] : List (Fin 8)).map (Code.equivFin (c := dual)).symm)
    (by decide +kernel)

private theorem dual_fails : ¬ Contracts dual.Space := by
  intro h
  let e : dual.Space := ⟨3, by decide⟩
  have he : ∀ x : dual.Space, IsBeatPoint x → x = e := by decide +kernel
  have := subsingleton_of_pointed_contraction e he (h e)
  exact (by decide : (⟨0, by decide⟩ : dual.Space) ≠ ⟨1, by decide⟩) (Subsingleton.elim _ _)

private theorem fence_contracts : Contracts fence.Space := by
  have h : ∀ j : Fin 4, Dismantles (Finset.univ : Finset fence.Space)
      {(Code.equivFin (c := fence)).symm j} := by
    intro j
    fin_cases j
    · exact DismantlesAlong.dismantles
        (l := ([3, 1, 2] : List (Fin 4)).map (Code.equivFin (c := fence)).symm)
        (by decide +kernel)
    · exact DismantlesAlong.dismantles
        (l := ([0, 2, 3] : List (Fin 4)).map (Code.equivFin (c := fence)).symm)
        (by decide +kernel)
    · exact DismantlesAlong.dismantles
        (l := ([0, 3, 1] : List (Fin 4)).map (Code.equivFin (c := fence)).symm)
        (by decide +kernel)
    · exact DismantlesAlong.dismantles
        (l := ([0, 2, 1] : List (Fin 4)).map (Code.equivFin (c := fence)).symm)
        (by decide +kernel)
  exact fun p ↦ (pointed_contraction_iff_dismantles p).mpr (h (Code.equivFin p))

private theorem fork_contracts : Contracts fork.Space := by
  have h : ∀ j : Fin 5, Dismantles (Finset.univ : Finset fork.Space)
      {(Code.equivFin (c := fork)).symm j} := by
    intro j
    fin_cases j
    · exact DismantlesAlong.dismantles
        (l := ([2, 4, 1, 3] : List (Fin 5)).map (Code.equivFin (c := fork)).symm)
        (by decide +kernel)
    · exact DismantlesAlong.dismantles
        (l := ([2, 0, 3, 4] : List (Fin 5)).map (Code.equivFin (c := fork)).symm)
        (by decide +kernel)
    · exact DismantlesAlong.dismantles
        (l := ([0, 4, 1, 3] : List (Fin 5)).map (Code.equivFin (c := fork)).symm)
        (by decide +kernel)
    · exact DismantlesAlong.dismantles
        (l := ([2, 0, 4, 1] : List (Fin 5)).map (Code.equivFin (c := fork)).symm)
        (by decide +kernel)
    · exact DismantlesAlong.dismantles
        (l := ([2, 0, 3, 1] : List (Fin 5)).map (Code.equivFin (c := fork)).symm)
        (by decide +kernel)
  exact fun p ↦ (pointed_contraction_iff_dismantles p).mpr (h (Code.equivFin p))

private theorem from_code {d p : Bool} (c : Code) (hc : ContractibleSpace c.Space)
    (h : c.checkNormal = false ∧ c.checkExtremallyDisconnected = false ∧
      c.checkDimAtMostOne = d) (hp : Contracts c.Space ↔ p = true) : Seed d p := by
  refine ⟨c.Space, inferInstance, inferInstance, inferInstance, inferInstance, hc, ?_, ?_, ?_, hp⟩
  · rw [← Code.checkNormal_eq_true_iff, h.1]
    exact Bool.false_ne_true
  · rw [← Code.checkExtremallyDisconnected_eq_true_iff, h.2.1]
    exact Bool.false_ne_true
  · rw [← Code.checkDimAtMostOne_eq_true_iff, h.2.2]

/-- Each pair of signs occurs already on at most eight points. -/
theorem exists_seed (d p : Bool) : Seed d p := by
  cases p <;> cases d
  · exact from_code SingleBeat.code SingleBeat.contractible (by decide +kernel)
      (iff_of_false SingleBeat.not_pointed Bool.false_ne_true)
  · exact from_code dual dual_contractible (by decide +kernel)
      (iff_of_false dual_fails Bool.false_ne_true)
  · let : Nonempty fork.Space := ⟨⟨0, by decide⟩⟩
    exact from_code fork (PointedContractions.contractible fork_contracts)
      (by decide +kernel)
      (iff_of_true fork_contracts rfl)
  · let : Nonempty fence.Space := ⟨⟨0, by decide⟩⟩
    exact from_code fence (PointedContractions.contractible fence_contracts)
      (by decide +kernel)
      (iff_of_true fence_contracts rfl)

end Seed

end TopologyByExample.FinitePoset.Extended
