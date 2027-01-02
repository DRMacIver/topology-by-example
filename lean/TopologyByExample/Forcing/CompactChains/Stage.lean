/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CompactChains.Common
public import TopologyByExample.Forcing.CompactChains.Formula.Initial
public import TopologyByExample.Forcing.CompactChains.Order
public import TopologyByExample.Forcing.PointChains.Selection

/-!
# Selecting the preparatory and point stages

The two stages read the same name from consecutive entries of the list.
At the first we choose a preparation whenever an appropriate point list
exists. At the second we use any prepared list for the given relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Codex factored out the argument for the trivial preparation under the
direction of Vinicius de Oliveira Rodrigues.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration NamedOrder NoNewReals
open PointProduct.Single (aux)

variable {b β R k z I : ZFSet.{u}} {M : CTM.{u}}

/-- The preparatory order for the specified far relation. -/
def firstScheme : OrderScheme.{u} where
  Matches Q R := ∃ A : Preparation Q, A.R = R
  form := Formula.firstForm
  pure := Formula.pure_firstForm
  holds hX hr ho hR := (Formula.firstForm_iff hr hR).trans (Formula.first_iff hX hr ho)

/-- The point order for the specified far relation. -/
def secondScheme : OrderScheme.{u} where
  Matches Q R := ∃ A : Presentation Q, A.R = R
  form := Formula.form
  pure := Formula.pure_form
  holds hX hr ho hR := (Formula.form_iff hr hR).trans (Formula.selected_iff hX hr ho)

/-- An unassigned preparatory stage is countably closed and has the proper isomorphism condition. -/
theorem trivial_preparation {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (h : ∀ p ∈ Q.P, p = ∅) : IsCountablyClosedIn V Q ∧ IsPicIn V Q := by
  refine ⟨fun _ _ hf _ ↦ ⟨_, Q.one_mem_P, fun n ↦ ?_⟩, (trivial_stage h).2.1⟩
  have ht := apply_mem_codomain hf (zfNat_mem_omega n)
  rw [(h _ ht).trans (h _ Q.one_mem_P).symm]
  exact .refl Q.one_mem_P

theorem supplies_first (hb : b ∈ M.carrier) :
    Supplies (firstScheme.choice M hb).orders.spec fun N Q ↦
      IsCountablyClosedIn N.carrier Q ∧ IsPicIn N.carrier Q := by
  refine firstScheme.supplies hb ?_ (fun _ _ ↦ trivial_preparation)
  rintro N Q R ⟨A, -⟩
  exact ⟨A.closed, A.proper.1⟩

theorem supplies_second (hb : b ∈ M.carrier) :
    Supplies (secondScheme.choice M hb).orders.spec Eligible := by
  refine secondScheme.supplies hb ?_ (fun _ _ ↦ Or.inr)
  exact fun _ _ _ h ↦ .inl ⟨h.choose⟩

variable (hb : b ∈ M.carrier) (hβ : β ∈ M.carrier)
  (P : ForcingPoset M.carrier) (ho : P.one = ∅)
  (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)
  (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
  (he : val G (aux b β P.P) = R)

include hcc hs h1 he

theorem chosen_first (E : Initial (M.extend P hG).carrier R k z) :
    ∃ A : Preparation ((firstScheme.choice M hb).orders.stagePoset P ho hG hβ), A.R = R :=
  firstScheme.chosen hb hβ P ho hcc hs hG h1 he fun hκ hp hi ↦
    E.exists_order hκ hp hi

theorem chosen_second (E : Prepared (M.extend P hG).carrier R k I)
    (hR : R ⊆ ZFSet.prod (realsIn (M.extend P hG).carrier) (realsIn (M.extend P hG).carrier)) :
    ∃ A : Presentation ((secondScheme.choice M hb).orders.stagePoset P ho hG hβ), A.R = R :=
  secondScheme.chosen hb hβ P ho hcc hs hG h1 he fun hκ hp hi ↦
    E.exists_order hκ hp hi hR

end TopologyByExample.Forcing.CompactPoints.Cells
