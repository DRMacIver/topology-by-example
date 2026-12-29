/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Formula
public import TopologyByExample.Forcing.Tracked.Iteration.Schedule
import TopologyByExample.Forcing.FarRelationRows.SmallCopy

/-!
# Choosing preparations subject to the countable refinement test

The fixed family of basic open sets is a parameter of the name.
When no suitable preparation exists, the order is trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel ProperIteration NamedOrder NoNewReals CompactPoints.Cells
open PointProduct.Single (aux aux_mem aux_name)
open PartitionForcing (small_mem small_pair)

variable {M : CTM.{u}} {b β B R k z : ZFSet.{u}} (hB : B ∈ M.carrier) (hb : b ∈ M.carrier)

/-- Choose a list whose omitted point meets the refinement test. -/
@[expose] def choice : Choice M (pairs (PartitionForcing.Small M.carrier)) :=
  { firstScheme.choice M hb with
    form := form
    par := fun _ ↦ B
    pure := pure_form
    par_mem := fun _ ↦ hB }

private theorem simple {N : CTM.{u}} (Q : ForcingPoset N.carrier) (h : ∀ p ∈ Q.P, p = ∅) :
    IsCountablyClosedIn N.carrier Q ∧ IsPicIn N.carrier Q := by
  refine ⟨fun f hf _ ↦ ⟨_, Q.one_mem_P, fun n hn ↦ ?_⟩, (trivial_stage h).2.1⟩
  have ht := apply_mem_codomain ((mem_funsIn omega_mem Q.P_mem).mp hf).2 hn
  rw [(h _ ht).trans (h _ Q.one_mem_P).symm]
  exact .refl Q.one_mem_P

theorem supplies_choice : Supplies (choice hB hb).orders.spec fun N Q ↦
    IsCountablyClosedIn N.carrier Q ∧ IsPicIn N.carrier Q := by
  refine FarRelationRows.supplies_of_form _ fun β hβ P _ G hG r hX hr ho h ↦ ?_
  rcases h with h | h
  · have hv : val G (aux b β P.P) ∈ (M.extend P hG).carrier :=
      ⟨_, aux_mem hb (trans aleph2In_mem hβ), aux_name _ _ _, rfl⟩
    have hp := subset_genericExtension P hG.one_mem hB
    obtain ⟨A, -⟩ := (first_iff hX hr ho).mp ((form_iff hr hv hp).mp h)
    exact ⟨A.closed, A.proper.1⟩
  · exact simple _ (FarRelationRows.eq_empty_of_trivial h)

/-- The first choice for the iteration with a fixed family of basic open sets. -/
@[expose] def rule : Schedule.PreparationRule M :=
  ⟨choice hB hb, supplies_choice hB hb⟩

theorem chosen (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h₁ : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (he : val G (aux b β P.P) = R)
    (E : Initial (M.extend P hG).carrier R k z)
    (g : Guard (M.extend P hG).carrier B R k z) :
    ∃ A : Preparation ((choice hB hb).orders.stagePoset P ho hG hβ),
      A.R = R ∧ Guard (M.extend P hG).carrier B A.R A.k A.z := by
  subst R
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hv : val G (aux b β P.P) ∈ (M.extend P hG).carrier :=
    ⟨_, aux_mem hb hβ, aux_name _ _ _, rfl⟩
  have hκ := hsub small_mem
  obtain ⟨r, hr, hor, A, e, ek, ez⟩ := E.exists_order_for hκ (fun _ ha _ hb ↦ small_pair ha hb)
    (powerset_inject_small P hcc hs hG h₁)
  have h := FarRelationRows.form_of_exists (choice hB hb) hβ P ho hcc hs hG
    ⟨r, hr, hor, (form_iff hr hv (hsub hB)).mpr ((first_iff (pairs_mem hκ) hr hor).mpr
      ⟨A, e, by rwa [e, ek, ez]⟩)⟩
  have hm := (choice hB hb).orders.order_mem P ho hG hβ
  exact (first_iff (pairs_mem hκ) hm
    ((choice hB hb).orders.isOrderOn hβ P ho G hG)).mp ((form_iff hm hv (hsub hB)).mp h)

end TopologyByExample.Forcing.Tracked.Selections
