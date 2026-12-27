/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Stages
import all TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# The two prescribed stages at each reflection point

The selected name record controls the order at each nonzero limit and
at its immediate successor, for every final generic.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

open ProperIteration

variable {M : CTM.{u}} {Φ Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
  {D : Presentation Φ} {E : Presentation Ψ} {α P L y : ZFSet.{u}}

open StageReflection

variable {d : Plan M D E} {G : Set ZFSet.{u}}

/-- At a simultaneous stage the scheduled order satisfies the chosen presentation. -/
theorem Plan.placed (hG : FinalGeneric d.schedule G) (ha : α ∈ aleph2In M.carrier)
    (h : α ∈ evens (aleph2In M.carrier) → IsLimitOrdinal α) :
    (α ∈ evens (aleph2In M.carrier) → Φ (stage hG ha) (step hG ha)) ∧
    (α ∉ evens (aleph2In M.carrier) → Ψ (stage hG ha) (step hG ha)) := by
  let A := csIterPoset M d.schedule (ZFSet.mem_insert_of_mem _ ha)
  let Q := csIterStageQ M d.schedule ha
  have eq : Q.qP = d.iter.stageQP α A.P A.le ∧ Q.qLe = d.iter.stageQle α A.P A.le ∧
      Q.qOne = d.iter.stageQone α A.P A.le := by
    unfold Q
    rw [csIterStageQ_QP, csIterStageQ_Qle, csIterStageQ_Qone]
    by_cases he : α ∈ evens (aleph2In M.carrier)
    · have hl : α ∈ limits (aleph2In M.carrier) := ZFSet.mem_sep.mpr ⟨ha, h he⟩
      simp only [Plan.schedule, StageReflection.schedule, alternate, limitMix, mix,
        ite_eq_left he, ite_eq_left hl]
      exact ⟨rfl, rfl, rfl⟩
    simp only [Plan.schedule, StageReflection.schedule, alternate, mix, ite_eq_right he]
    exact ⟨rfl, rfl, rfl⟩
  have hm : request α A.P A.le ∈ dom d.graph := (d.answered ha).1
  obtain ⟨y, hy⟩ := mem_dom.mp hm
  obtain ⟨B, _, σ, _, τ, _, rfl, hv⟩ := d.read hy
  have hp : Q.qP = σ := eq.1.trans (Plan.hit hy (i := .carrier))
  have hl : Q.qLe = τ := eq.2.1.trans (Plan.hit hy (i := .order))
  have ho : Q.qOne = ∅ := eq.2.2.trans (ite_eq_left hm)
  exact ⟨fun he ↦ (hv.1 he).property rfl Q hp hl ho (generic_upTo hG ha),
    fun he ↦ (hv.2 he).property rfl Q hp hl ho (generic_upTo hG ha)⟩

/-- The first presentation holds at every nonzero limit. -/
theorem Plan.first (hG : FinalGeneric d.schedule G) (ha : α ∈ aleph2In M.carrier)
    (hl : IsLimitOrdinal α) : Φ (stage hG ha) (step hG ha) :=
  (placed hG ha fun _ ↦ hl).1 (mem_evens_of_isLimitOrdinal ha hl)

/-- The second presentation holds immediately after every nonzero limit. -/
theorem Plan.second (hG : FinalGeneric d.schedule G) (ha : α ∈ aleph2In M.carrier)
    (hl : IsLimitOrdinal α) (hs : insert α α ∈ aleph2In M.carrier) :
    Ψ (stage hG hs) (step hG hs) := by
  have hn : insert α α ∉ evens (aleph2In M.carrier) :=
    fun he ↦ (succ_mem_evens ha hs).mp he (mem_evens_of_isLimitOrdinal ha hl)
  exact (placed hG hs fun he ↦ (hn he).elim).2 hn

end TopologyByExample.Forcing.StageChoice
