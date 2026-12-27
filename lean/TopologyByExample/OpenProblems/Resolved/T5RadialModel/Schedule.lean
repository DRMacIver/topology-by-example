/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.ProperModels.TreeReals
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Continuum
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Read
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Reals
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Table
import TopologyByExample.Forcing.Iteration.Succ

/-!
# An iteration with two simultaneous forcings and Mathias reals

Schedule the first iterand at nonzero limits and the second at odd stages.
This puts them consecutively at each reflection point and leaves cofinally
many places for Mathias forcing below every nonzero limit.

The scheduling and successor decompositions adapt `ProperModels.LimitStages`
and `ProperIteration.Stages`, written by Claude under the direction of
David R. MacIver.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflection

open TransitiveModel ProperIteration

variable {M : CTM.{u}} {S I X : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}} {α δ L : ZFSet.{u}} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- Two successive stage models differ exactly by the indicated iterand. -/
theorem successor (hG : FinalGeneric S G) (ha : α ∈ aleph2In M.carrier)
    (hs : insert α α ∈ aleph2In M.carrier) :
    ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S ha).eval (generic_upTo hG ha)) H,
      (stage hG hs).carrier = ((stage hG ha).extend _ hH).carrier := by
  let t : CSIterSucc.Stage :=
    ⟨M, _, S, α, ha, ZFSet.mem_insert_of_mem _ hs, _, generic_upTo hG hs⟩
  have hk : t.K = upTo (S := S) α G := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S t.index_mem (trans aleph2In_mem hs) t.lo_subset h.1
  obtain ⟨H, hH, he, -⟩ := t.split (generic_upTo hG ha) hk rfl
  exact ⟨H, hH, he⟩

/-- The iteration in the model argument. -/
noncomputable abbrev schedule (I X : CSIterSpec M (aleph2In M.carrier)) :=
  alternate (limitMix I (mathiasIterSpec M)) X

/-- The evaluated iterand at a particular stage. -/
noncomputable abbrev step (hG : FinalGeneric S G) (ha : α ∈ aleph2In M.carrier) :=
  (csIterStageQ M S ha).eval (generic_upTo hG ha)

/-- A property of the first iterand at any limit stage. -/
theorem at_limit (hG : FinalGeneric (schedule I X) G) (h : ProperIteration.Supplies I Φ)
    (ha : α ∈ aleph2In M.carrier) (hl : IsLimitOrdinal α) :
    Φ (stage hG ha) (step hG ha) := by
  have he := mem_evens_of_isLimitOrdinal ha hl
  have hs : α ∈ limits (aleph2In M.carrier) := ZFSet.mem_sep.mpr ⟨ha, hl⟩
  refine h α ha _ rfl _ ?_ ?_ ?_ _ (generic_upTo hG ha)
  · exact (csIterStageQ_QP _ ha).trans
      (by simp only [schedule, alternate, limitMix, mix, ite_eq_left hs, ite_eq_left he]; rfl)
  · exact (csIterStageQ_Qle _ ha).trans
      (by simp only [schedule, alternate, limitMix, mix, ite_eq_left hs, ite_eq_left he]; rfl)
  · exact (csIterStageQ_Qone _ ha).trans
      (by simp only [schedule, alternate, limitMix, mix, ite_eq_left hs, ite_eq_left he]; rfl)

/-- The second iterand is used immediately after any limit. -/
theorem after_limit (hG : FinalGeneric (schedule I X) G) (h : ProperIteration.Supplies X Φ)
    (ha : α ∈ aleph2In M.carrier) (hl : IsLimitOrdinal α)
    (hs : insert α α ∈ aleph2In M.carrier) :
    Φ (stage hG hs) (step hG hs) :=
  mix_of_notMem (evens_mem I.κ_mem) h hs
    (fun he ↦ (succ_mem_evens ha hs).mp he (mem_evens_of_isLimitOrdinal ha hl))
    (generic_upTo hG hs)

/-- The schedule satisfies the isomorphism condition on the given labels. -/
theorem allPic_schedule (hL : L ∈ M.carrier)
    (hi : ProperIteration.Supplies I fun _ Q ↦ IsPicOn L Q)
    (hx : ProperIteration.Supplies X fun _ Q ↦ IsPicOn L Q) :
    AllPicOn (schedule I X) L := by
  have hm : ProperIteration.Supplies (mathiasIterSpec M) fun _ Q ↦ IsPicOn L Q :=
    supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias.on L
  refine ⟨hL, fun α ha K hK ↦ ?_⟩
  by_cases he : α ∈ evens (aleph2In M.carrier)
  · exact mix_of_mem (evens_mem I.κ_mem) (supplies_limitMix hi hm) ha he hK
  exact mix_of_notMem (evens_mem I.κ_mem) hx ha he hK

/-- Cardinal conclusions of the schedule. -/
theorem cardinals (hG : FinalGeneric (schedule I X) G) (hc : CHIn M.carrier)
    (hp : AllPicOn (schedule I X) L)
    (hpow : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hm : ProperIteration.Supplies (mathiasIterSpec M) AddsReal :=
    supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _
  exact ⟨hp.continuumEqAleph2In hc hG hm.cofinally_nonlimit,
    hp.not_powerAleph1EqContinuumIn hc hG hpow,
    hp.not_bounding hc hG supplies_mathias_addsDominating.cofinally_nonlimit,
    hp.not_splitting hc hG supplies_mathias_addsUnsplit.cofinally_nonlimit⟩

end TopologyByExample.Forcing.StageReflection
