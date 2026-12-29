/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Formula.Choice
public import TopologyByExample.Forcing.PointChains.Order
public import TopologyByExample.Forcing.PointChains.Selection

/-!
# Selecting the forcing for a point family

The auxiliary name specifies the set of points. If a family on those
points has no uncountable free subset, the poset exists under CH. The
choice construction picks such a forcing. At every stage, even when the
auxiliary name does not specify a family, it gives an eligible order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel ProperIteration NamedOrder NoNewReals

variable {b β : ZFSet.{u}}

/-- The order must be a copy for the specified set of points. -/
def diagramScheme : OrderScheme.{u} where
  Matches Q T := ∃ A : Diagram Q, A.points = T
  form := Formula.form
  pure := Formula.pure_form
  holds hX hr ho hT := (Formula.form_iff hr hT).trans (Formula.selected_iff hX hr ho)

/-- Select a named order for the point family at the current entry in the list. -/
def pointChoice (M : CTM.{u}) (hb : b ∈ M.carrier) :
    Choice M (pairs (PartitionForcing.Small M.carrier)) :=
  diagramScheme.choice M hb

variable {M : CTM.{u}}

theorem eligible (hb : b ∈ M.carrier) :
    Supplies (pointChoice M hb).orders.spec Eligible := by
  refine diagramScheme.supplies hb ?_ (fun _ _ ↦ Or.inr)
  exact fun _ _ _ h ↦ .inl ⟨h.choose⟩

theorem chosen_diagram (hb : b ∈ M.carrier) (hβ : β ∈ M.carrier)
    (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hCH : CHIn (M.extend P hG).carrier)
    {T F : ZFSet.{u}} (he : val G (aux b β P.P) = T)
    (hT : T ∈ (M.extend P hG).carrier) (hF : F ∈ (M.extend P hG).carrier)
    (hf : IsPointFamilyIn (M.extend P hG).carrier T F)
    (hno : ∀ D ∈ (M.extend P hG).carrier, D ⊆ T → IsFreeIn D →
      IsCountableIn (M.extend P hG).carrier D) :
    ∃ A : Diagram ((pointChoice M hb).orders.stagePoset P ho hG hβ), A.points = T := by
  exact diagramScheme.chosen hb hβ P ho hcc hs hG h1 he
    fun hκ hp hi ↦ exists_order hCH hκ hp hi hT hF hf hno

end TopologyByExample.Forcing.PointProduct.Single
