/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Mathias.Spec
public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Choices
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Evaluate
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Names
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Schedule

/-!
# One table for two presentations

The second component of an answer contains the ambient Mathias pool.
This bounds the choices at stages where the schedule inserts Mathias forcing.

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

/-- A response includes the ambient pool for both alternatives at this stage. -/
def Reply (M : CTM.{u}) (D : Presentation Φ) (E : Presentation Ψ) (x y : ZFSet.{u}) : Prop :=
  ∃ α ∈ M.carrier, ∃ P ∈ M.carrier, ∃ L ∈ M.carrier, x = request α P L ∧
    ∃ r ∈ M.carrier, ∃ T ∈ M.carrier, y = ZFSet.pair r T ∧ T = (mathiasIterSpec M).stageB α P L ∧
      (α ∈ evens (aleph2In M.carrier) → Valid M.carrier D.formula P L r) ∧
      (α ∉ evens (aleph2In M.carrier) → Valid M.carrier E.formula P L r)

/-- The relation used to make the table is definable. -/
theorem def_reply (M : CTM.{u}) (D : Presentation Φ) (E : Presentation Ψ) :
    Definable2 M.carrier (Reply M D E) := by
  have he : evens (aleph2In M.carrier) ∈ M.carrier := evens_mem aleph2In_mem
  have hd : DefinablePred M.carrier fun ρ ↦
      ρ 0 = (mathiasIterSpec M).stageB (ρ 4) (ρ 3) (ρ 2) :=
    (mathiasIterSpec M).stageB_def.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | _ => 0)
  unfold Reply request
  zfdef [hd, def_valid D.formula, def_valid E.formula]

/-- A table of choices for the scheduled iteration. -/
abbrev Plan (M : CTM.{u}) (D : Presentation Φ) (E : Presentation Ψ) :=
  Table (aleph2In M.carrier) (def_reply M D E)

/-- At each stage the chosen record has the prescribed meaning. -/
def Meaning (M : CTM.{u}) (D : Presentation Φ) (E : Presentation Ψ)
    (α P L r : ZFSet.{u}) : Prop :=
  (α ∈ evens (aleph2In M.carrier) → Valid M.carrier D.formula P L r) ∧
    (α ∉ evens (aleph2In M.carrier) → Valid M.carrier E.formula P L r)

/-- Every request coming from an actual forcing has an answer. -/
theorem can_reply (D : Presentation Φ) (E : Presentation Ψ) (ha : α ∈ M.carrier)
    (A : ForcingPoset M.carrier) (ho : A.one = ∅) :
    ∃ y ∈ M.carrier, Reply M D E (request α A.P A.le) y := by
  have h : ∃ r ∈ M.carrier, Meaning M D E α A.P A.le r := by
    by_cases he : α ∈ evens (aleph2In M.carrier)
    · obtain ⟨r, hr, hv⟩ := D.valid A ho
      exact ⟨_, hr, fun _ ↦ hv, fun hn ↦ (hn he).elim⟩
    obtain ⟨r, hr, hv⟩ := E.valid A ho
    exact ⟨_, hr, fun hn ↦ (he hn).elim, fun _ ↦ hv⟩
  obtain ⟨r, hr, hv⟩ := h
  have ht := (mathiasIterSpec M).stageB_mem _ _ _ ha A.P_mem A.le_mem
  exact ⟨_, pair_mem hr ht, _, ha, _, A.P_mem, _, A.le_mem, rfl, _, hr, _, ht, rfl, rfl, hv⟩

/-- Read the record and the auxiliary Mathias bound from any answer. -/
theorem Plan.read (d : Plan M D E) (h : ZFSet.pair (request α P L) y ∈ d.graph) :
    ∃ B ∈ M.carrier, ∃ σ ∈ M.carrier, ∃ τ ∈ M.carrier,
      y = ZFSet.pair (record B σ τ) ((mathiasIterSpec M).stageB α P L) ∧
      Meaning M D E α P L (record B σ τ) := by
  obtain ⟨_, _, _, _, _, _, he, r, _, _, _, hy, rfl, hv⟩ := (d.spec _ _ h).1
  simp only [request, ZFSet.pair_inj] at he
  rcases he with ⟨rfl, rfl, rfl⟩
  suffices ∃ B ∈ M.carrier, ∃ σ ∈ M.carrier, ∃ τ ∈ M.carrier, r = record B σ τ by
    obtain ⟨_, hb, _, hs, _, ht, rfl⟩ := this
    exact ⟨_, hb, _, hs, _, ht, hy, hv⟩
  by_cases ha : α ∈ evens (aleph2In M.carrier)
  · obtain ⟨_, hs, _, ht, _, hb, h', _⟩ := hv.1 ha
    exact ⟨_, hb, _, hs, _, ht, h'⟩
  obtain ⟨_, hs, _, ht, _, hb, h', _⟩ := hv.2 ha
  exact ⟨_, hb, _, hs, _, ht, h'⟩

end TopologyByExample.Forcing.StageChoice
