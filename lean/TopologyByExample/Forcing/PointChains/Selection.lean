/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Book
public import TopologyByExample.Forcing.FreePoints.Iterand
import TopologyByExample.Forcing.FarRelationRows.SmallCopy

/-!
# Selecting orders from a list of names

A formula recognises orders suitable for the valuation of the listed
name. If there is such an order, the chosen forcing matches this
valuation. At every stage the order either matches some argument or
has only the largest condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel ProperIteration NamedOrder PointProduct.FreeCopy PointProduct.Single
open PartitionForcing (small_mem small_pair)

/-- A formula specifying an order for a given argument. -/
structure OrderScheme where
  /-- The relation between the forcing order and its parameter. -/
  Matches : ∀ {V : Set ZFSet.{u}} [TransitiveModel V], ForcingPoset V → ZFSet.{u} → Prop
  /-- The formula testing the order relation and parameter in the ground model. -/
  form : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  pure : PureFormula form
  holds : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] {X r T : ZFSet.{u}}
    (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r) (_ : T ∈ V),
    form V (vars r T fun _ ↦ ∅) ↔ Matches (orderPoset hX hr ho) T

namespace OrderScheme

variable (A : OrderScheme.{u}) {b β T : ZFSet.{u}}

/-- Choose a forcing for the name at the current entry of the list. -/
@[expose] def choice (M : CTM.{u}) (hb : b ∈ M.carrier) :
    Choice M (pairs (PartitionForcing.Small M.carrier)) where
  form := A.form
  par := fun _ ↦ ∅
  aux β P _ := aux b β P
  pure := A.pure
  par_mem _ := empty_mem _
  X_mem := pairs_mem small_mem
  X_small := (freeingChoice M).X_small
  empty_mem_X := ZFSet.mem_insert _ _
  aux_mem hβ _ _ := aux_mem hb hβ
  definable_aux := definable_aux hb
  isName_aux _ _ _ := aux_name _ _ _

variable {M : CTM.{u}}

theorem supplies (hb : b ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (matched : ∀ (N : CTM.{u}) (Q : ForcingPoset N.carrier) T, A.Matches Q T → Φ N Q)
    (trivial : ∀ (N : CTM.{u}) (Q : ForcingPoset N.carrier), (∀ p ∈ Q.P, p = ∅) → Φ N Q) :
    Supplies (A.choice M hb).orders.spec Φ := by
  refine FarRelationRows.supplies_of_form _ fun β hβ P _ G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · have ht : val G (aux b β P.P) ∈ (M.extend P hG).carrier :=
      ⟨_, aux_mem hb (trans aleph2In_mem hβ), aux_name _ _ _, rfl⟩
    exact matched _ _ _ ((A.holds hX hr hor ht).mp h)
  · exact trivial _ _ (FarRelationRows.eq_empty_of_trivial h)

theorem chosen (hb : b ∈ M.carrier) (hβ : β ∈ M.carrier)
    (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (he : val G (aux b β P.P) = T)
    (hex : ∀ {κ} (hκ : κ ∈ (M.extend P hG).carrier),
      (∀ a ∈ κ, ∀ b ∈ κ, ZFSet.pair a b ∈ κ) →
      HasInjectionIn (M.extend P hG).carrier (powersetIn (M.extend P hG).carrier
        (aleph1In (M.extend P hG).carrier)) κ →
      ∃ r, ∃ (hr : r ∈ (M.extend P hG).carrier) (hor : IsOrderOn (pairs κ) r),
        A.Matches (orderPoset (pairs_mem hκ) hr hor) T) :
    A.Matches ((A.choice M hb).orders.stagePoset P ho hG hβ) T := by
  subst T
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  obtain ⟨r, hr, hor, D⟩ := hex (hsub small_mem)
    (fun _ ha _ hb ↦ small_pair ha hb) (powerset_inject_small P hcc hs hG h1)
  have ht : val G (aux b β P.P) ∈ (M.extend P hG).carrier :=
    ⟨_, aux_mem hb hβ, aux_name _ _ _, rfl⟩
  have h := FarRelationRows.form_of_exists (A.choice M hb) hβ P ho hcc hs hG
    ⟨r, hr, hor, (A.holds (pairs_mem (hsub small_mem)) hr hor ht).mpr D⟩
  exact (A.holds (hsub (A.choice M hb).X_mem) ((A.choice M hb).orders.order_mem P ho hG hβ)
    ((A.choice M hb).orders.isOrderOn hβ P ho G hG) ht).mp h

end OrderScheme

end TopologyByExample.Forcing.NoNewReals
