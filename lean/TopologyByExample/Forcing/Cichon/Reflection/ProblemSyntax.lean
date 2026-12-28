/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.GraphSyntax
public import TopologyByExample.Forcing.Cichon.Reflection.Problems

/-!
# Chart-independent formulas for internal covering problems

Formulas for the two classes of objects and their test give formulas
for an exact minimum. Passing to duals and to inclusion of sections
preserves this property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

/-- The data of the covering problem have uniform first-order definitions. -/
structure ProblemSyntax (P : Set ZFSet.{u} → GraphProblem.{u}) : Prop where
  /-- Formula for the objects to be covered. -/
  left : ∀ i : ℕ, Expresses (fun N ρ => (P N).left (ρ i))
  /-- Formula for the potential covering objects. -/
  right : ∀ j : ℕ, Expresses (fun N ρ => (P N).right (ρ j))
  /-- Formula for the test. -/
  test : ∀ i j : ℕ, Expresses (fun N ρ => (P N).test (ρ i) (ρ j))

namespace ProblemSyntax

variable {P : Set ZFSet.{u} → GraphProblem.{u}}

theorem dual (h : ProblemSyntax P) : ProblemSyntax (fun N => (P N).dual) :=
  ⟨h.right, h.left, fun i j => (h.test j i).not⟩

theorem inclusion (h : ProblemSyntax P) : ProblemSyntax (fun N => (P N).inclusion N) :=
  ⟨h.left, h.left, fun i j => ((h.right 0).imp
    ((h.test (i + 1) 0).imp (h.test (j + 1) 0))).forall_set⟩

theorem covers (h : ProblemSyntax P) (k : ℕ) :
    Expresses (fun N ρ => (P N).Covers N (ρ k)) := by
  have hp : Expresses (fun N ρ => ∃ D ∈ N, HasInjectionIn N D (ρ k) ∧
      (∀ y ∈ D, (P N).right y) ∧
      ∀ x ∈ N, (P N).left x → ∃ y ∈ D, (P N).test x y) :=
    ((Expresses.of_pure (PureFormula.hasInjectionIn 0 (k + 1))).and
      ((Expresses.forall_mem 0 (h.right 0)).and
        ((h.left 0).imp (Expresses.exists_mem 1 (h.test 1 0))).forall_set)).exists_set
  exact hp.of_iff fun _ _ _ _ _ => exists_congr fun _ => and_assoc.symm

theorem minimum (h : ProblemSyntax P) (k : ℕ) :
    Expresses (fun N ρ => (P N).Minimum N (ρ k)) := by
  have hp := (Expresses.cardinal k).and ((h.covers k).and
    (Expresses.forall_mem k (h.covers 0).not))
  exact hp.of_iff fun _ _ _ hρ _ => (and_iff_right (hρ k)).symm

end ProblemSyntax

end TopologyByExample.Forcing.Reflection
