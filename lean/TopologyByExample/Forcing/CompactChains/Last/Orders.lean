/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Last.Pairs
import TopologyByExample.Forcing.FarRelationRows.Alternation

/-!
# The two consecutive orders

The first order arranges the decreasing closed sets used by the
second. Unless the relation already has a free sequence, the second
order adds one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration StageReflect FarRelationRows

variable {M : CTM.{u}} {b R β k z I : ZFSet.{u}} (hb : b ∈ M.carrier)
  (hCH : CHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (full (iteration hb)) G)
  (hβ : β ∈ aleph2In M.carrier) (hl : IsLimitOrdinal β)
  (hs : insert β β ∈ aleph2In M.carrier)

include hCH hl

/-- The first stage gives the prepared family at the immediately following stage. -/
theorem prepares (hv : relationAt hb hG β = R) (E : Initial (stage hG hβ).carrier R k z)
    (hn : NoFree (stage hG hs).carrier R) :
    ∃ k I, Prepared (stage hG hs).carrier R k I := by
  have hK := generic_upTo hG hβ
  have hAll : AllPic (iteration hb) := pic hb
  have hm := same_first hb (ZFSet.mem_sep.mpr ⟨hβ, hl⟩)
  obtain ⟨A, hA⟩ : ∃ A : Preparation ((csIterStageQ M (iteration hb) hβ).eval hK), A.R = R := by
    rw [(firstScheme.choice M hb).orders.eval_of_sameStage hm hβ hK]
    exact chosen_first hb (trans aleph2In_mem hβ) _ rfl
      (csIter_stage_hasAleph2CC _ (hAll.aleph2CC hCH) _) (small_conditions hb hCH _ _) hK
      (iter_aleph1 hAll.proper _ hK) hv E
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
  have he' := CTM.eq_of_carrier_eq he
  rw [he', ← hA] at hn ⊢
  exact A.prepared ((hAll.chStages hCH).ch hβ hK) hH hn

include hβ in
/-- The second stage gives a free sequence which remains free in the last model. -/
theorem frees (hv : relationAt hb hG (insert β β) = R)
    (E : Prepared (stage hG hs).carrier R k I)
    (hR : R ⊆ ZFSet.prod (realsIn (stage hG hs).carrier) (realsIn (stage hG hs).carrier)) :
    HasFreeSequenceOver (stage hG hs).carrier (finalModel hG).carrier R := by
  have hK := generic_upTo hG hs
  have hAll : AllPic (iteration hb) := pic hb
  have hm := same_second hb hβ hl
  obtain ⟨A, hA⟩ : ∃ A : Presentation ((csIterStageQ M (iteration hb) hs).eval hK), A.R = R := by
    rw [(secondScheme.choice M hb).orders.eval_of_sameStage hm hs hK]
    exact chosen_second hb (trans aleph2In_mem hs) _ rfl
      (csIter_stage_hasAleph2CC _ (hAll.aleph2CC hCH) _) (small_conditions hb hCH _ _) hK
      (iter_aleph1 hAll.proper _ hK) hv E hR
  obtain ⟨H, hH, hsub⟩ := exists_step hG hs
  rw [← hA]
  exact (A.free hH).mono (subset_genericExtension _ hH.one_mem) hsub (fun _ h ↦ h)

end TopologyByExample.Forcing.CompactPoints.Cells
