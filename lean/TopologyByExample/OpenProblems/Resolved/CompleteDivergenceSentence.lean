/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergencePrinciple

/-!
# The sentence for the internal table principle

For the argument after A. Dow's *Compact C-closed spaces need not be sequential*,
the same formula for the table works in the extension and in the universe.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow

open TopologyByExample.Forcing TransitiveModel PureDelta0

private def chart (n : ℕ) (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :=
  Chart.mk T (ρ (n+7)) (ρ (n+6)) (ρ (n+5)) (ρ (n+4)) (ρ (n+3)) (ρ (n+2)) (ρ (n+1)) (ρ n)

private theorem injective (a b f : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f) :=
  (isFunc a b f).and (ball a (ball (a+1) (ball (b+2)
    ((pair_mem 2 0 (f+3)).imp ((pair_mem 1 0 (f+3)).imp (eq 2 1))))))

private theorem injDef (a b : ℕ) :
    PureFormula fun T ρ ↦ HasInjectionIn T (ρ a) (ρ b) :=
  PureFormula.ex (injective (a+1) (b+1) 0).toPureFormula

private theorem bijDef (a b : ℕ) :
    PureFormula fun T ρ ↦ HasBijectionIn T (ρ a) (ρ b) :=
  PureFormula.ex ((injective (a+1) (b+1) 0).and ((isFunc (a+1) (b+1) 0).and
    (ball (b+1) (bex (a+2) (pair_mem 0 1 2))))).toPureFormula

private theorem baseDef : PureFormula.{u} fun T ρ ↦ (chart 0 T ρ).Base :=
  (isOmega 7).toPureFormula.and ((isOrdinal 6).toPureFormula.and ((injDef 6 7).not.and
    ((PureFormula.ball 6 (injDef 0 8)).and (PureFormula.all
      ((mem 0 6).toPureFormula.iff ((subset 0 7).toPureFormula.and
        (PureFormula.bex 8 (bijDef 0 1))))))))

private theorem exitDef (n r i j : ℕ) :
    PureFormula.{u} fun T ρ ↦ (chart n T ρ).Exit (ρ r) (ρ i) (ρ j) :=
  Vote.formula_pass (n+6) (n+4) (n+3) (n+2) (n+1) n r i j

private theorem rowDef (n r k j : ℕ) :
    PureFormula.{u} fun T ρ ↦ (chart n T ρ).Row (ρ r) (ρ k) (ρ j) :=
  PureFormula.ex ((isPair (n+7) (k+1) 0).toPureFormula.and (exitDef (n+1) (r+1) 0 (j+1)))

private theorem coherentDef :
    PureFormula.{u} fun T ρ ↦ (chart 1 T ρ).Coherent (ρ 0) := by
  have h := (ball 0 ((mem 0 3).iff (mem 0 2))).toPureFormula.{u}
  have l := PureFormula.ball 10 (((mem 1 3).toPureFormula.iff (rowDef 4 3 0 1)).iff
    ((mem 1 2).toPureFormula.iff (rowDef 4 2 0 1)))
  have b := PureFormula.ball 0 (((mem 1 3).toPureFormula.iff (exitDef 4 3 0 1)).iff
    ((mem 1 2).toPureFormula.iff (exitDef 4 2 0 1)))
  exact PureFormula.all ((subset 0 8).toPureFormula.imp (PureFormula.ball 8 (h.imp (l.and b))))

private theorem firstDef :
    PureFormula.{u} fun T ρ ↦ (chart 1 T ρ).First (ρ 0) :=
  PureFormula.ball 7 ((exitDef 2 1 0 0).not.and (PureFormula.ball 0 (exitDef 3 2 1 0)))

private theorem localDef :
    PureFormula.{u} fun T ρ ↦ (chart 1 T ρ).Local (ρ 0) := by
  have h := (mem 1 0).toPureFormula.imp ((rowDef.{u} 6 5 0 3).not.imp
    ((PureFormula.ball 2 (rowDef 7 6 1 0)).imp ((rowDef 6 5 0 4).iff (exitDef 6 5 3 4))))
  exact PureFormula.ball 7 (PureFormula.ball 0 (PureFormula.bex 8
    ((subset 0 1).toPureFormula.and (PureFormula.bex 11 (PureFormula.ball 12 h)))))

private theorem rejectsDef :
    PureFormula.{u} fun T ρ ↦ (chart 1 T ρ).Rejects (ρ 0) := by
  have h := PureFormula.ball 8 (PureFormula.bex 10 (PureFormula.ball 11
    ((mem 0 3).toPureFormula.imp ((mem 1 0).toPureFormula.imp (rowDef.{u} 5 4 0 2)))))
  exact PureFormula.all ((subset 0 9).toPureFormula.imp
    ((ball 9 (bex 1 (mem 1 0))).toPureFormula.imp h.not))

private theorem selectsDef :
    PureFormula.{u} fun T ρ ↦ (chart 1 T ρ).Selects (ρ 0) := by
  have p := PureFormula.ball 7 (PureFormula.bex 1 (PureFormula.ball 1 (exitDef.{u} 5 4 1 0)))
  have q := PureFormula.ball 9 (PureFormula.bex 9 (PureFormula.ball 2
    ((mem 0 1).not.toPureFormula.imp (exitDef.{u} 6 5 0 2))))
  exact PureFormula.all ((subset 0 8).toPureFormula.imp (p.imp (PureFormula.ex
    ((subset 0 1).toPureFormula.and ((mem 0 8).not.toPureFormula.and q)))))

private theorem principleDef : PureFormula.{u} fun T _ ↦ Principle T := by
  have h := baseDef.{u}.and (PureFormula.all ((subset 0 7).toPureFormula.imp
    (coherentDef.and (firstDef.and (localDef.and (rejectsDef.and selectsDef))))))
  exact PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex
    (PureFormula.ex (PureFormula.ex (PureFormula.ex h)))))))

/-- One closed sentence for the principle in any transitive model. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Satisfies T φ ↔ Principle T := by
  obtain ⟨φ, hφ⟩ := principleDef.{0}.exists_formula
  exact ⟨_, isSentence_closeAll φ, fun T _ ↦
    realize_closeAll (nonempty (M := T)) φ.freeBound φ (Principle T)
      (hφ T trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem T)⟩

end TopologyByExample.OpenProblems.Resolved.Dow
