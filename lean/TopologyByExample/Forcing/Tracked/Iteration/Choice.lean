/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Iteration.Formula
public import TopologyByExample.Forcing.CompactChains.Stage
import TopologyByExample.Forcing.CompactPoints.Small
import TopologyByExample.Forcing.FarRelationRows.SmallCopy

/-!
# Selecting the point order

Every selected point order either satisfies joint closure or is trivial.
When a prepared list with joint closure is available, the selected order
has a presentation for the listed relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Schedule

open TransitiveModel ProperIteration NamedOrder CompactPoints.Cells
open PointProduct.Single (aux aux_mem aux_name)
open PartitionForcing (small_mem small_pair)

variable {M : CTM.{u}} {T : Space.{u}} {b β R k I : ZFSet.{u}}
  (hT : T.Internal M.carrier) (hb : b ∈ M.carrier)

/-- Choose the point order using the tracked space as a fixed parameter. -/
@[expose] def choice : Choice M (pairs (PartitionForcing.Small M.carrier)) :=
  { secondScheme.choice M hb with
    form := form
    par := params T
    pure := pure_form
    par_mem := params_mem hT }

/-- A presentation with joint closure, or an order consisting of the empty set. -/
@[expose] def Allowed (T : Space.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  (∃ A : Presentation Q, Joint N.carrier T A.R A.k A.I) ∨ ∀ p ∈ Q.P, p = ∅

theorem Allowed.eligible {N : CTM.{u}} {Q : ForcingPoset N.carrier} (h : Allowed T N Q) :
    Eligible N Q :=
  h.imp_left fun ⟨A, _⟩ ↦ ⟨A⟩

theorem supplies_choice : Supplies (choice hT hb).orders.spec (Allowed T) := by
  refine FarRelationRows.supplies_of_form _ fun β hβ P _ G hG r hX hr ho h ↦ ?_
  rcases h with h | h
  · have hv : val G (aux b β P.P) ∈ (M.extend P hG).carrier :=
      ⟨_, aux_mem hb (trans aleph2In_mem hβ), aux_name _ _ _, rfl⟩
    have hp (n) := subset_genericExtension P hG.one_mem (params_mem hT n)
    obtain ⟨A, -, J⟩ := (selected_iff hX hr ho).mp ((form_iff hr hv hp).mp h)
    exact .inl ⟨A, J⟩
  · exact .inr (FarRelationRows.eq_empty_of_trivial h)

theorem chosen (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h₁ : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (he : val G (aux b β P.P) = R)
    (E : Prepared (M.extend P hG).carrier R k I)
    (J : Joint (M.extend P hG).carrier T R k I)
    (hR : R ⊆ ZFSet.prod (realsIn (M.extend P hG).carrier) (realsIn (M.extend P hG).carrier)) :
    ∃ A : Presentation ((choice hT hb).orders.stagePoset P ho hG hβ), A.R = R := by
  subst R
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hp (n) := hsub (params_mem hT n)
  have hv : val G (aux b β P.P) ∈ (M.extend P hG).carrier :=
    ⟨_, aux_mem hb hβ, aux_name _ _ _, rfl⟩
  have hκ := hsub small_mem
  obtain ⟨r, hr, hor, ⟨C⟩⟩ := exists_coding hκ (fun _ ha _ hb ↦ small_pair ha hb)
    (powerset_inject_small P hcc hs hG h₁) E.setting.poset
    (E.setting.conds_subset_small E.ch hR)
  have h := FarRelationRows.form_of_exists (choice hT hb) hβ P ho hcc hs hG
    ⟨r, hr, hor, (form_iff hr hv hp).mpr ((selected_iff (pairs_mem hκ) hr hor).mpr
      ⟨⟨_, k, I, E, C⟩, rfl, J⟩)⟩
  have hm := (choice hT hb).orders.order_mem P ho hG hβ
  obtain ⟨A, ha, -⟩ := (selected_iff (pairs_mem hκ) hm
    ((choice hT hb).orders.isOrderOn hβ P ho G hG)).mp ((form_iff hm hv hp).mp h)
  exact ⟨A, ha⟩

end TopologyByExample.Forcing.Tracked.Schedule
