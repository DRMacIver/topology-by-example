/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Values
public import TopologyByExample.Theorems.CellLike.ArrayFrame

/-!
# Universal realizations

The operation vectors of a free system are detected by evaluating
on the corresponding product of cocycle spaces. Restrict to one
factor by setting the other cocycles equal to zero to recover
an individual operation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Generators

variable {P : Generators} {X : SSet.{0}} {n : ℕ}

/-- Product of the cocycle classifiers belonging to the generators. -/
abbrev space (P : Generators) := EM P.deg

/-- Universal realization in that product. -/
def universal (P : Generators) : P.Values P.space :=
  Values.of P (Classifier.fundamental P.deg).val

theorem universal_gen (P : Generators) (i : P.I) :
    P.universal.gen.val i = (Classifier.fundamental P.deg).val i :=
  Values.of_gen _ (Classifier.fundamental P.deg).pure i

namespace Values

theorem classify (A : P.Values X) : ∃ f : X ⟶ P.space, ∀ n x,
    act f (P.universal.val n x) = A.val n x := by
  have h : Admissible P.deg True (fun i ↦ (A.gen.val i).val) :=
    fun i ↦ ⟨Normal.from_class (A.gen.pure i), fun _ ↦ H.d_val _⟩
  refine ⟨Classifier.classify h, fun _ x ↦ ?_⟩
  rw [← pull_val]
  apply gen_ext _ x
  intro i
  change act _ (P.universal.gen.val i) = A.gen.val i
  rw [universal_gen]
  simp only [Classifier.fundamental]
  rw [act_cl _ (Classifier.cycle _ _), Classifier.pull_classify, H.cl_val_eq]

end Values

/-- Evaluate one coordinate on its own universal class. -/
def probe (P : Generators) [DecidableEq P.I] (i : P.I) : P.Values (Space (P.deg i)) := by
  classical
  exact Values.of P (fun j ↦ if j = i then Space.fundamental _ else 0)

theorem probe_gen (i : P.I) [DecidableEq P.I] (j : P.I) :
    (P.probe i).gen.val j = if j = i then Space.fundamental _ else 0 := by
  have hv (j : P.I) :
      Pure (P.deg j) (if j = i then Space.fundamental (P.deg i) else 0).val := by
    split
    · next e => subst j; exact Space.pure_fundamental _
    · exact fun _ _ ↦ rfl
  unfold probe
  exact Values.of_gen _ hv j

theorem probe_at [DecidableEq P.I] (i : P.I) (x : P.V n) : (P.probe i).val n x = (x i).val := by
  classical
  rw [Values.formula, sum_eq_single i]
  · rw [probe_gen, ite_eq_left rfl, SqOp.run_fundamental]
  · intro j _ he
    rw [probe_gen, ite_eq_right he, map_zero]
  · intro hi
    rw [inactive x hi, SqOp.run_zero]

theorem universal_injective (P : Generators) (n : ℕ) : Injective (P.universal.val n) := by
  classical
  intro x y h
  funext i
  obtain ⟨f, hf⟩ := (P.probe i).classify
  apply Subtype.ext
  rw [← probe_at, ← probe_at, ← hf, ← hf, h]

end Generators

end TopologyByExample.CellLike
