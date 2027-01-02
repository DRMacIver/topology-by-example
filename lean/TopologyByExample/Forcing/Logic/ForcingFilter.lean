/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingRules

/-!
# Filters and local witnesses

Genericity for the membership language asks for one family of dense
sets. Each existential formula gets a witness or is forced false.
This is sufficient for the truth lemma even if there are no global
choices of witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

/-- A nonempty, upward closed, downward directed family of conditions. -/
structure Filter (P : ForcingOrder.{u}) where
  /-- Conditions in the filter. -/
  contains : P.Condition → Prop
  /-- The filter is inhabited. -/
  nonempty : ∃ p, contains p
  /-- Weaker conditions stay in the filter. -/
  upward : ∀ {p q}, contains p → P.le p q → contains q
  /-- Any two conditions have a common strengthening in the filter. -/
  directed : ∀ {p q}, contains p → contains q → ∃ r, contains r ∧ P.le r p ∧ P.le r q

/-- A filter meets the specified set. -/
def Filter.Meets {P : ForcingOrder} (F : P.Filter) (D : P.Condition → Prop) : Prop :=
  ∃ p, F.contains p ∧ D p

end ForcingOrder

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}
  {F : P.Filter}

/-- A condition either supplies a local witness or rules out the existential. -/
def WitnessSet (S : NameModel P) (φ : ZFFormula) (ρ : Nat → S.Name)
    (p : P.Condition) : Prop :=
  S.force p (.not (.ex φ)) ρ ∨ ∃ x, S.force p φ (cons x ρ)

theorem witness_dense (S : NameModel P) (φ : ZFFormula) (ρ : Nat → S.Name)
    (p : P.Condition) : P.DenseBelow p (S.WitnessSet φ ρ) := by
  intro q _
  by_cases h : S.force q (.ex φ) ρ
  · obtain ⟨r, hr, hw⟩ := h q (P.refl q)
    exact ⟨r, hr, .inr hw⟩
  obtain ⟨r, hr, hn⟩ := below_not h
  exact ⟨r, hr, .inl hn⟩

/-- A filter adequate for all first-order questions with parameters. -/
def Generic (S : NameModel P) (F : P.Filter) : Prop :=
  ∀ φ ρ, F.Meets (S.WitnessSet φ ρ)

/-- Some condition in the filter forces the formula. -/
def InFilter (S : NameModel P) (F : P.Filter) (φ : ZFFormula) (ρ : Nat → S.Name) : Prop :=
  F.Meets (fun p => S.force p φ ρ)

theorem inFilter_and : S.InFilter F (.and φ ψ) ρ ↔ S.InFilter F φ ρ ∧ S.InFilter F ψ ρ := by
  constructor
  · rintro ⟨p, hp, ha, hb⟩
    exact ⟨⟨p, hp, ha⟩, p, hp, hb⟩
  rintro ⟨⟨p, hp, ha⟩, q, hq, hb⟩
  obtain ⟨r, hr, hrp, hrq⟩ := F.directed hp hq
  exact ⟨r, hr, ha.mono hrp, hb.mono hrq⟩

theorem InFilter.conflict (h : S.InFilter F φ ρ) (k : S.InFilter F (.not φ) ρ) : False := by
  obtain ⟨p, hp, ha⟩ := h
  obtain ⟨q, hq, hb⟩ := k
  obtain ⟨r, _, hrp, hrq⟩ := F.directed hp hq
  exact (ha.mono hrp).conflict (hb.mono hrq)

theorem Generic.inFilter_ex (h : S.Generic F) :
    S.InFilter F (.ex φ) ρ ↔ ∃ x, S.InFilter F φ (cons x ρ) := by
  constructor
  · intro he
    obtain ⟨p, hp, hn | ⟨x, hx⟩⟩ := h φ ρ
    · exact (he.conflict ⟨p, hp, hn⟩).elim
    exact ⟨x, p, hp, hx⟩
  rintro ⟨x, p, hp, hf⟩
  exact ⟨p, hp, hf.ex_intro⟩

theorem Generic.inFilter_not (h : S.Generic F) :
    S.InFilter F (.not φ) ρ ↔ ¬ S.InFilter F φ ρ := by
  refine ⟨fun hn ha => ha.conflict hn, fun ha => ?_⟩
  obtain ⟨p, hp, hn | ⟨x, hx⟩⟩ := h (φ.shift 1) ρ
  · obtain ⟨x⟩ := S.nonempty
    exact ⟨p, hp, fun q hq hf => hn q hq ((force_shift_one x).mpr hf).ex_intro⟩
  exact (ha ⟨p, hp, (force_shift_one x).mp hx⟩).elim

end NameModel

end TopologyByExample.Forcing
