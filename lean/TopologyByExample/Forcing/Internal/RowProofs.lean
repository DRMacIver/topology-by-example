/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Principles
public import TopologyByExample.Forcing.Forces.Deduction

/-!
# Using rows at an arbitrary forcing condition

A forced row can be extended by applying any first-order
consequence of its signed entries. Every condition has a
strengthening deciding the whole table and the five choice
questions. A countable model with the resulting answers can
then be obtained with either value of Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Internal

namespace IsNameDomain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} (D : IsNameDomain P H)
  {p : ZFSet.{u}} {l : Row}

theorem forces_row (hp : p ∈ P.P) (l : Row) :
    D.Forces p l.statement ↔ ∀ t ∈ l, D.Forces p t.statement :=
  (D.forces_statement ⟨p, hp⟩ l.statement).symm.trans ((NameModel.forces_row l).trans
    (forall_congr' fun t ↦ forall_congr' fun _ ↦ D.forces_statement ⟨p, hp⟩ t.statement))

/-- A specified joint answer includes all the negative entries. -/
def HasAnswers (p : ZFSet.{u}) (a : Answers) : Prop :=
  ∃ hp : p ∈ P.P, D.semantics.ForcesTheory ⟨p, hp⟩ (a.require .zf).theory

theorem decides_answers (hp : p ∈ P.P) :
    ∃ q, P.Le q p ∧ ∃ a, D.HasAnswers q a := by
  obtain ⟨q, hq, a, ha⟩ := (D.forces_zf ⟨p, hp⟩).decides_profile.exists
  exact ⟨q.val, hq, a, q.property, ha⟩

variable {D} {a : Answers}

theorem HasAnswers.row (h : D.HasAnswers p a) (l : Row) :
    D.Forces p l.statement ↔ ∀ t ∈ l, t.matchesAt a.topology := by
  obtain ⟨hp, ha⟩ := h
  have ht := ((NameModel.forces_answers _ _).mp ha).2.2
  rw [D.forces_row hp]
  refine forall_congr' fun t ↦ forall_congr' fun _ ↦
    (D.forces_statement ⟨p, hp⟩ t.statement).symm.trans ?_
  cases t with
  | yes c =>
    exact ⟨fun hf ↦ Classical.byContradiction fun hn ↦ hf.conflict ((ht c).2 hn), (ht c).1⟩
  | no c => exact ⟨fun hf he ↦ ((ht c).1 he).conflict hf, (ht c).2⟩

theorem HasAnswers.model (h : D.HasAnswers p a) (b : Bool) :
    ∃ N : MembershipModel.{0}, N.Enumerated ∧
      N.Models (a.require (.regularity b)).theory := by
  obtain ⟨_, ha⟩ := h
  exact ha.changeFoundation b

/-- Add any first-order consequence of the row, without a new generic extension. -/
theorem Forces.from_row (h : D.Forces p l.statement) {t : Test}
    (d : Provable (l.assuming .zf).theory t.formula) : D.Forces p t.statement :=
  h.assuming (t := t.statement) (T := .zf) (fun _ ha ↦ .ax ha) d

/-- A condition forcing a partial row already supplies both Foundation profiles. -/
theorem Forces.row_model (h : D.Forces p l.statement) (b : Bool) :
    ∃ N : MembershipModel.{0}, N.Enumerated ∧
      N.Models (l.assuming (.regularity b)).theory := by
  obtain ⟨q, hq, a, ha⟩ := D.decides_answers h.mem
  obtain ⟨N, hn, hm⟩ := ha.model b
  obtain ⟨hb, _, ht⟩ := (a.models _ _).mp hm
  refine ⟨N, hn, (Row.models _ _ _).mpr ⟨hb, fun t hi ↦ ?_⟩⟩
  have he := (ha.row l).mp (h.mono hq) t hi
  cases t with
  | yes c => exact (ht c).mpr he
  | no c => exact fun hc ↦ he ((ht c).mp hc)

end IsNameDomain

end TopologyByExample.Forcing
