/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Preservation.ContinuumBound

/-!
# The stages of a finite support iteration over a model of `CH`

* `fsIter_chIn`: the proper initial stages of an iteration of length `ω₂` preserve `CH`.
* `fsIter_good_of_sigmaCentred`: an iterand which is a σ-centred preorder in each extension by the
  stage before it is used by the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable (M : CTM.{u}) {book α : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
  (hα : α ∈ aleph2In M.carrier)

/-- The proper initial stages of an iteration of length `ω₂` preserve `CH`. -/
theorem fsIter_chIn (hCH : CHIn M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hb hbf α (ZFSet.mem_insert_of_mem _ hα)) K) :
    CHIn (M.extend _ hK).carrier := by
  have hc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
  have h := ch_ccc_powerset_omega_bound M _ hc aleph1In_mem omega_subset_aleph1In
    (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (hasInjectionIn_fsDomain_aleph1 hα) hK
  change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
  rwa [ccc_aleph1In_eq M _ hc hK]

/-- Suppose that the relation named by `book α` is a preorder with the largest element `∅` in each
extension by the stage `α`, and that every poset with this order is σ-centred. Then the stage `α`
is good, and its iterand is σ-centred. -/
theorem fsIter_good_of_sigmaCentred
    (h : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier book hb hbf α
      (ZFSet.mem_insert_of_mem _ hα)) K), ∃ R, R = fsEvalRel M.carrier (apply book α)
        (genericSet (fsIterPoset M.carrier book hb hbf α (ZFSet.mem_insert_of_mem _ hα)) K) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R) ∧
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ∀ ζ ∈ aleph1In M.carrier,
        ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) ∧
      ∀ Q : ForcingPoset (M.extend _ hK).carrier, Q.P = aleph1In M.carrier → Q.le = R →
        IsSigmaCentredIn (M.extend _ hK).carrier Q) :
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α),
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier book hb hbf α
        (ZFSet.mem_insert_of_mem _ hα)) K), IsSigmaCentredIn (M.extend _ hK).carrier
          (fsStagePoset M hb hbf (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα)
            hG.1 hK) := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hF := apply_mem_codomain hbf hα
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) (apply book α) := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    obtain ⟨_, rfl, hr, ht, hc, -⟩ := h K hK
    refine ⟨hr, ht, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hs (K) (hK : IsGeneric (fsIterPoset M.carrier book hb hbf α hα') K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) := by
    obtain ⟨_, rfl, -, -, -, h⟩ := h K hK
    exact h _ rfl rfl
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, hs⟩

end TopologyByExample.Forcing
