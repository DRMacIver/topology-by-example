/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Rename

/-!
# Witnesses for existential formulas

Free variables supply the new names. The variable k must be fresh
for the current finite condition and the matrix. If substituting
that variable leads to a contradiction, rename it to the innermost
slot and discharge it by the calculus's existential elimination rule.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


namespace Henkin

/-- Put k in the new slot and move the remaining variables out by one. -/
def bindName (k i : Nat) : Nat := if i = k then 0 else i + 1

theorem bind_subst0 {k : Nat} (h : p.freeBound ≤ k) :
    (p.subst0 k).reindex (bindName k) = p := by
  rw [subst0, reindex_comp]
  refine (reindex_congr (g := id) ?_).trans (reindex_id _)
  intro i hi
  cases i with
  | zero => simp [Function.comp_apply, bindName]
  | succ i =>
    have e : i ≠ k := by omega
    simp [Function.comp_apply, bindName, e]

theorem bind_shift {k : Nat} (h : p.freeBound ≤ k) :
    p.reindex (bindName k) = p.shift 1 := by
  apply reindex_congr
  intro i hi
  simp [bindName, show i ≠ k by omega]

theorem Viable.witness (h : Viable T p) (ht : ∀ φ, T φ → φ.IsSentence)
    (he : Provable T (p.imp q.ex)) :
    ∃ k, Viable T (p.and (q.subst0 k)) := by
  let k := max q.freeBound (p.imp bot).freeBound
  refine ⟨k, fun hf => ?_⟩
  have e := hf.flip.rename ht (bindName k)
  rw [reindex_imp, bind_subst0 (Nat.le_max_left _ _),
    bind_shift (Nat.le_max_right _ _)] at e
  exact h ((he.chain (.exElim e)).under (.self p))

/-- The decision made at a stage. If the selected assertion is
existential, decide it together with a witness. -/
def Decided (T : ZFFormula → Prop) (p q : ZFFormula) : Prop :=
  Provable T (p.imp q.not) ∨
    (Provable T (p.imp q) ∧ ∀ φ : ZFFormula, q = φ.ex → ∃ k, Provable T (p.imp (φ.subst0 k)))

theorem Viable.extend (h : Viable T p) (ht : ∀ φ, T φ → φ.IsSentence) (q : ZFFormula) :
    ∃ r, Viable T r ∧ Provable T (r.imp p) ∧ Decided T r q := by
  by_cases hv : Viable T (p.and q)
  · by_cases hx : ∃ φ : ZFFormula, q = φ.ex
    · obtain ⟨φ, rfl⟩ := hx
      obtain ⟨k, hk⟩ := hv.witness ht (.andElimR p φ.ex)
      have incl : Provable T (((p.and φ.ex).and (φ.subst0 k)).imp (p.and φ.ex)) :=
        .andElimL _ _
      refine ⟨_, hk, incl.chain (.andElimL _ _),
        .inr ⟨incl.chain (.andElimR _ _), ?_⟩⟩
      rintro ψ he
      have eq : φ = ψ := ZFFormula.ex.inj he
      subst ψ
      exact ⟨k, .andElimR _ _⟩
    · exact ⟨_, hv, .andElimL _ _, .inr ⟨.andElimR _ _, fun φ e => (hx ⟨φ, e⟩).elim⟩⟩
  · exact ⟨_, h.alt hv, .andElimL _ _, .inl (.andElimR _ _)⟩

end Henkin

end TopologyByExample.Forcing
