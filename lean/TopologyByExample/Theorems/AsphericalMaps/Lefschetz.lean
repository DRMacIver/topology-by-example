/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LefschetzComparison
public import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.CWFixedPoints.Local.IntervalIndex
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lefschetz numbers for maps factoring through a second complex

On a compact CW complex, a map homotopic to the identity contributes
the Euler characteristic. A composite through a second compact CW
complex has the same Lefschetz number as the reversed composite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Lefschetz

open Filter CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {a b : ℤ}

/-- The Lefschetz number of the identity recovers the alternating sum
of the rational Betti numbers. -/
theorem number_id_of_euler (hx : HasEuler X a) :
    number (ContinuousMap.id X) = (a : ℚ) := by
  obtain ⟨d, hd⟩ := eventually_atTop.mp hx.bounded
  obtain ⟨N, he, hn⟩ := (hx.value.and (eventually_ge_atTop d)).exists
  rw [number_eq_sum _ N (fun i hi ↦ hd i (hn.trans hi.le)), ← he, partialEuler]
  push_cast
  apply Finset.sum_congr rfl
  intro n _
  have := hx.finite n
  rw [singularHomologyMap_id]
  exact congrArg (_ * ·) (LinearMap.trace_id ℚ (SingularHomology ℚ X n))

variable [CompactSpace X] [CWComplexSpace X] [CompactSpace Y] [CWComplexSpace Y]

/-- If the second complex admits just the constant and identity
homotopy classes, the Lefschetz number of a map homotopic either to
the identity or to a composite through it has three possible values. -/
theorem number_of_factorization (hx : HasEuler X a) (hy : HasEuler Y b)
    (h : ∀ g : C(Y, Y), g.Nullhomotopic ∨ g.Homotopic (ContinuousMap.id Y))
    (f : C(X, X)) (p : C(X, Y)) (q : C(Y, X))
    (hf : f.Homotopic (ContinuousMap.id X) ∨ f.Homotopic (q.comp p)) :
    number f = (a : ℚ) ∨ number f = (b : ℚ) ∨ number f = 1 := by
  rcases hf with hi | hc
  · exact .inl ((number_homotopic hi).trans (number_id_of_euler hx))
  rw [number_homotopic hc, number_comp_comm p q]
  rcases h (p.comp q) with ⟨y, he⟩ | he
  · exact .inr (.inr ((number_homotopic he).trans
      (number_interval (ContinuousMap.const Y 0) (ContinuousMap.const _ y))))
  exact .inr (.inl ((number_homotopic he).trans (number_id_of_euler hy)))

assert_standard_axioms number_of_factorization

end TopologyByExample.Lefschetz
