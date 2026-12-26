/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Ring.Nat
public import TopologyByExample.Forcing.Model.Basic

/-!
# Provability and soundness

A Hilbert system for first-order logic with equality over the formulas of set theory, and its
soundness: what is provable from a theory holds in every transitive model of the theory. This gives
the word "provable" in the independence theorems its meaning.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Substitution, Shifting, and Free-Variable Bounds -/

/-- Substitute variable `k` for variable `0`, shifting all higher free variables down by `1`. -/
def ZFFormula.subst0 (k : ℕ) (φ : ZFFormula) : ZFFormula :=
  φ.reindex (fun | 0 => k | n + 1 => n)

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

theorem freeBound_reindex_le {φ : ZFFormula} {f : ℕ → ℕ} {m k : ℕ}
    (hφ : φ.freeBound ≤ m) (hf : ∀ i < m, f i < k) :
    (φ.reindex f).freeBound ≤ k := by
  induction φ generalizing f m k with
  | mem i j =>
    simp only [reindex, freeBound] at hφ ⊢
    exact max_le (hf i (by omega)) (hf j (by omega))
  | eq i j =>
    simp only [reindex, freeBound] at hφ ⊢
    exact max_le (hf i (by omega)) (hf j (by omega))
  | not φ ih => exact ih hφ hf
  | and φ ψ ih₁ ih₂ =>
    simp only [reindex, freeBound] at hφ ⊢
    exact max_le (ih₁ (le_trans (le_max_left _ _) hφ) hf)
      (ih₂ (le_trans (le_max_right _ _) hφ) hf)
  | ex φ ih =>
    simp only [reindex, freeBound] at hφ ⊢
    have h1 : (φ.reindex (liftMap f)).freeBound ≤ k + 1 := by
      refine ih (m := m + 1) (by omega) fun i hi => ?_
      cases i with
      | zero => simp [liftMap]
      | succ i =>
        simp only [liftMap]
        exact Nat.succ_lt_succ (hf i (by omega))
    omega

/-- Prepend `n` universal quantifiers to a formula. -/
def ZFFormula.allN : ℕ → ZFFormula → ZFFormula
  | 0, φ => φ
  | n + 1, φ => (allN n φ).all

theorem freeBound_allN (n : ℕ) (φ : ZFFormula) : (allN n φ).freeBound = φ.freeBound - n := by
  induction n with
  | zero => simp [allN]
  | succ n ih =>
    simp only [allN, ZFFormula.all, freeBound, ih]
    omega

/-! ### Hilbert Proof System and Soundness -/

/-- Hilbert-style first-order provability with equality over `ZFFormula`. -/
inductive Provable (T : Set ZFFormula) : ZFFormula → Prop
  /-- Non-logical axiom from `T`. -/
  | ax {φ : ZFFormula} : φ ∈ T → Provable T φ
  /-- Modus ponens. -/
  | mp {φ ψ : ZFFormula} : Provable T (φ.imp ψ) → Provable T φ → Provable T ψ
  /-- Propositional axiom K: `φ → (ψ → φ)`. -/
  | propK (φ ψ : ZFFormula) : Provable T (φ.imp (ψ.imp φ))
  /-- Propositional axiom S: `(φ → (ψ → χ)) → ((φ → ψ) → (φ → χ))`. -/
  | propS (φ ψ χ : ZFFormula) :
      Provable T ((φ.imp (ψ.imp χ)).imp ((φ.imp ψ).imp (φ.imp χ)))
  /-- Contraposition: `(¬ φ → ¬ ψ) → (ψ → φ)`. -/
  | propContra (φ ψ : ZFFormula) :
      Provable T (((ZFFormula.not φ).imp (.not ψ)).imp (ψ.imp φ))
  /-- Conjunction introduction: `φ → (ψ → φ ∧ ψ)`. -/
  | andIntro (φ ψ : ZFFormula) : Provable T (φ.imp (ψ.imp (.and φ ψ)))
  /-- Conjunction left elimination: `φ ∧ ψ → φ`. -/
  | andElimL (φ ψ : ZFFormula) : Provable T ((ZFFormula.and φ ψ).imp φ)
  /-- Conjunction right elimination: `φ ∧ ψ → ψ`. -/
  | andElimR (φ ψ : ZFFormula) : Provable T ((ZFFormula.and φ ψ).imp ψ)
  /-- Existential introduction: `φ[v_k / v_0] → ∃ v_0, φ`. -/
  | exIntro (φ : ZFFormula) (k : ℕ) : Provable T ((φ.subst0 k).imp (.ex φ))
  /-- Existential elimination: from `φ → ψ↑1`, derive `(∃ v_0, φ) → ψ`. -/
  | exElim {φ ψ : ZFFormula} :
      Provable T (φ.imp (ψ.shift 1)) → Provable T ((ZFFormula.ex φ).imp ψ)
  /-- Equality reflexivity: `v_i = v_i`. -/
  | eqRefl (i : ℕ) : Provable T (.eq i i)
  /-- Equality symmetry: `v_i = v_j → v_j = v_i`. -/
  | eqSymm (i j : ℕ) : Provable T ((ZFFormula.eq i j).imp (.eq j i))
  /-- Equality transitivity: `v_i = v_j → (v_j = v_k → v_i = v_k)`. -/
  | eqTrans (i j k : ℕ) :
      Provable T ((ZFFormula.eq i j).imp ((ZFFormula.eq j k).imp (.eq i k)))
  /-- Membership congruence:
  `v_{i₁} = v_{i₂} → (v_{j₁} = v_{j₂} → (v_{i₁} ∈ v_{j₁} → v_{i₂} ∈ v_{j₂}))`. -/
  | eqMem (i₁ i₂ j₁ j₂ : ℕ) :
      Provable T ((ZFFormula.eq i₁ i₂).imp
        ((ZFFormula.eq j₁ j₂).imp ((ZFFormula.mem i₁ j₁).imp (.mem i₂ j₂))))

/-- **Soundness of first-order logic:** if every axiom of `T` holds in `M` under every assignment
in `M`, then every formula provable from `T` holds in `M` under every assignment in `M`. -/
theorem Provable.sound {T : Set ZFFormula} {φ : ZFFormula} (h : Provable T φ)
    {M : Set ZFSet.{u}} (hT : ∀ ψ ∈ T, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → Realize M ψ ρ) :
    ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → Realize M φ ρ := by
  induction h with
  | ax hmem => exact hT _ hmem
  | mp _ _ ih₁ ih₂ =>
    intro ρ hρ
    exact (realize_imp M _ _ ρ).mp (ih₁ ρ hρ) (ih₂ ρ hρ)
  | propK _ _ => intro ρ _; simp only [realize_imp]; tauto
  | propS _ _ _ => intro ρ _; simp only [realize_imp]; tauto
  | propContra _ _ => intro ρ _; simp only [realize_imp, realize_not]; tauto
  | andIntro _ _ => intro ρ _; simp only [realize_imp, realize_and]; tauto
  | andElimL _ _ => intro ρ _; simp only [realize_imp, realize_and]; tauto
  | andElimR _ _ => intro ρ _; simp only [realize_imp, realize_and]; tauto
  | exIntro φ k =>
    intro ρ hρ
    rw [realize_imp, realize_ex, realize_subst0]
    exact fun hφ => ⟨ρ k, hρ k, hφ⟩
  | exElim _ ih =>
    intro ρ hρ
    rw [realize_imp, realize_ex]
    rintro ⟨x, hxM, hφ⟩
    have h' := ih (envCons x ρ) (fun | 0 => hxM | i + 1 => hρ i)
    rw [realize_imp, realize_shift_one] at h'
    exact h' hφ
  | eqRefl _ => intro ρ _; rfl
  | eqSymm _ _ => intro ρ _; simp only [realize_imp, realize_eq]; exact Eq.symm
  | eqTrans _ _ _ => intro ρ _; simp only [realize_imp, realize_eq]; exact Eq.trans
  | eqMem _ _ _ _ =>
    intro ρ _
    simp only [realize_imp, realize_eq, realize_mem]
    intro hi hj hmem
    rwa [← hi, ← hj]

/-- Sentence soundness for a transitive model `M`: if every sentence in `T` is satisfied by `M`,
then every formula provable from `T` is satisfied by `M`. -/
theorem Provable.satisfies_of_sentences {T : Set ZFFormula} {φ : ZFFormula} (h : Provable T φ)
    {M : Set ZFSet.{u}} [TransitiveModel M]
    (hSent : ∀ ψ ∈ T, ψ.IsSentence) (hSat : ∀ ψ ∈ T, Satisfies M ψ) :
    Satisfies M φ :=
  h.sound (fun ψ hψ ρ _ => (realize_of_isSentence (hSent ψ hψ) ρ).mpr (hSat ψ hψ))
    (fun _ => ∅) (fun _ => TransitiveModel.empty_mem M)

end TopologyByExample.Forcing
