/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Formula

/-!
# First-order deduction in the language of membership

The theory is a predicate on formulas. All the rules and the proofs about
renaming already make sense before fixing any universe of sets.

This file was written by Gemini (Google's AI model) and adapted by Codex
(OpenAI's AI model) under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFFormula

/-- Substitute variable `k` for variable `0`, shifting all higher free variables down by `1`. -/
def ZFFormula.subst0 (k : Nat) (φ : ZFFormula) : ZFFormula :=
  φ.reindex (fun | 0 => k | n + 1 => n)

theorem freeBound_reindex_le {φ : ZFFormula} {f : Nat → Nat} {m k : Nat}
    (hφ : φ.freeBound ≤ m) (hf : ∀ i < m, f i < k) :
    (φ.reindex f).freeBound ≤ k := by
  induction φ generalizing f m k with
  | mem i j =>
    simp only [reindex, freeBound] at hφ ⊢
    exact Nat.max_le.mpr ⟨hf i (by omega), hf j (by omega)⟩
  | eq i j =>
    simp only [reindex, freeBound] at hφ ⊢
    exact Nat.max_le.mpr ⟨hf i (by omega), hf j (by omega)⟩
  | not φ ih => exact ih hφ hf
  | and φ ψ ih₁ ih₂ =>
    simp only [reindex, freeBound] at hφ ⊢
    exact Nat.max_le.mpr ⟨ih₁ (Nat.le_trans (Nat.le_max_left _ _) hφ) hf,
      ih₂ (Nat.le_trans (Nat.le_max_right _ _) hφ) hf⟩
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
def ZFFormula.allN : Nat → ZFFormula → ZFFormula
  | 0, φ => φ
  | n + 1, φ => (allN n φ).all

theorem freeBound_allN (n : Nat) (φ : ZFFormula) : (allN n φ).freeBound = φ.freeBound - n := by
  induction n with
  | zero => simp [allN]
  | succ n ih =>
    simp only [allN, ZFFormula.all, freeBound, ih]
    omega

/-! ### Hilbert proof system -/

/-- Hilbert-style first-order provability with equality over `ZFFormula`. -/
inductive Provable (T : ZFFormula → Prop) : ZFFormula → Prop
  /-- Non-logical axiom from `T`. -/
  | ax {φ : ZFFormula} : T φ → Provable T φ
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
  | exIntro (φ : ZFFormula) (k : Nat) : Provable T ((φ.subst0 k).imp (.ex φ))
  /-- Existential elimination: from `φ → ψ↑1`, derive `(∃ v_0, φ) → ψ`. -/
  | exElim {φ ψ : ZFFormula} :
      Provable T (φ.imp (ψ.shift 1)) → Provable T ((ZFFormula.ex φ).imp ψ)
  /-- Equality reflexivity: `v_i = v_i`. -/
  | eqRefl (i : Nat) : Provable T (.eq i i)
  /-- Equality symmetry: `v_i = v_j → v_j = v_i`. -/
  | eqSymm (i j : Nat) : Provable T ((ZFFormula.eq i j).imp (.eq j i))
  /-- Equality transitivity: `v_i = v_j → (v_j = v_k → v_i = v_k)`. -/
  | eqTrans (i j k : Nat) :
      Provable T ((ZFFormula.eq i j).imp ((ZFFormula.eq j k).imp (.eq i k)))
  /-- Membership congruence:
  `v_{i₁} = v_{i₂} → (v_{j₁} = v_{j₂} → (v_{i₁} ∈ v_{j₁} → v_{i₂} ∈ v_{j₂}))`. -/
  | eqMem (i₁ i₂ j₁ j₂ : Nat) :
      Provable T ((ZFFormula.eq i₁ i₂).imp
        ((ZFFormula.eq j₁ j₂).imp ((ZFFormula.mem i₁ j₁).imp (.mem i₂ j₂))))

/-- Replay a derivation in any theory proving its assumptions. -/
theorem Provable.cut {T U : ZFFormula → Prop} {φ : ZFFormula} (h : Provable T φ)
    (hm : ∀ ψ, T ψ → Provable U ψ) :
    Provable U φ := by
  induction h with
  | ax h => exact hm _ h
  | mp _ _ h k => exact .mp h k
  | propK φ ψ => exact .propK φ ψ
  | propS φ ψ χ => exact .propS φ ψ χ
  | propContra φ ψ => exact .propContra φ ψ
  | andIntro φ ψ => exact .andIntro φ ψ
  | andElimL φ ψ => exact .andElimL φ ψ
  | andElimR φ ψ => exact .andElimR φ ψ
  | exIntro φ k => exact .exIntro φ k
  | exElim _ h => exact .exElim h
  | eqRefl i => exact .eqRefl i
  | eqSymm i j => exact .eqSymm i j
  | eqTrans i j k => exact .eqTrans i j k
  | eqMem i j k l => exact .eqMem i j k l

/-- A proof remains a proof when more axioms are available. -/
theorem Provable.mono {T U : ZFFormula → Prop} {φ : ZFFormula} (h : Provable T φ)
    (hTU : ∀ ψ, T ψ → U ψ) : Provable U φ := by
  exact h.cut fun ψ hp => .ax (hTU ψ hp)

end TopologyByExample.Forcing
