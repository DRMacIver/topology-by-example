/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Alternate

/-!
# Stages at which two iterations agree

Two countable support iterations may use the same names for the iterand at a stage. Then a property
which the second iteration supplies also holds for the iterand of the first one at this stage. A
mixed iteration agrees at each stage with one of its two parts.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- The iterations `S` and `R` use the same names at the stage `β`. -/
structure SameStage (S R : CSIterSpec M κ) (β : ZFSet.{u}) : Prop where
  qp : S.stageQP β = R.stageQP β
  qle : S.stageQle β = R.stageQle β
  qone : S.stageQone β = R.stageQone β

namespace SameStage

variable {S R T : CSIterSpec M κ} {β : ZFSet.{u}}

/-- Each iteration agrees with itself. -/
theorem refl (S : CSIterSpec M κ) (β : ZFSet.{u}) : SameStage S S β := ⟨rfl, rfl, rfl⟩

/-- Agreement of iterations at a stage is transitive. -/
theorem trans (h : SameStage S R β) (h' : SameStage R T β) : SameStage S T β :=
  ⟨h.qp.trans h'.qp, h.qle.trans h'.qle, h.qone.trans h'.qone⟩

/-- The mixed iteration agrees with the first one on the set. -/
theorem mix_left {s : ZFSet.{u}} (hs : s ∈ M.carrier) (h : β ∈ s) : SameStage (mix S R hs) S β := by
  constructor <;> simp only [mix, ite_eq_left h]

/-- The mixed iteration agrees with the second one outside the set. -/
theorem mix_right {s : ZFSet.{u}} (hs : s ∈ M.carrier) (h : β ∉ s) :
    SameStage (mix S R hs) R β := by
  constructor <;> simp only [mix, ite_eq_right h]

/-- What `R` supplies holds at the stages at which `S` agrees with `R`. -/
theorem stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : SameStage S R β)
    (hR : Supplies R Φ) (hβ : β ∈ κ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M S hβ).eval hK) :=
  hR β hβ _ rfl _ ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _)) K hK

end SameStage

end TopologyByExample.Forcing
