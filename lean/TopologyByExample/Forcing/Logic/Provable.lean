/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Soundness
public import TopologyByExample.Forcing.Model.Basic

/-!
# Provability and soundness

A Hilbert system for first-order logic with equality over the formulas of set theory, and its
soundness: what is provable from a theory holds in every transitive model of the theory. This gives
the word "provable" in the independence theorems its meaning.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The bridge to general structures was written by Codex (OpenAI's AI model)
working under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

theorem realize_subst0 {M : Set ZFSet.{u}} (k : ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.subst0 k) ρ ↔ Realize M φ (envCons (ρ k) ρ) := by
  unfold ZFFormula.subst0
  rw [realize_reindex]
  refine realize_congr fun i _ => ?_
  cases i <;> rfl

theorem realize_shift_one {M : Set ZFSet.{u}} (φ : ZFFormula) (x : ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.shift 1) (envCons x ρ) ↔ Realize M φ ρ := by
  unfold ZFFormula.shift
  rw [realize_reindex]
  refine realize_congr fun i _ => rfl

namespace MembershipModel

/-- View an ordinary nonempty class as a membership structure, with no axiom hypotheses. -/
def ofClass (M : Set ZFSet.{u}) (hne : M.Nonempty) : MembershipModel.{u + 1} where
  Domain := M
  mem x y := x.val ∈ y.val
  nonempty := hne.to_subtype

/-- The two semantics agree also on formulas with free variables. -/
theorem eval_ofClass {M : Set ZFSet.{u}} (hne : M.Nonempty) (φ : ZFFormula)
    (ρ : ℕ → M) :
    (ofClass M hne).eval φ ρ ↔ Realize M φ (fun i ↦ (ρ i).val) := by
  induction φ generalizing ρ with
  | mem _ _ => rfl
  | eq i j => exact Subtype.ext_iff
  | not _ ih => exact not_congr (ih ρ)
  | and _ _ ih ik => exact and_congr (ih ρ) (ik ρ)
  | ex φ ih =>
    have step (x : M) :
        (ofClass M hne).eval φ (cons x ρ) ↔
          Realize M φ (envCons x.val (fun i ↦ (ρ i).val)) :=
      (ih (cons x ρ)).trans (realize_congr fun i _ ↦ by cases i <;> rfl)
    constructor
    · rintro ⟨x, hx⟩
      exact ⟨x.val, x.property, (step x).mp hx⟩
    · rintro ⟨x, hx, hp⟩
      exact ⟨⟨x, hx⟩, (step ⟨x, hx⟩).mpr hp⟩

/-- Use an ordinary class to evaluate a closed sentence in either API. -/
theorem holds_ofClass {M : Set ZFSet.{u}} (hne : M.Nonempty) {φ : ZFFormula}
    (hs : φ.IsSentence) : (ofClass M hne).Holds φ ↔ Satisfies M φ := by
  obtain ⟨x, hx⟩ := id hne
  exact ((ofClass M hne).holds_iff hs (fun _ ↦ ⟨x, hx⟩)).trans
    ((eval_ofClass hne _ _).trans (realize_of_isSentence hs _))

end MembershipModel

/-- **Soundness of first-order logic:** if every axiom of `T` holds in `M` under every assignment
in `M`, then every formula provable from `T` holds in `M` under every assignment in `M`. -/
theorem Provable.sound {T : ZFFormula → Prop} {φ : ZFFormula} (h : Provable T φ)
    {M : Set ZFSet.{u}} (hT : ∀ ψ, T ψ → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → Realize M ψ ρ) :
    ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → Realize M φ ρ := by
  intro ρ hρ
  have hn : M.Nonempty := ⟨ρ 0, hρ 0⟩
  have hs : (MembershipModel.ofClass M hn).Models T :=
    fun ψ hψ σ ↦ (MembershipModel.eval_ofClass hn ψ σ).mpr
      (hT ψ hψ _ fun i ↦ (σ i).property)
  exact (MembershipModel.eval_ofClass hn φ (fun i ↦ ⟨ρ i, hρ i⟩)).mp (hs.sound h _)

/-- Sentence soundness for a transitive model `M`: if every sentence in `T` is satisfied by `M`,
then every formula provable from `T` is satisfied by `M`. -/
theorem Provable.satisfies_of_sentences {T : ZFFormula → Prop} {φ : ZFFormula} (h : Provable T φ)
    {M : Set ZFSet.{u}} [TransitiveZF M]
    (hSent : ∀ ψ, T ψ → ψ.IsSentence) (hSat : ∀ ψ, T ψ → Satisfies M ψ) :
    Satisfies M φ :=
  h.sound (fun ψ hψ ρ _ => (realize_of_isSentence (hSent ψ hψ) ρ).mpr (hSat ψ hψ))
    (fun _ => ∅) (fun _ => TransitiveModel.empty_mem M)

end TopologyByExample.Forcing
