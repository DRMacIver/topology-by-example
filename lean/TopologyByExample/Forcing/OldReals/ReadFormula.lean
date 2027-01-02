/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.RandomGuess.PureArith
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.OldReals.PrimitiveTerms

/-!
# Uniform formulas for arithmetic relations with two real parameters

The bounded formula for the arithmetic relation assumes two additional parameters,
the table of all programs and ω. Both are given by uniform terms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel TreePoset CaptureFormula FormulaMeta PartitionTight RandomGuess

/-- Supply the five variables used by the bounded formula. -/
private def inputs (a b i p w : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => i
  | 1 => a
  | 2 => b
  | 3 => p
  | _ => w

/-- The relation is given on real and number codes by one uniform formula. -/
public theorem uniform_of_par {R : Set ℕ → Set ℕ → ℕ → Prop} (h : PAr.{u} R) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (Uniform fun _ _ ρ ↦ P (ρ 0) (ρ 1) (ρ 2)) ∧
      ∀ A B i, P (natSet A) (natSet B) (zfNat i) ↔ R A B i := by
  obtain ⟨Q, hQ, hq⟩ := h
  have hu : Uniform fun _ _ ρ ↦ Q (inputs (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
    refine ((Uniform.bounded hQ).reindex
      (fun | 0 => 2 | 1 => 0 | 2 => 1 | 3 => 3 | _ => 4)).of_iff fun _ _ ρ _ ↦ ?_
    apply iff_of_eq
    apply congrArg Q
    funext n
    match n with
    | 0 | 1 | 2 | 3 | _ + 4 => rfl
  refine ⟨fun a b i ↦ Q (inputs a b i primSet ZFSet.omega),
    app₅ (R := fun _ _ a b i p w ↦ Q (inputs a b i p w)) hu
      (.var 0) (.var 1) (.var 2) term_primSet .omega, fun A B i ↦ ?_⟩
  refine (hq _ rfl rfl A B i rfl rfl rfl).trans ?_
  simp only [Encodable.decode_nat, Option.some.injEq, exists_eq_left']

end TopologyByExample.Forcing.OldReals
