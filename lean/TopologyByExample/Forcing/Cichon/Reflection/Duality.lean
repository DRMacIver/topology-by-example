/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.ProblemSyntax
public import TopologyByExample.Forcing.Cichon.Families.Internal

/-!
# Membership tests and certified charts

A definable problem and a chart for each side determine an internal
graph of the represented relation. Interchanging the sides puts point
membership in the usual orientation for covering, while negating
membership gives the corresponding uniformity problem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

/-- Interchange the two classes of objects. -/
def GraphProblem.swap (P : GraphProblem.{u}) : GraphProblem.{u} :=
  ⟨P.right, P.left, fun x y => P.test y x⟩

/-- Complement each individual test without changing its orientation. -/
def GraphProblem.neg (P : GraphProblem.{u}) : GraphProblem.{u} :=
  ⟨P.left, P.right, fun x y => ¬ P.test x y⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N] {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop}

theorem Certified.swap {P : GraphProblem.{u}} (h : Certified N r P) :
    Certified N (fun x y => r y x) P.swap := by
  obtain ⟨L, R, hl, hr, he⟩ := h
  exact ⟨R, L, hr, hl, fun f hf g hg a ha b hb hfa hgb x y hx hy =>
    he g hg f hf b hb a ha hgb hfa y x hy hx⟩

theorem Certified.neg {P : GraphProblem.{u}} (h : Certified N r P) :
    Certified N (fun x y => ¬ r x y) P.neg :=
  h.swap.dual

variable {P : Set ZFSet.{u} → GraphProblem.{u}}

theorem ProblemSyntax.swap (h : ProblemSyntax P) : ProblemSyntax (fun M => (P M).swap) :=
  ⟨h.right, h.left, fun i j => h.test j i⟩

theorem ProblemSyntax.neg (h : ProblemSyntax P) : ProblemSyntax (fun M => (P M).neg) :=
  h.swap.dual

/-- The relation pulled back along the two charts has a graph in the model. -/
theorem Certified.internal (h : Certified N r (P N)) (hp : ProblemSyntax P) :
    Internal N r := by
  obtain ⟨L, R, hl, hr, he⟩ := h
  let Q (f g : ZFSet.{u}) := ∃ a ∈ N, ∃ b ∈ N, L f a ∧ R g b ∧ (P N).test a b
  have hq : Definable2 N Q :=
    ((hl.definable.reindex (fun | 0 => 2 | _ => 1)).and
      ((hr.definable.reindex (fun | 0 => 3 | _ => 0)).and
        ((hp.test 1 0).definable N))).ex.ex
  refine ⟨_, TransitiveModel.pairSep_mem hq omegaFunsIn_mem omegaFunsIn_mem,
    fun f hf g hg x y hx hy => ?_⟩
  rw [pair_mem_pairSep, and_iff_right hf, and_iff_right hg]
  constructor
  · rintro ⟨a, ha, b, hb, hfa, hgb, hab⟩
    exact (he f hf g hg a ha b hb hfa hgb x y hx hy).mp hab
  · intro hxy
    obtain ⟨a, ha, hfa⟩ := hl.total f hf
    obtain ⟨b, hb, hgb⟩ := hr.total g hg
    exact ⟨a, ha, b, hb, hfa, hgb, (he f hf g hg a ha b hb hfa hgb x y hx hy).mpr hxy⟩

end TopologyByExample.Forcing.Reflection
