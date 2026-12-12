/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Structure
public import TopologyByExample.Forcing.AxiomConsistency

/-!
# Formulas with an interpretation in every transitive model

Each constructor pairs set-theoretic syntax with a predicate and a proof
that the formula realizes it. In particular the code for cardinality uses
the internal successor of ω and injections in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing


open ZFFormula

/-- A formula with its verified interpretation. -/
structure Code where
  /-- Set-theoretic formula, with de Bruijn indices. -/
  formula : ZFFormula
  /-- Interpretation on assignments. -/
  pred : ∀ M : Set ZFSet.{0}, [TransitiveModel M] → (ℕ → ZFSet.{0}) → Prop
  /-- Agreement with first-order semantics. -/
  realizes : ∀ {M : Set ZFSet.{0}} [TransitiveModel M] (ρ : ℕ → ZFSet.{0}),
    (∀ i, ρ i ∈ M) → (Realize M formula ρ ↔ pred M ρ)

namespace Code

variable {M : Set ZFSet.{0}}

theorem good_env {ρ : ℕ → ZFSet.{0}} (h : ∀ i, ρ i ∈ M) {x} (hx : x ∈ M) :
    ∀ i, envCons x ρ i ∈ M
  | 0 => hx
  | i+1 => h i

/-- Conjunction. -/
def conj (p q : Code) : Code where
  formula := .and p.formula q.formula
  pred M _ ρ := p.pred M ρ ∧ q.pred M ρ
  realizes ρ h := (realize_and ..).trans (and_congr (p.realizes ρ h) (q.realizes ρ h))

/-- Implication. -/
def implies (p q : Code) : Code where
  formula := .imp p.formula q.formula
  pred M _ ρ := p.pred M ρ → q.pred M ρ
  realizes ρ h := (realize_imp ..).trans (imp_congr (p.realizes ρ h) (q.realizes ρ h))

/-- Negation. -/
def neg (p : Code) : Code where
  formula := .not p.formula
  pred M _ ρ := ¬ p.pred M ρ
  realizes ρ h := (realize_not ..).trans (not_congr (p.realizes ρ h))

/-- Universal quantification in the model. -/
def every (p : Code) : Code where
  formula := .all p.formula
  pred M _ ρ := ∀ x ∈ M, p.pred M (envCons x ρ)
  realizes _ h := (realize_all ..).trans <| forall_congr' fun _ => forall_congr' fun hx =>
    p.realizes _ (good_env h hx)

/-- Existential quantification in the model. -/
def someVar (p : Code) : Code where
  formula := .ex p.formula
  pred M _ ρ := ∃ x ∈ M, p.pred M (envCons x ρ)
  realizes _ h := (realize_ex ..).trans <| exists_congr fun _ => and_congr_right fun hx =>
    p.realizes _ (good_env h hx)

/-- Bounded universal quantification. -/
def allIn (i : ℕ) (p : Code) : Code where
  formula := ball i p.formula
  pred M _ ρ := ∀ x ∈ ρ i, p.pred M (envCons x ρ)
  realizes _ h := (realize_ball_of_transitive TransitiveModel.trans (h i)).trans <|
    forall_congr' fun _ => forall_congr' fun hx =>
      p.realizes _ (good_env h (TransitiveModel.trans (h i) hx))

/-- Bounded existential quantification. -/
def someIn (i : ℕ) (p : Code) : Code where
  formula := bex i p.formula
  pred M _ ρ := ∃ x ∈ ρ i, p.pred M (envCons x ρ)
  realizes _ h := (realize_bex_of_transitive TransitiveModel.trans (h i)).trans <|
    exists_congr fun _ => and_congr_right fun hx =>
      p.realizes _ (good_env h (TransitiveModel.trans (h i) hx))

/-- Equality. -/
def same (i j : ℕ) : Code where
  formula := .eq i j
  pred _ _ ρ := ρ i = ρ j
  realizes _ _ := realize_eq ..

/-- Membership. -/
def belongs (i j : ℕ) : Code where
  formula := .mem i j
  pred _ _ ρ := ρ i ∈ ρ j
  realizes _ _ := realize_mem ..

/-- Ternary relation represented by nested ordered pairs. -/
def trip (r a x y : ℕ) : Code where
  formula := .ex (.and (.isPair (x+1) (y+1) 0) (pairMemF (a+1) 0 (r+1)))
  pred _ _ ρ := Trip (ρ r) (ρ a) (ρ x) (ρ y)
  realizes {M} _ ρ h := by
    have t := TransitiveModel.trans (M := M)
    rw [realize_ex]
    constructor
    · rintro ⟨p, hp, hh⟩
      rw [realize_and, realize_isPair t hp, realize_pairMemF (by simpa using h r)] at hh
      simp only [envCons_zero, envCons_succ] at hh
      obtain ⟨rfl, he⟩ := hh
      exact he
    intro hh
    have hp := TransitiveModel.pair_mem (h x) (h y)
    refine ⟨_, hp, ?_⟩
    rw [realize_and, realize_isPair t hp, realize_pairMemF (by simpa using h r)]
    exact ⟨rfl, hh⟩

/-- Injections witnessing the equality of the carrier's size with ℵ₁. -/
def cardinality (i : ℕ) : Code where
  formula := .ex (.and (.isOmega 0) (.ex (.and (isCardSuccF 1 0)
    (.and (hasInjectionF (i+2) 0) (hasInjectionF 0 (i+2))))))
  pred M _ ρ := HasInjectionIn M (ρ i) (aleph1In M) ∧ HasInjectionIn M (aleph1In M) (ρ i)
  realizes {M} _ ρ h := by
    have t := TransitiveModel.trans (M := M)
    rw [realize_ex]
    constructor
    · rintro ⟨w, hw, H⟩
      rw [realize_and, realize_isOmega_iff t hw, realize_ex] at H
      obtain ⟨rfl, k, hk, H'⟩ := H
      rw [realize_and, realize_isCardSuccF_omega rfl hk, realize_and,
        realize_hasInjectionF t (by simpa using h i) hk,
        realize_hasInjectionF t hk (by simpa using h i)] at H'
      obtain ⟨rfl, h'⟩ := H'
      exact h'
    intro hh
    have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
    have hk : aleph1In M ∈ M := aleph1In_mem
    refine ⟨_, hw, ?_⟩
    rw [realize_and, realize_isOmega_iff t hw, realize_ex]
    refine ⟨rfl, _, hk, ?_⟩
    rw [realize_and, realize_isCardSuccF_omega rfl hk, realize_and,
      realize_hasInjectionF t (by simpa using h i) hk,
      realize_hasInjectionF t hk (by simpa using h i)]
    exact ⟨rfl, hh⟩

end Code

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
