/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Propositional
public import TopologyByExample.Forcing.Logic.Structure

/-!
# Renaming in formal derivations

A theory of sentences is fixed by every variable substitution. The
proof for existential elimination checks that renaming free variables
commutes with the eigenvariable shift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


namespace ZFFormula

theorem reindex_congr {f g : Nat → Nat} (h : ∀ i < p.freeBound, f i = g i) :
    p.reindex f = p.reindex g := by
  induction p generalizing f g with
  | mem i j | eq i j =>
    simp only [freeBound] at h
    simp only [reindex, h i (by omega), h j (by omega)]
  | not φ ih => exact congrArg ZFFormula.not (ih h)
  | and φ ψ ih ik =>
    simp only [freeBound] at h
    rw [reindex, reindex, ih (g := g) (fun i hi => h i (by omega)),
      ik (g := g) (fun i hi => h i (by omega))]
  | ex φ ih =>
    simp only [freeBound] at h
    refine congrArg ZFFormula.ex (ih ?_)
    intro i hi
    cases i with
    | zero => rfl
    | succ i => exact congrArg Nat.succ (h i (by omega))

theorem IsSentence.fixed (h : p.IsSentence) (f : Nat → Nat) : p.reindex f = p :=
  (reindex_congr (p := p) (f := f) (g := id)
    (fun _ hi => (Nat.not_lt_zero _ (h ▸ hi)).elim)).trans p.reindex_id

theorem subst0_lift (φ : ZFFormula) (f : Nat → Nat) (k : Nat) :
    (φ.reindex (liftMap f)).subst0 k = φ.reindex (MembershipModel.cons k f) := by
  rw [subst0, reindex_comp]
  apply reindex_congr
  intro i _
  cases i <;> rfl

theorem reindex_subst0 (φ : ZFFormula) (f : Nat → Nat) (k : Nat) :
    (φ.subst0 k).reindex f = (φ.reindex (liftMap f)).subst0 (f k) := by
  rw [subst0_lift, subst0, reindex_comp]
  apply reindex_congr
  intro i _
  cases i <;> rfl

theorem reindex_shift_lift (φ : ZFFormula) (f : Nat → Nat) :
    (φ.shift 1).reindex (liftMap f) = (φ.reindex f).shift 1 := by
  simp only [shift, reindex_comp]
  rfl

end ZFFormula

theorem Provable.rename (h : Provable T p) (ht : ∀ φ, T φ → φ.IsSentence)
    (f : Nat → Nat) : Provable T (p.reindex f) := by
  induction h generalizing f with
  | ax h => rw [(ht _ h).fixed]; exact .ax h
  | mp _ _ hp hq => exact .mp (hp f) (hq f)
  | propK p q => exact .propK (p.reindex f) (q.reindex f)
  | propS p q r => exact .propS (p.reindex f) (q.reindex f) (r.reindex f)
  | propContra p q => exact .propContra (p.reindex f) (q.reindex f)
  | andIntro p q => exact .andIntro (p.reindex f) (q.reindex f)
  | andElimL p q => exact .andElimL (p.reindex f) (q.reindex f)
  | andElimR p q => exact .andElimR (p.reindex f) (q.reindex f)
  | exIntro p k =>
    rw [reindex_imp, reindex_subst0]
    exact .exIntro _ _
  | @exElim φ ψ _ ih =>
    have h := ih (liftMap f)
    rw [reindex_imp, reindex_shift_lift] at h
    exact .exElim h
  | eqRefl i => exact .eqRefl (f i)
  | eqSymm i j => exact .eqSymm (f i) (f j)
  | eqTrans i j k => exact .eqTrans (f i) (f j) (f k)
  | eqMem i j k l => exact .eqMem (f i) (f j) (f k) (f l)

end TopologyByExample.Forcing
