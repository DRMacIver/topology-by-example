/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Choice
public import TopologyByExample.Forcing.Tracked.Iteration.Fusion
public import TopologyByExample.Forcing.CompactChains.Last.Pairs
public import TopologyByExample.Forcing.Tracked.Selections.Prepared
import TopologyByExample.Forcing.FarRelationRows.Alternation

/-!
# Two stages for a list with the countable refinement property

The first stage selects a preparation with the extra condition on its
omitted point. The joint closure of the prepared levels then makes the
ordinary point order available at the second stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel ProperIteration StageReflect FarRelationRows CompactPoints.Cells

variable {M : CTM.{u}} {T : Space.{u}} {b R β k z I : ZFSet.{u}}
  (ht : T.Internal M.carrier) (hb : b ∈ M.carrier)

/-- The iteration for the thinning principle. -/
abbrev iteration := Schedule.iteration ht hb (rule ht.b_mem hb)

variable (hCH : CHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (full (iteration ht hb)) G)
  (hβ : β ∈ aleph2In M.carrier) (hl : IsLimitOrdinal β)
  (hs : insert β β ∈ aleph2In M.carrier)

include hCH hl

/-- The first stage gives joint closure unless a free sequence has appeared. -/
theorem prepares (hv : relationAt hb hG β = R) (E : Initial (stage hG hβ).carrier R k z)
    (g : Guard (stage hG hβ).carrier T.B R k z)
    (hT : T.Good (stage hG hβ).carrier) (hX : T.X = aleph1In (stage hG hβ).carrier)
    (hc : T.Close (stage hG hβ).carrier) (hL : Space.Stable (stage hG hβ).carrier T.Good)
    (hn : NoFree (stage hG hs).carrier R) :
    ∃ k I, Prepared (stage hG hs).carrier R k I ∧ Joint (stage hG hs).carrier T R k I := by
  have hK := generic_upTo hG hβ
  let P := rule ht.b_mem hb
  have ha := (Schedule.pic ht hb P).chStages hCH
  have hm := Schedule.first ht hb P (ZFSet.mem_sep.mpr ⟨hβ, hl⟩)
  obtain ⟨A, hA, hguard⟩ : ∃ A : Preparation ((csIterStageQ M (iteration ht hb) hβ).eval hK),
      A.R = R ∧ Guard (stage hG hβ).carrier T.B A.R A.k A.z := by
    rw [(choice ht.b_mem hb).orders.eval_of_sameStage hm hβ hK]
    exact chosen ht.b_mem hb (trans aleph2In_mem hβ) _ rfl
      (csIter_stage_hasAleph2CC _ ha.aleph2CC _) (Schedule.small ht hb P hCH _ _) hK
      (iter_aleph1 ha.proper _ hK) hv E g
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
  rw [CTM.eq_of_carrier_eq he, ← hA] at hn ⊢
  exact prepared A (ha.ch hβ hK) hT hX hc hL hH hn hguard

include hβ in
/-- The free sequence added by the point order persists in the final model. -/
theorem frees (hv : relationAt hb hG (insert β β) = R) (E : Prepared (stage hG hs).carrier R k I)
    (J : Joint (stage hG hs).carrier T R k I)
    (hR : R ⊆ ZFSet.prod (realsIn (stage hG hs).carrier) (realsIn (stage hG hs).carrier)) :
    HasFreeSequenceOver (stage hG hs).carrier (finalModel hG).carrier R := by
  have hK := generic_upTo hG hs
  let P := rule ht.b_mem hb
  have ha := (Schedule.pic ht hb P).chStages hCH
  have hm := Schedule.second ht hb P hβ hl
  obtain ⟨A, hA⟩ : ∃ A : Presentation ((csIterStageQ M (iteration ht hb) hs).eval hK),
      A.R = R := by
    rw [(Schedule.choice ht hb).orders.eval_of_sameStage hm hs hK]
    exact Schedule.chosen ht hb (trans aleph2In_mem hs) _ rfl
      (csIter_stage_hasAleph2CC _ ha.aleph2CC _) (Schedule.small ht hb P hCH _ _) hK
      (iter_aleph1 ha.proper _ hK) hv E J hR
  obtain ⟨H, hH, hsub⟩ := exists_step hG hs
  rw [← hA]
  exact (A.free hH).mono (subset_genericExtension _ hH.one_mem) hsub (fun _ h ↦ h)

end TopologyByExample.Forcing.Tracked.Selections
