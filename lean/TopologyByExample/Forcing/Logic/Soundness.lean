/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Structure

/-!
# Soundness for arbitrary membership structures

Every rule is valid for every binary membership relation. Assumptions on
membership enter the argument only when validating the axioms of a theory.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable (M : MembershipModel.{u})

theorem eval_subst0 (k : Nat) (φ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval (φ.subst0 k) ρ ↔ M.eval φ (cons (ρ k) ρ) := by
  rw [subst0, eval_reindex]
  refine M.eval_congr fun i _ => ?_
  cases i <;> rfl

theorem eval_shift_one (φ : ZFFormula) (x : M.Domain) (ρ : Nat → M.Domain) :
    M.eval (φ.shift 1) (cons x ρ) ↔ M.eval φ ρ := by
  rw [shift, eval_reindex]
  exact M.eval_congr fun _ _ => rfl

variable {M} {T U : ZFFormula → Prop} {φ : ZFFormula}

/-- Every theorem of a model's theory holds in it. -/
theorem Models.sound (h : M.Models T) (p : Provable T φ) : M.Holds φ := by
  induction p with
  | ax ha => exact h _ ha
  | mp _ _ ih ik => exact fun ρ => (M.eval_imp _ _ ρ).mp (ih ρ) (ik ρ)
  | propK _ _ => intro ρ; simp only [eval_imp]; exact fun hp _ => hp
  | propS _ _ _ =>
    intro ρ
    simp only [eval_imp]
    exact fun hp hq hr => hp hr (hq hr)
  | propContra _ _ =>
    intro ρ
    simp only [eval_imp, eval_not]
    exact fun hn hp => Classical.byContradiction fun hq => hn hq hp
  | andIntro _ _ => intro ρ; simp only [eval_imp, eval_and]; exact And.intro
  | andElimL _ _ => intro ρ; simp only [eval_imp, eval_and]; exact And.left
  | andElimR _ _ => intro ρ; simp only [eval_imp, eval_and]; exact And.right
  | exIntro φ k =>
    intro ρ
    rw [eval_imp, eval_ex, eval_subst0]
    exact fun hp => ⟨_, hp⟩
  | exElim _ ih =>
    intro ρ
    rw [eval_imp, eval_ex]
    rintro ⟨x, hx⟩
    have hp := ih (cons x ρ)
    rw [eval_imp, eval_shift_one] at hp
    exact hp hx
  | eqRefl _ => intro ρ; rfl
  | eqSymm _ _ => intro ρ; simp only [eval_imp, eval_eq]; exact Eq.symm
  | eqTrans _ _ _ => intro ρ; simp only [eval_imp, eval_eq]; exact Eq.trans
  | eqMem _ _ _ _ =>
    intro ρ
    simp only [eval_imp, eval_eq, eval_mem]
    intro hi hj hm
    rwa [← hi, ← hj]

/-- Forget any collection of axioms. -/
theorem Models.restrict (h : M.Models U) (hTU : ∀ ψ, T ψ → U ψ) : M.Models T :=
  fun ψ hψ => h ψ (hTU ψ hψ)

/-- The model refutes a claim of provability. -/
theorem Models.not_provable (h : M.Models T) (hn : ¬ M.Holds φ) : ¬ Provable T φ :=
  fun p => hn (h.sound p)

/-- A model witnesses syntactic consistency. -/
theorem Models.consistent (h : M.Models T) : ¬ Provable T bot := by
  obtain ⟨x⟩ := M.nonempty
  exact h.not_provable fun hf => hf (fun _ => x) rfl

/-- A model cannot satisfy both a formula and its negation. -/
theorem Holds.not_provable_neg (h : M.Holds φ) (hT : M.Models T) :
    ¬ Provable T (.not φ) := by
  obtain ⟨x⟩ := M.nonempty
  exact hT.not_provable fun hf => hf (fun _ => x) (h _)

end TopologyByExample.Forcing.MembershipModel
