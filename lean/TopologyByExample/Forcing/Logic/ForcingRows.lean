/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingTheorem
public import TopologyByExample.Forcing.Logic.Answers

/-!
# Forcing topology questions together

A negative answer requires forcing the negation. A joint decision
at one condition is stronger than separate decisions at possibly
incompatible conditions. The finite list of questions lets us make
all decisions at once on a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v w

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

open Internal

/-- Decide a sentence with the indicated answer. -/
def AnswersAt (S : NameModel P) (p : P.Condition) (φ : ZFFormula) (b : Prop) : Prop :=
  (b → S.Forces p φ) ∧ (¬ b → S.Forces p φ.not)

/-- The question has been decided in one direction or the other. -/
def Decides (S : NameModel P) (p : P.Condition) (φ : ZFFormula) : Prop :=
  S.Forces p φ ∨ S.Forces p φ.not

theorem Decides.mono (h : S.Decides p φ) (hq : P.le q p) : S.Decides q φ :=
  h.imp (·.mono hq) (·.mono hq)

theorem Decides.answers (h : S.Decides p φ) : S.AnswersAt p φ (S.Forces p φ) :=
  ⟨id, h.resolve_left⟩

theorem decides_sentence (S : NameModel P) (p : P.Condition) (h : φ.IsSentence) :
    P.DenseBelow p (fun q => S.Decides q φ) := by
  obtain ⟨x⟩ := S.nonempty
  exact (S.decides p φ (fun _ => x)).map fun _ _ k =>
    k.imp (forces_iff h _).mpr (forces_iff (φ := φ.not) h _).mpr

theorem decides_list (S : NameModel P) (p : P.Condition) (l : List ZFFormula)
    (h : ∀ φ ∈ l, φ.IsSentence) :
    P.DenseBelow p (fun q => ∀ φ ∈ l, S.Decides q φ) := by
  induction l with
  | nil => exact fun q _ => ⟨q, P.refl q, fun _ hi => (List.not_mem_nil hi).elim⟩
  | cons φ l ih =>
    refine (ih (fun ψ he => h ψ (List.mem_cons_of_mem _ he))).bind fun q _ hq => ?_
    apply (S.decides_sentence q (h φ List.mem_cons_self)).map
    intro r hr hφ ψ hψ
    rcases List.mem_cons.mp hψ with rfl | hψ
    · exact hφ
    exact (hq ψ hψ).mono hr

theorem forces_row (l : Row) :
    S.Forces p (Row.formula l) ↔ ∀ t ∈ l, S.Forces p t.formula := by
  induction l with
  | nil =>
    exact ⟨fun _ _ hi => (List.not_mem_nil hi).elim,
      fun _ ρ => force_all.mpr fun x => S.eq_refl p x⟩
  | cons t l ih =>
    have e : S.Forces p (Row.formula (t :: l)) ↔
        S.Forces p t.formula ∧ S.Forces p (Row.formula l) :=
      ⟨fun h => ⟨fun ρ => (h ρ).1, fun ρ => (h ρ).2⟩, fun h ρ => ⟨h.1 ρ, h.2 ρ⟩⟩
    rw [e, ih]
    simp

theorem forces_row_theory (T : AxiomSystem) (l : Row) :
    S.ForcesTheory p (Row.assuming l T).theory ↔
      S.ForcesTheory p T.theory ∧ ∀ t ∈ l, S.Forces p t.formula :=
  (forces_assuming (Row.closed l)).trans (and_congr_right fun _ => forces_row l)

theorem forces_prescribe {ι : Type w} (T : AxiomSystem) (f : ι → ZFFormula)
    (hc : ∀ i, (f i).IsSentence) (b : ι → Prop) :
    S.ForcesTheory p (T.prescribe f hc b).theory ↔
      S.ForcesTheory p T.theory ∧ ∀ i, S.AnswersAt p (f i) (b i) := by
  constructor
  · exact fun h => ⟨h.implies (T.prescribe_extends _ _ _).implies, fun i =>
      ⟨fun hi => h _ (.inr (.inr ⟨i, .inl ⟨hi, rfl⟩⟩)),
        fun hi => h _ (.inr (.inr ⟨i, .inr ⟨hi, rfl⟩⟩))⟩⟩
  rintro ⟨h, k⟩ φ (ha | ha | ⟨i, ⟨hi, rfl⟩ | ⟨hi, rfl⟩⟩)
  · exact h _ (.inl ha)
  · exact h _ (.inr ha)
  · exact (k i).1 hi
  · exact (k i).2 hi

theorem forces_answers (T : AxiomSystem) (a : Answers) :
    S.ForcesTheory p (a.require T).theory ↔ S.ForcesTheory p T.theory ∧
      (∀ c : ChoiceQuestion, S.AnswersAt p c.formula (a.choice c)) ∧
      (∀ c : Principle, S.AnswersAt p c.formula (a.topology c)) := by
  rw [Answers.require, forces_prescribe, forces_prescribe, and_assoc]

end NameModel

end TopologyByExample.Forcing
