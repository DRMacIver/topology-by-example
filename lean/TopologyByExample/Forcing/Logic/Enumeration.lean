/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Formula

/-!
# An enumeration of membership formulas

The language is countable. We need the enumeration only in the
metatheory, to schedule every open formula at some finite stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


namespace ZFFormula

private def pack : Nat → Nat → Nat
  | 0, y => 2 * y + 1
  | n+1, y => 2 * pack n y

private theorem pack_inj {a b c d : Nat} (h : pack a b = pack c d) : a = c ∧ b = d := by
  induction a generalizing c with
  | zero => cases c <;> simp only [pack] at h <;> omega
  | succ a ih =>
    cases c with
    | zero => simp only [pack] at h; omega
    | succ c =>
      simp only [pack] at h
      have e := ih (c := c) (by omega)
      omega

private def number : ZFFormula → Nat
  | .mem i j => 5 * pack i j
  | .eq i j => 5 * pack i j + 1
  | .not φ => 5 * number φ + 2
  | .and φ ψ => 5 * pack (number φ) (number ψ) + 3
  | .ex φ => 5 * number φ + 4

private theorem number_inj (h : number p = number q) : p = q := by
  induction p generalizing q with
  | mem i j =>
    cases q <;> simp only [number] at h <;> try omega
    exact ZFFormula.mem.injEq _ _ _ _ |>.mpr (pack_inj (by omega))
  | eq i j =>
    cases q <;> simp only [number] at h <;> try omega
    exact ZFFormula.eq.injEq _ _ _ _ |>.mpr (pack_inj (by omega))
  | not φ ih =>
    cases q <;> simp only [number] at h <;> try omega
    exact congrArg ZFFormula.not (ih (by omega))
  | and φ ψ ih ik =>
    cases q <;> simp only [number] at h <;> try omega
    rename_i p q
    obtain ⟨e, d⟩ := pack_inj (a := number φ) (b := number ψ) (c := number p) (d := number q)
      (by omega)
    rw [ih e, ik d]
  | ex φ ih =>
    cases q <;> simp only [number] at h <;> try omega
    exact congrArg ZFFormula.ex (ih (by omega))

/-- Enumerate formulas, with repetitions allowed. -/
noncomputable def enumerate (n : Nat) : ZFFormula := by
  classical
  exact if h : ∃ p, number p = n then Classical.choose h else top

theorem enumerated (p : ZFFormula) : ∃ n, enumerate n = p := by
  have h : ∃ q, number q = number p := ⟨p, rfl⟩
  refine ⟨number p, ?_⟩
  simp only [enumerate, dite_eq_left h]
  exact number_inj (Classical.choose_spec h)

end ZFFormula

end TopologyByExample.Forcing
