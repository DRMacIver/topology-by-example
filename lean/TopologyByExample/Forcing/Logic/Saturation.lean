/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Witness
public import TopologyByExample.Forcing.Logic.Enumeration

/-!
# A complete type with witnesses

The n-th finite condition decides the first n formulas, supplying a
witness at the same stage as a positive existential decision.
The union of their consequences is closed under modus ponens.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


namespace Henkin

/-- Complete information about a single assignment of the variables. -/
structure TypeOver (T : ZFFormula → Prop) where
  /-- The formulas selected by this type. -/
  accepts : ZFFormula → Prop
  proves : ∀ {p}, Provable T p → accepts p
  mp : ∀ {p q}, accepts (p.imp q) → accepts p → accepts q
  neg : ∀ p : ZFFormula, accepts p.not ↔ ¬ accepts p
  witness : ∀ p : ZFFormula, accepts p.ex → ∃ k, accepts (p.subst0 k)

/-- Descending finite conditions with a decision at each successor stage. -/
structure Chain (T : ZFFormula → Prop) where
  /-- The finite condition after this many decisions. -/
  stage : Nat → ZFFormula
  viable : ∀ n, Viable T (stage n)
  step : ∀ n, Provable T ((stage (n+1)).imp (stage n))
  decide : ∀ n, Decided T (stage (n+1)) (enumerate n)

namespace Chain

variable (c : Chain T)

theorem earlier {m n : Nat} (h : m ≤ n) : Provable T ((c.stage n).imp (c.stage m)) := by
  induction h with
  | refl => exact .self _
  | step h ih => exact (c.step _).chain ih

/-- The union of the theories of the finite conditions. -/
def accepts (p : ZFFormula) : Prop := ∃ n, Provable T ((c.stage n).imp p)

theorem compatible (hp : c.accepts p) (hn : c.accepts p.not) : False := by
  obtain ⟨i, hi⟩ := hp
  obtain ⟨j, hj⟩ := hn
  exact (c.viable (max i j)).compatible ((c.earlier (Nat.le_max_left _ _)).chain hi)
    ((c.earlier (Nat.le_max_right _ _)).chain hj)

theorem decided (p : ZFFormula) : ∃ n, Decided T (c.stage n) p := by
  obtain ⟨n, e⟩ := enumerated p
  exact ⟨n + 1, e ▸ c.decide n⟩

/-- Pass to the complete type. -/
def limit : TypeOver T where
  accepts := c.accepts
  proves h := ⟨0, h.weaken _⟩
  mp := by
    rintro p q ⟨i, hi⟩ ⟨j, hj⟩
    exact ⟨max i j, ((c.earlier (Nat.le_max_left _ _)).chain hi).under
      ((c.earlier (Nat.le_max_right _ _)).chain hj)⟩
  neg p := by
    refine ⟨fun n h => c.compatible h n, fun h => ?_⟩
    obtain ⟨n, hn | ⟨hn, _⟩⟩ := c.decided p
    · exact ⟨n, hn⟩
    · exact (h ⟨n, hn⟩).elim
  witness p h := by
    obtain ⟨n, hn | ⟨_, hn⟩⟩ := c.decided p.ex
    · exact (c.compatible h ⟨n, hn⟩).elim
    · obtain ⟨k, hk⟩ := hn p rfl
      exact ⟨k, n, hk⟩

end Chain

theorem Viable.realize (h : Viable T p) (ht : ∀ φ, T φ → φ.IsSentence) :
    ∃ H : TypeOver T, H.accepts p := by
  let next (n : Nat) (x : {r // Viable T r}) := x.property.extend ht (enumerate n)
  let step (n : Nat) (x : {r // Viable T r}) : {r // Viable T r} :=
    ⟨Classical.choose (next n x), (Classical.choose_spec (next n x)).1⟩
  let s : Nat → {r // Viable T r} := Nat.rec ⟨p, h⟩ step
  let c : Chain T := {
    stage := fun i => (s i).val
    viable := fun i => (s i).property
    step := fun i => (Classical.choose_spec (next i (s i))).2.1
    decide := fun i => (Classical.choose_spec (next i (s i))).2.2
  }
  exact ⟨c.limit, 0, .self p⟩

end Henkin

end TopologyByExample.Forcing
