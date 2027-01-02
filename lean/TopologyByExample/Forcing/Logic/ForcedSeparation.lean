/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Presentation

/-!
# Forcing Separation by cutting a name

A cut retains the entries satisfying a formula, with labels
refined to conditions forcing the formula. Transport along forced
equality lets the same cut represent every other name for a member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

namespace Presentation

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P} {A : S.Presentation}
  {p q r : P.Condition} {x y z a b : S.Name}

/-- A name obtained by imposing a forcing condition on the original entries. -/
def Cut (A : S.Presentation) (a b : S.Name) (φ : ZFFormula) (ρ : Nat → S.Name) : Prop :=
  ∀ p x, A.active p x b ↔ A.active p x a ∧ S.force p φ (cons x ρ)

/-- Closure under first-order cuts with parameters. -/
def Cuts (A : S.Presentation) : Prop :=
  ∀ a φ ρ, ∃ b, A.Cut a b φ ρ

variable {φ : ZFFormula} {ρ : Nat → S.Name}

theorem Cut.child (h : A.Cut a b φ ρ) (hx : A.Child x b) : A.Child x a := by
  obtain ⟨q, hq⟩ := hx
  exact ((h q x).mp hq).1.child

theorem Cut.mem (h : A.Cut a b φ ρ) :
    S.mem p x b ↔ S.mem p x a ∧ S.force p φ (cons x ρ) := by
  constructor
  · intro hx
    apply A.by_entries ((S.regular_mem x a).and (S.regular φ (cons x ρ))) hx
    intro q _ y hy he
    obtain ⟨ha, hf⟩ := (h q y).mp hy
    exact ⟨ha.mem.left he.symm, hf.replace he.symm⟩
  rintro ⟨ha, hf⟩
  apply A.by_entries (S.regular_mem x b) ha
  intro q hq y hy he
  exact ((h q y).mpr ⟨hy, (hf.mono hq).replace he⟩).mem.left he.symm

/-- No bound on the unused variables is needed for the forcing proof itself. -/
theorem Cuts.forces (h : A.Cuts) (φ : ZFFormula) (n : Nat) (p : P.Condition) :
    S.Forces p (zfcSeparation φ n) := by
  apply Forces.allN
  intro ρ
  refine force_all.mpr fun a => ?_
  obtain ⟨b, hb⟩ := h a φ ρ
  refine force.ex_intro (x := b) (force_all.mpr fun x => force_iff.mpr fun q _ => ?_)
  have e : cons x (cons b (cons a ρ)) ∘ (fun | 0 => 0 | k + 1 => k + 3) = cons x ρ := by
    funext i
    cases i <;> rfl
  exact hb.mem.trans (and_congr Iff.rfl
    ((force_reindex _).trans (iff_of_eq (congrArg (S.force q φ) e))).symm)

end Presentation

end NameModel

end TopologyByExample.Forcing
