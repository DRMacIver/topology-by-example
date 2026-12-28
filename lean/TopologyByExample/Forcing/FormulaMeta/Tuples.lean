/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.FormulaMeta.Expresses
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# Sentences for finite patterns of internal cardinals

Conjoin any finite collection of formulas. Closing over a finite tuple
of sets allows the same cardinal to occur in several relations and
comparisons. The resulting sentence has no free variables.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u v

open ZFSet

/-- Recognize the first uncountable ordinal by its strict predecessors. -/
def FirstUncountable (N : Set ZFSet.{u}) (a : ZFSet.{u}) : Prop :=
  a ∈ N ∧ a.IsOrdinal ∧ ¬ IsCountableIn N a ∧ ∀ b ∈ a, IsCountableIn N b

theorem firstUncountable_iff {N : Set ZFSet.{u}} [TransitiveModel N] {a : ZFSet.{u}} :
    FirstUncountable N a ↔ a = aleph1In N := by
  constructor
  · rintro ⟨ha, ho, hu, h⟩
    exact eq_aleph1In_of_char ha ho hu h
  · rintro rfl
    exact ⟨aleph1In_mem, isOrdinal_aleph1In, not_isCountableIn_aleph1In,
      fun _ h => isCountableIn_of_mem_aleph1In h⟩

namespace Expresses

theorem countable (i : ℕ) : Expresses.{u} (fun N ρ => IsCountableIn N (ρ i)) := by
  have hp : Expresses.{u} (fun N ρ => ∃ w ∈ N, w = omega ∧ HasInjectionIn N (ρ i) w) :=
    ((of_delta (PureDelta0.isOmega 0)).and
      (of_pure (PureFormula.hasInjectionIn (i + 1) 0))).exists_set
  refine hp.of_iff fun _ _ _ _ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, h⟩
    exact h
  · exact fun h => ⟨_, TransitiveModel.omega_mem, rfl, h⟩

theorem first (i : ℕ) : Expresses.{u} (fun N ρ => FirstUncountable N (ρ i)) :=
  ((of_delta (PureDelta0.isOrdinal i)).and ((countable i).not.and
    (forall_mem i (countable 0)))).of_iff fun _ _ _ hρ _ => (and_iff_right (hρ i)).symm

theorem finite {ι : Type v} [Finite ι] {P : ι → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : ∀ i, Expresses (P i)) : Expresses (fun N ρ => ∀ i, P i N ρ) := by
  have aux (s : Set ι) (hs : s.Finite) : Expresses (fun N ρ => ∀ i ∈ s, P i N ρ) := by
    induction s, hs using Set.Finite.induction_on with
    | empty =>
      exact (of_delta (H := fun _ => True) (PureDelta0.eq 0 0)).of_iff
        fun _ _ _ _ _ => by simp
    | @insert a s _ _ ih =>
      exact ((h a).and ih).of_iff fun _ _ _ _ _ => by simp
  exact (aux Set.univ Set.finite_univ).of_iff fun _ _ _ _ _ => by simp

/-- Prepend a tuple to the free variables in index order. -/
def prepend {n : ℕ} (v : Fin n → ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (i : ℕ) : ZFSet.{u} :=
  if hi : i < n then v ⟨i, hi⟩ else ρ (i - n)

theorem prepend_succ {n : ℕ} (v : Fin (n + 1) → ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    prepend v ρ = envCons (v 0) (prepend (Fin.tail v) ρ) := by
  funext i
  cases i with
  | zero => simp [prepend]
  | succ i =>
    by_cases hi : i < n <;> simp [prepend, hi, Fin.tail]

/-- Close the first n variables by existential quantifiers. -/
theorem bind_tuple (n : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : Expresses P) :
    Expresses (fun N ρ => ∃ v : Fin n → ZFSet.{u}, (∀ i, v i ∈ N) ∧ P N (prepend v ρ)) := by
  induction n generalizing P with
  | zero =>
    refine h.of_iff fun N _ ρ _ _ => ?_
    have he (v : Fin 0 → ZFSet.{u}) : prepend v ρ = ρ := by
      funext i
      simp [prepend]
    constructor
    · intro hp
      exact ⟨Fin.elim0, fun i => i.elim0, by rwa [he]⟩
    · rintro ⟨v, _, hp⟩
      rwa [he] at hp
  | succ n ih =>
    refine (ih h.exists_set).of_iff fun N _ ρ _ _ => ⟨?_, ?_⟩
    · rintro ⟨v, hv, x, hx, hp⟩
      refine ⟨Fin.cons x v, Fin.cases hx hv, ?_⟩
      simpa only [prepend_succ, Fin.cons_zero, Fin.tail_cons] using hp
    · rintro ⟨v, hv, hp⟩
      rw [prepend_succ] at hp
      exact ⟨Fin.tail v, fun i => hv i.succ, v 0, hv 0, hp⟩

theorem tuple_sentence {n : ℕ} {P : Set ZFSet.{u} → (Fin n → ZFSet.{u}) → Prop}
    (h : Expresses (fun N ρ => P N (fun i => ρ i.val)))
    (hm : ∀ N v, P N v → ∀ i, v i ∈ N) :
    Sentential (fun N => ∃ v, P N v) := by
  apply sentence
  refine (bind_tuple n h).of_iff fun N _ ρ _ _ => ?_
  refine exists_congr fun v => ?_
  have he : (fun i : Fin n => prepend v ρ i.val) = v :=
    funext fun i => dite_eq_left i.isLt
  rw [he]
  exact and_iff_right_of_imp (hm N v)

end Expresses

end TopologyByExample.Forcing.Reflection
