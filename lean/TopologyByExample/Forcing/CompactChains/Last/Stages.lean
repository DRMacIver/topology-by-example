/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Last.Orders
import TopologyByExample.Forcing.FarRelationRows.NoTree

/-!
# Free sequences for relations from earlier stages

Since the real numbers and the first uncountable ordinal are unchanged,
a free sequence obtained later still works over the earlier model. It
therefore suffices to produce a point list for the relation in any later
stage at which it still has no free sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration StageReflect FarRelationRows

variable {M : CTM.{u}} {b R α β : ZFSet.{u}} (hb : b ∈ M.carrier)
  {S : CSIterSpec M (aleph2In M.carrier)} (P : Paired hb S)
  (hCH : CHIn M.carrier) (hpaired : PairBookOn M.carrier b P.site) {G : Set ZFSet.{u}}

namespace Paired

variable {hb} (hG : IsGeneric (full S) G) (hα : α ∈ aleph2In M.carrier)

include P hCH hG

private theorem same_over (hβ : β ∈ aleph2In M.carrier) :
    HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier R ↔
    HasFreeSequenceOver (stage hG hβ).carrier (finalModel hG).carrier R := by
  have he := (iter_aleph1 (P.stages hCH).proper _ (generic_upTo hG hα)).trans
    (iter_aleph1 (P.stages hCH).proper _ (generic_upTo hG hβ)).symm
  have hr := (P.reals_stage hG hα).trans (P.reals_stage hG hβ).symm
  unfold HasFreeSequenceOver
  change aleph1In (stage hG hα).carrier = aleph1In (stage hG hβ).carrier at he
  change powersetIn (stage hG hα).carrier ZFSet.omega =
    powersetIn (stage hG hβ).carrier ZFSet.omega at hr
  rw [he, hr]

include hpaired in
/-- Free a relation which still has an initial point list in later stages. -/
theorem free_of_initial (hR : R ∈ (stage hG hα).carrier)
    (hsub : R ⊆ ZFSet.prod (realsIn (stage hG hα).carrier) (realsIn (stage hG hα).carrier))
    (h : ∀ N : CTM.{u}, (stage hG hα).carrier ⊆ N.carrier →
      realsIn N.carrier = realsIn (stage hG hα).carrier → CHIn N.carrier →
      NoFree N.carrier R → ∃ k z, Initial N.carrier R k z) :
    HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier R := by
  by_contra hn
  have hno (γ) (hγ : γ ∈ aleph2In M.carrier) : NoFree (stage hG hγ).carrier R := by
    intro A hA B hB hf
    have hf' : HasFreeSequenceOver (stage hG hγ).carrier (stage hG hγ).carrier R :=
      ⟨A, hA, B, hB, hf⟩
    exact hn ((P.same_over hCH hG hα hγ).mpr
      (hf'.mono (fun _ h ↦ h) (stage_subset hG hγ) (fun _ h ↦ h)))
  obtain ⟨β, hβ, hαβ, hl, hv, hv'⟩ := P.occurs hCH hpaired hG hα hR hsub
  have hs := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 _ hβ
  have hr (γ) (hγ : γ ∈ aleph2In M.carrier) :=
    (P.reals_stage hG hγ).trans (P.reals_stage hG hα).symm
  obtain ⟨k, z, E⟩ := h _ (stage_mono hG hα hβ hαβ) (hr _ hβ)
    ((P.stages hCH).ch hβ (generic_upTo hG hβ)) (hno _ hβ)
  obtain ⟨k', I, E', t⟩ := P.prepares hCH hG hβ hl hs hv E (hno _ hs)
  exact hn ((P.same_over hCH hG hα hs).mpr
    (P.frees hCH hG hβ hl hs hv' E' t ((hr _ hs).symm ▸ hsub)))

end Paired

variable (hbook : PairBook M.carrier b) (hG : IsGeneric (full (iteration hb)) G)
  (hα : α ∈ aleph2In M.carrier)

include hCH hbook in
/-- Free a relation which still has an initial point list in later stages. -/
theorem free_of_initial (hR : R ∈ (stage hG hα).carrier)
    (hsub : R ⊆ ZFSet.prod (realsIn (stage hG hα).carrier) (realsIn (stage hG hα).carrier))
    (h : ∀ N : CTM.{u}, (stage hG hα).carrier ⊆ N.carrier →
      realsIn N.carrier = realsIn (stage hG hα).carrier → CHIn N.carrier →
      NoFree N.carrier R → ∃ k z, Initial N.carrier R k z) :
    HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier R :=
  (unguarded hb).free_of_initial hCH hbook hG hα hR hsub h

end TopologyByExample.Forcing.CompactPoints.Cells
