/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularSupport

/-!
# Coding labelled finite tuples by countable conditions

Use five tags for the two bit assignments, the tuple graph, the
equality pattern and the bits of the branches in the tuple. On any
overlap compatible codes agree on all these relations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod omega)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The ambient set of indices for the controls. -/
def labels (B : ZFSet.{u}) : ZFSet.{u} := prod omega (prod B B)

/-- The level-zero location for one control bit. -/
def loc (t i j : ZFSet.{u}) : ZFSet.{u} := pair (pair t (pair i j)) ∅

/-- Five binary relations on the shared support of each record. -/
def fact (A x p q t i j : ZFSet.{u}) : Prop :=
  (t = zfNat 0 ∧ pair (pair i j) (zfNat 1) ∈ p) ∨
  (t = zfNat 1 ∧ pair (pair i j) (zfNat 1) ∈ q) ∨
  (t = zfNat 2 ∧ pair i j ∈ x) ∨
  (t = zfNat 3 ∧ ∃ a ∈ A, pair i a ∈ x ∧ pair j a ∈ x) ∨
  (t = zfNat 4 ∧ ∃ a ∈ A, pair i a ∈ x ∧ pair (pair a j) (zfNat 1) ∈ p)

/-- A condition containing a complete record over a support W. -/
def Records (A W x p q d : ZFSet.{u}) : Prop :=
  x ⊆ prod W W ∧ dom p ⊆ prod W W ∧ dom q ⊆ prod W W ∧
  ∀ t ∈ omega, ∀ i ∈ W, ∀ j ∈ W, ∃ b ∈ zfNat 2,
    pair (loc t i j) b ∈ d ∧ (b = zfNat 1 ↔ fact A x p q t i j)

private theorem nat_mem (n : ℕ) : zfNat.{u} n ∈ M :=
  TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)

private theorem bit_def (p i j : ℕ) :
    DefinablePred M (fun ρ ↦ pair (pair (ρ i) (ρ j)) (zfNat 1) ∈ ρ p) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h : DefinablePred M (fun ρ ↦ ∃ z ∈ M,
      z = pair (ρ i) (ρ j) ∧ pair z (zfNat 1) ∈ ρ p) :=
    DefinablePred.ex ((Delta0Pred.isPair ht he (i+1) (j+1) 0).toDefinable.and
      ((Delta0Pred.pair_mem ht he 1 0 (p+2)).spec (nat_mem 1)).toDefinable)
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, TransitiveModel.pair_mem (hρ i) (hρ j), rfl, h⟩⟩

theorem fact_def {A : ZFSet.{u}} (ha : A ∈ M) (x p q t i j : ℕ) :
    DefinablePred M (fun ρ ↦ fact A (ρ x) (ρ p) (ρ q) (ρ t) (ρ i) (ρ j)) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have tag := fun n ↦ DefinablePred.eq_const (M := M) (nat_mem n) t
  exact ((tag 0).and (bit_def p i j)).or
    (((tag 1).and (bit_def q i j)).or
      (((tag 2).and (Delta0Pred.pair_mem ht he i j x).toDefinable).or
        (((tag 3).and (DefinablePred.bex_const ht ha
          ((Delta0Pred.pair_mem ht he (i+1) 0 (x+1)).toDefinable.and
            (Delta0Pred.pair_mem ht he (j+1) 0 (x+1)).toDefinable))).or
        ((tag 4).and (DefinablePred.bex_const ht ha
          ((Delta0Pred.pair_mem ht he (i+1) 0 (x+1)).toDefinable.and
            (bit_def (p+1) 0 (j+1))))))))

theorem loc_mem {t i j : ZFSet.{u}} (ht : t ∈ M) (hi : i ∈ M) (hj : j ∈ M) :
    loc t i j ∈ M :=
  TransitiveModel.pair_mem (TransitiveModel.pair_mem ht (TransitiveModel.pair_mem hi hj))
    (TransitiveModel.empty_mem M)

theorem loc_def (z t i j : ℕ) :
    DefinablePred M (fun ρ ↦ ρ z = loc (ρ t) (ρ i) (ρ j)) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h : DefinablePred M (fun ρ ↦ ∃ a ∈ M, a = pair (ρ i) (ρ j) ∧
      ∃ b ∈ M, b = pair (ρ t) a ∧ ρ z = pair b ∅) :=
    DefinablePred.ex ((Delta0Pred.isPair ht he (i+1) (j+1) 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isPair ht he (t+2) 1 0).toDefinable.and
        ((Delta0Pred.isPair ht he 1 0 (z+3)).spec (TransitiveModel.empty_mem M)).toDefinable)))
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩
    exact h
  · intro h
    have ha := TransitiveModel.pair_mem (hρ i) (hρ j)
    exact ⟨_, ha, rfl, _, TransitiveModel.pair_mem (hρ t) ha, rfl, h⟩

private theorem recorded_def (d t i j b : ℕ) :
    DefinablePred M (fun ρ ↦ pair (loc (ρ t) (ρ i) (ρ j)) (ρ b) ∈ ρ d) := by
  have h : DefinablePred M (fun ρ ↦ ∃ z ∈ M, z = loc (ρ t) (ρ i) (ρ j) ∧
      pair z (ρ b) ∈ ρ d) :=
    DefinablePred.ex ((loc_def 0 (t+1) (i+1) (j+1)).and
      (Delta0Pred.pair_mem TransitiveModel.trans TransitiveModel.nonempty 0 (b+1)
        (d+1)).toDefinable)
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, loc_mem (hρ t) (hρ i) (hρ j), rfl, h⟩⟩

private theorem support_def (x w : ℕ) :
    DefinablePred M (fun ρ ↦ ρ x ⊆ prod (ρ w) (ρ w)) := by
  have ht := TransitiveModel.trans (M := M)
  exact (DefinablePred.ball ht x (DefinablePred.bex ht (w+1)
    (DefinablePred.bex ht (w+2)
      (Delta0Pred.isPair ht TransitiveModel.nonempty 1 0 2).toDefinable))).of_iff
      fun _ _ ↦ ⟨fun h _ hz ↦ ZFSet.mem_prod.mpr (h _ hz),
        fun h _ hz ↦ ZFSet.mem_prod.mp (h hz)⟩

private theorem dom_support_def (p w : ℕ) :
    DefinablePred M (fun ρ ↦ dom (ρ p) ⊆ prod (ρ w) (ρ w)) := by
  have h : DefinablePred M (fun ρ ↦ ∃ a ∈ M, a = dom (ρ p) ∧ a ⊆ prod (ρ w) (ρ w)) :=
    DefinablePred.ex ((Delta0Pred.isDom TransitiveModel.trans TransitiveModel.nonempty
      (p+1) 0).toDefinable.and (support_def 0 (w+1)))
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, dom_mem (hρ p), rfl, h⟩⟩

theorem records_def {A : ZFSet.{u}} (ha : A ∈ M) (w x p q d : ℕ) :
    DefinablePred M (fun ρ ↦ Records A (ρ w) (ρ x) (ρ p) (ρ q) (ρ d)) := by
  have ht := TransitiveModel.trans (M := M)
  exact (support_def x w).and ((dom_support_def p w).and ((dom_support_def q w).and
    (DefinablePred.ball_const ht TransitiveModel.omega_mem (DefinablePred.ball ht (w+1)
      (DefinablePred.ball ht (w+2) (DefinablePred.bex_const ht (nat_mem 2)
        ((recorded_def (d+4) 3 2 1 0).and ((DefinablePred.eq_const (nat_mem 1) 0).iff
          (fact_def ha (x+4) (p+4) (q+4) 3 2 1)))))))))

end TopologyByExample.Forcing.Singular
