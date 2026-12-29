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
  {S : CSIterSpec M (aleph2In M.carrier)} (P : Paired hb S)
  (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}

namespace Paired

variable {hb} (hG : IsGeneric (full S) G)
  (hβ : β ∈ aleph2In M.carrier) (hl : IsLimitOrdinal β)
  (hs : insert β β ∈ aleph2In M.carrier)

include hCH hl

/-- The first stage gives the prepared family at the immediately following stage. -/
theorem prepares (hv : relationAt hb hG β = R) (E : Initial (stage hG hβ).carrier R k z)
    (hn : NoFree (stage hG hs).carrier R) :
    ∃ k I, Prepared (stage hG hs).carrier R k I ∧ P.test (stage hG hs).carrier R k I := by
  have hK := generic_upTo hG hβ
  have hm := P.first (ZFSet.mem_sep.mpr ⟨hβ, hl⟩)
  obtain ⟨A, hA⟩ : ∃ A : Preparation ((csIterStageQ M S hβ).eval hK), A.R = R := by
    rw [(firstScheme.choice M hb).orders.eval_of_sameStage hm hβ hK]
    exact chosen_first hb (trans aleph2In_mem hβ) _ rfl
      (csIter_stage_hasAleph2CC _ (P.pic.aleph2CC hCH) _) (P.small hCH _ _) hK
      (iter_aleph1 P.pic.proper _ hK) hv E
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
  have he' := CTM.eq_of_carrier_eq he
  rw [he', ← hA] at hn ⊢
  exact P.prepare hβ hK A ((P.pic.chStages hCH).ch hβ hK) hH hn

include hβ in
/-- The second stage gives a free sequence which remains free in the last model. -/
theorem frees (hv : relationAt hb hG (insert β β) = R)
    (E : Prepared (stage hG hs).carrier R k I) (t : P.test (stage hG hs).carrier R k I)
    (hR : R ⊆ ZFSet.prod (realsIn (stage hG hs).carrier) (realsIn (stage hG hs).carrier)) :
    HasFreeSequenceOver (stage hG hs).carrier (finalModel hG).carrier R := by
  have hK := generic_upTo hG hs
  obtain ⟨A, hA⟩ := P.select hβ hl hs hK
    (csIter_stage_hasAleph2CC _ (P.pic.aleph2CC hCH) _) (P.small hCH _ _)
    (iter_aleph1 P.pic.proper _ hK) hv E t hR
  obtain ⟨H, hH, hsub⟩ := exists_step hG hs
  rw [← hA]
  exact (A.free hH).mono (subset_genericExtension _ hH.one_mem) hsub (fun _ h ↦ h)

end Paired

variable (hG : IsGeneric (full (iteration hb)) G)
  (hβ : β ∈ aleph2In M.carrier) (hl : IsLimitOrdinal β)
  (hs : insert β β ∈ aleph2In M.carrier)

include hCH hl

/-- The first stage gives the prepared family at the immediately following stage. -/
theorem prepares (hv : relationAt hb hG β = R) (E : Initial (stage hG hβ).carrier R k z)
    (hn : NoFree (stage hG hs).carrier R) :
    ∃ k I, Prepared (stage hG hs).carrier R k I := by
  obtain ⟨k, I, h, -⟩ := (unguarded hb).prepares hCH hG hβ hl hs hv E hn
  exact ⟨k, I, h⟩

include hβ in
/-- The second stage gives a free sequence which remains free in the last model. -/
theorem frees (hv : relationAt hb hG (insert β β) = R)
    (E : Prepared (stage hG hs).carrier R k I)
    (hR : R ⊆ ZFSet.prod (realsIn (stage hG hs).carrier) (realsIn (stage hG hs).carrier)) :
    HasFreeSequenceOver (stage hG hs).carrier (finalModel hG).carrier R :=
  (unguarded hb).frees hCH hG hβ hl hs hv E trivial hR

end TopologyByExample.Forcing.CompactPoints.Cells
